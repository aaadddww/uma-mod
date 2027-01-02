-- UmaSeasonExpanded V5: 165/165 Full-Roster Awakened SSR Media Module
-- 1. 161 Character-Tailored Official Cygames CV Awakening Voices (+ universal sparkle chime fallback) via SMODS.Sound
-- 2. 165 Animated Awakened SSR Cards (17 strip atlases x 10 cards x 16 frames @ 10 FPS) via O(1) Sprite viewport animation
-- 3. In-game SMODS config tab toggles (Pure Uma Pool / Awakening Voices / Animated SSR)
-- Strictly non-destructive, zero GC frame updates, zero G.GAME serialization pollution, headless-test safe.

UmaX = UmaX or {}
UmaX.ANIM_SSR_FRAMES = 16
UmaX.ANIM_SSR_FPS = 10

-- Weak-keyed runtime animation tracker (NEVER serialized into save files)
local anim_runtime_cache = setmetatable({}, { __mode = "k" })

-- ============================================================================
-- 1. Animated SSR Atlases (17 atlases: umax_awakened_anim_0..16, each 16x10 tiles)
--    Mapping: def.awake_pos = { x = 0..9, y = 0..16 }
--             -> atlas = "umax_awakened_anim_" .. y, row = x, col = frame (0..15)
-- ============================================================================
if SMODS and SMODS.Atlas then
    for grp = 0, 16 do
        SMODS.Atlas({
            key = "umax_awakened_anim_" .. tostring(grp),
            prefix_config = { key = false },
            path = "umax_awakened_anim_" .. tostring(grp) .. ".png",
            px = 71,
            py = 95,
        })
    end
end

function UmaX.get_awakened_anim_spec(card_or_key)
    local def = UmaX.get_awakening_def and UmaX.get_awakening_def(card_or_key) or nil
    if not (def and def.awake_pos) then return nil end
    local grp = tonumber(def.awake_pos.y) or 0
    local row = tonumber(def.awake_pos.x) or 0
    return {
        atlas_key = "umax_awakened_anim_" .. tostring(grp),
        row = row,
        frames = UmaX.ANIM_SSR_FRAMES,
        fps = UmaX.ANIM_SSR_FPS,
    }
end

function UmaX.is_awakened_anim_atlas_obj(atlas_obj, def)
    if not (atlas_obj and def and def.awake_pos and G and G.ASSET_ATLAS) then return false end
    local akey = "umax_awakened_anim_" .. tostring(tonumber(def.awake_pos.y) or 0)
    return G.ASSET_ATLAS[akey] ~= nil and atlas_obj == G.ASSET_ATLAS[akey]
end

-- ============================================================================
-- 2. 161 Official Cygames CV Awakening Voices (assets/sounds/awake_*.ogg)
--    4 Cinderella Gray manga-only characters cleanly fall back to awake_chime.ogg
-- ============================================================================
UmaX.AWAKENING_VOICE_KEYS = {}
UmaX.AWAKENING_CHIME_ONLY_IDS = {
    norn = true,
    obey = true,
    mini = true,
    belno = true,
}

if SMODS and SMODS.Sound then
    SMODS.Sound({
        key = "umax_awake_chime",
        prefix_config = { key = false },
        path = "awake_chime.ogg",
        volume = 0.85,
        pitch = 1.0,
    })

    for jkey, def in pairs(UmaX.AWAKENING_DEFS or {}) do
        if def and type(def.id) == "string" and def.id ~= "" then
            if UmaX.AWAKENING_CHIME_ONLY_IDS[def.id] then
                UmaX.AWAKENING_VOICE_KEYS[jkey] = "umax_awake_chime"
            else
                local skey = "umax_awake_" .. def.id
                UmaX.AWAKENING_VOICE_KEYS[jkey] = skey
                SMODS.Sound({
                    key = skey,
                    prefix_config = { key = false },
                    path = "awake_" .. def.id .. ".ogg",
                    volume = 0.90,
                    pitch = 1.0,
                })
            end
        end
    end
end

function UmaX.play_awakening_voice(card_or_key)
    if UmaX.config and UmaX.config.awakening_voice == false then
        return false
    end
    if type(play_sound) ~= "function" then
        return false
    end
    local def = UmaX.get_awakening_def and UmaX.get_awakening_def(card_or_key) or nil
    local sound_code = "umax_awake_chime"
    if def and def.id and not UmaX.AWAKENING_CHIME_ONLY_IDS[def.id] then
        sound_code = "umax_awake_" .. def.id
    end
    if SMODS and SMODS.Sounds and not SMODS.Sounds[sound_code] then
        if SMODS.Sounds["umax_awake_chime"] then
            sound_code = "umax_awake_chime"
        else
            return false
        end
    end
    local ok = pcall(play_sound, sound_code, 1.0, 0.9)
    return ok and true or false
end

-- ============================================================================
-- 3. O(1) Animated SSR Frame Stepper (Zero GC via Love2D Quad:setViewport)
--    Compatible with Foil / Holographic / Polychrome / Negative / Debuff shaders
-- ============================================================================
function UmaX.step_awakened_card_animation(card, dt)
    if not (card and UmaX.is_awakened and UmaX.is_awakened(card)) then return false end
    local sp = card.children and card.children.center
    if not sp then return false end
    local fs = card.children and card.children.floating_sprite
    if fs and type(fs.states) == "table" then
        fs.states.visible = false
    end

    local spec = UmaX.get_awakened_anim_spec(card)
    if not spec then return false end

    -- Respect user toggle: if disabled, ensure static umax_awakened sprite is shown
    if UmaX.config and UmaX.config.animated_ssr == false then
        local def = UmaX.get_awakening_def(card)
        if def and UmaX.is_awakened_anim_atlas_obj(sp.atlas, def) then
            UmaX.apply_awakened_sprite(card)
            anim_runtime_cache[card] = nil
        end
        return false
    end

    local anim_atlas = (G and G.ASSET_ATLAS and G.ASSET_ATLAS[spec.atlas_key])
        or (SMODS and type(SMODS.get_atlas) == "function" and SMODS.get_atlas(spec.atlas_key))
        or nil
    -- Only engage animated strip when real image texture is loaded (or in explicit animation unit test)
    if not anim_atlas or (not anim_atlas.image and not UmaX._force_anim_test) then
        return false
    end

    local st = anim_runtime_cache[card]
    if not st then
        -- Deterministic gentle phase offset per card so multiple awakened SSRs shimmer organically
        local phase = ((spec.row * 0.23) + ((tonumber(card.sort_id) or 0) * 0.17)) % 1.6
        st = { elapsed = phase, last_frame = -1 }
        anim_runtime_cache[card] = st
    end

    local now_t
    if G and G.TIMERS and type(G.TIMERS.REAL) == "number" and not UmaX._force_anim_test then
        now_t = G.TIMERS.REAL + st.elapsed
    else
        st.elapsed = st.elapsed + (tonumber(dt) or 0)
        now_t = st.elapsed
    end

    local frame = math.floor(now_t * spec.fps + 1e-6) % spec.frames
    local need_atlas_swap = (sp.atlas ~= anim_atlas)
    if not need_atlas_swap and frame == st.last_frame then
        return false
    end
    st.last_frame = frame

    local px = anim_atlas.px or 71
    local py = anim_atlas.py or 95
    if need_atlas_swap then
        sp.atlas = anim_atlas
        if type(sp.scale) == "table" then
            sp.scale.x = px
            sp.scale.y = py
        end
        if type(sp.set_sprite_pos) == "function" then
            pcall(sp.set_sprite_pos, sp, { x = frame, y = spec.row })
        else
            sp.sprite_pos = { x = frame, y = spec.row }
            sp.sprite_pos_copy = { x = frame, y = spec.row }
        end
        return true
    end

    -- Fast zero-allocation path: update Quad viewport & sprite_pos in place
    if sp.sprite_pos then
        sp.sprite_pos.x = frame
        sp.sprite_pos.y = spec.row
    else
        sp.sprite_pos = { x = frame, y = spec.row }
    end
    if sp.sprite_pos_copy then
        sp.sprite_pos_copy.x = frame
        sp.sprite_pos_copy.y = spec.row
    end
    if sp.sprite and type(sp.sprite.setViewport) == "function" then
        local sw = (sp.scale and sp.scale.x) or px
        local sh = (sp.scale and sp.scale.y) or py
        pcall(sp.sprite.setViewport, sp.sprite, frame * px, spec.row * py, sw, sh)
    elseif type(sp.set_sprite_pos) == "function" then
        pcall(sp.set_sprite_pos, sp, { x = frame, y = spec.row })
    end
    return true
end

-- Attach non-destructive center.update wrappers for all 40 awakenable Umamusume
function UmaX.install_awakened_anim_wrappers()
    local wrapped = 0
    for key, _ in pairs(UmaX.AWAKENING_DEFS or {}) do
        local center = (UmaX.get_center and UmaX.get_center(key)) or (G and G.P_CENTERS and G.P_CENTERS[key])
        if center and not center._umax_anim_ssr_wrapped then
            center._umax_anim_ssr_wrapped = true
            local orig_update = center.update
            center.update = function(self, card, dt)
                if type(orig_update) == "function" then
                    pcall(orig_update, self, card, dt)
                end
                if card and UmaX.is_awakened and UmaX.is_awakened(card) then
                    UmaX.step_awakened_card_animation(card, dt)
                end
            end
            wrapped = wrapped + 1
        end
    end
    return wrapped
end

UmaX.install_awakened_anim_wrappers()
if UmaX.register_post_inject then
    UmaX.register_post_inject("awakened_anim_ssr_165", UmaX.install_awakened_anim_wrappers)
end

-- Refresh all currently owned awakened jokers immediately when toggling style in-game
function UmaX.refresh_all_awakened_visuals()
    if not (G and G.jokers and G.jokers.cards) then return 0 end
    local n = 0
    for _, j in ipairs(G.jokers.cards) do
        if j and UmaX.is_awakened and UmaX.is_awakened(j) then
            anim_runtime_cache[j] = nil
            if UmaX.config and UmaX.config.animated_ssr == false then
                if UmaX.apply_awakened_sprite then UmaX.apply_awakened_sprite(j) end
            else
                UmaX.step_awakened_card_animation(j, 0)
            end
            n = n + 1
        end
    end
    return n
end

-- ============================================================================
-- 4. Optional In-Game Mod Config Tab (guarded for headless test environments)
-- ============================================================================
if SMODS and SMODS.current_mod and not SMODS.current_mod.config_tab then
    SMODS.current_mod.config_tab = function()
        if not (create_toggle and G and G.UIT) then return nil end
        local cfg = (SMODS.current_mod and SMODS.current_mod.config) or UmaX.config
        return {
            n = G.UIT.ROOT,
            config = { align = "cm", padding = 0.14, colour = G.C.BLACK, r = 0.1, minw = 7.5 },
            nodes = {
                create_toggle({
                    label = UmaX.safe_localize("umax_cfg_pure_pool", "纯净马娘小丑池（仅刷新165位赛马娘）", "Pure Uma Joker Pool (165 Umas Only)"),
                    ref_table = cfg,
                    ref_value = "pure_uma_pool",
                }),
                create_toggle({
                    label = UmaX.safe_localize("umax_cfg_awake_voice", "觉醒官网原版CV语音（161位全员配音）", "Official CV Awakening Voices (161 Umas)"),
                    ref_table = cfg,
                    ref_value = "awakening_voice",
                }),
                create_toggle({
                    label = UmaX.safe_localize("umax_cfg_anim_ssr", "觉醒SSR风格：开=高清闪光动态 / 关=复古像素静态", "Awakened SSR: ON=HD Shiny Anim / OFF=Pixel Static"),
                    ref_table = cfg,
                    ref_value = "animated_ssr",
                    callback = function()
                        if UmaX.refresh_all_awakened_visuals then
                            pcall(UmaX.refresh_all_awakened_visuals)
                        end
                    end,
                }),
            },
        }
    end
end
