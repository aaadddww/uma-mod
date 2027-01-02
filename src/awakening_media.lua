-- UmaSeasonExpanded V5: 165/165 Full-Roster Awakened SSR Media Module
-- 1. 161 Character-Tailored Official Cygames CV Awakening Voices (+ universal sparkle chime fallback)
--    Loaded LAZILY on demand to keep Balatro's LuaJIT 2.0.5 low-memory footprint minimal at boot.
-- 2. 165 Animated Awakened SSR Cards (17 strip atlases x 10 cards x 16 frames @ 10 FPS)
--    Loaded LAZILY on demand via O(1) Sprite viewport animation (saves ~685 MB RAM+VRAM at boot).
-- 3. Automatic post-inject CPU ImageData release + GC before init_localization to prevent
--    r2modman / Steam Overlay LuaJIT 2.0.5 "not enough memory" startup crashes!
-- 4. In-game SMODS config tab toggles (Pure Uma Pool / Awakening Voices / Animated SSR).

UmaX = UmaX or {}
UmaX.ANIM_SSR_FRAMES = 16
UmaX.ANIM_SSR_FPS = 10

-- Weak-keyed runtime animation tracker (NEVER serialized into save files)
local anim_runtime_cache = setmetatable({}, { __mode = "k" })
local anim_load_failed = {}
local loaded_cv_sounds = {}
local UMAX_MOD_PATH = (SMODS and SMODS.current_mod and SMODS.current_mod.path) or nil

local function get_umax_mod_path()
    return UMAX_MOD_PATH
        or (SMODS and SMODS.Mods and SMODS.Mods.UmaSeasonExpanded and SMODS.Mods.UmaSeasonExpanded.path)
        or nil
end

-- ============================================================================
-- 0. LuaJIT 2.0.5 Low-Memory Shield (Fixes r2modman / Steam launcher OOM!)
--    Steamodded retains CPU-side `atlas.image_data` (~135+ MB) forever after
--    uploading `atlas.image` to GPU, even though nothing reads `image_data`
--    again. Under Steam Overlay pre-injection, that exhausts LuaJIT 2.0.5's
--    lower-2GB virtual address space right during init_localization / STR_UNPACK.
-- ============================================================================
function UmaX.free_redundant_atlas_image_data()
    if not (G and G.ASSET_ATLAS) then return 0 end
    local freed = 0
    for _, atlas in pairs(G.ASSET_ATLAS) do
        if type(atlas) == "table" and atlas.image and atlas.image_data then
            if type(atlas.image_data.release) == "function" then
                pcall(atlas.image_data.release, atlas.image_data)
            end
            atlas.image_data = nil
            freed = freed + 1
        end
    end
    collectgarbage("collect")
    return freed
end

if type(init_localization) == "function" and not UmaX._init_loc_mem_hooked then
    UmaX._init_loc_mem_hooked = true
    local prev_init_loc = init_localization
    function init_localization(...)
        pcall(UmaX.free_redundant_atlas_image_data)
        local ret = prev_init_loc(...)
        collectgarbage("collect")
        return ret
    end
end

-- ============================================================================
-- 1. Lazy-Loaded Animated SSR Atlases (17 atlases: umax_awakened_anim_0..16, each 16x10 tiles)
--    Mapping: def.awake_pos = { x = 0..9, y = 0..16 }
--             -> atlas = "umax_awakened_anim_" .. y, row = x, col = frame (0..15)
-- ============================================================================
function UmaX.get_or_load_awakened_anim_atlas(grp)
    grp = tonumber(grp)
    if not grp or grp < 0 or grp > 16 then return nil end
    local akey = "umax_awakened_anim_" .. tostring(grp)
    if G and G.ASSET_ATLAS and G.ASSET_ATLAS[akey] then
        return G.ASSET_ATLAS[akey]
    end
    if SMODS and type(SMODS.get_atlas) == "function" then
        local existing = SMODS.get_atlas(akey)
        if existing then return existing end
    end
    if anim_load_failed[grp] then return nil end
    if not (love and love.graphics and love.graphics.newImage and NFS and G and G.ASSET_ATLAS) then
        return nil
    end

    local mod_path = get_umax_mod_path()
    if not mod_path then
        anim_load_failed[grp] = true
        return nil
    end

    local scale = (G.SETTINGS and G.SETTINGS.GRAPHICS and G.SETTINGS.GRAPHICS.texture_scaling) or 2
    if scale ~= 1 and scale ~= 2 then scale = 2 end
    local fname = akey .. ".png"

    local ok, atlas_obj = pcall(function()
        local file_data = nil
        local used_scale = scale
        for _, sc in ipairs({ scale, 3 - scale }) do
            local rel = mod_path .. "assets/" .. tostring(sc) .. "x/" .. fname
            local full = (NFS.getNormalizedPath and NFS.getNormalizedPath(rel)) or rel
            local fd = NFS.newFileData and NFS.newFileData(full) or nil
            if fd then
                file_data = fd
                used_scale = sc
                break
            end
        end
        if not file_data then return nil end

        local img = love.graphics.newImage(file_data, { mipmaps = true, dpiscale = used_scale })
        if type(file_data.release) == "function" then
            pcall(file_data.release, file_data)
        end
        if SMODS and SMODS.config and SMODS.config.graphics_mipmap_level_options and SMODS.config.graphics_mipmap_level then
            local ml = SMODS.config.graphics_mipmap_level_options[SMODS.config.graphics_mipmap_level]
            if ml and ml > 0 and img.setMipmapFilter then
                pcall(img.setMipmapFilter, img, "linear", ml)
            end
        end
        return {
            name = akey,
            key = akey,
            image = img,
            px = 71,
            py = 95,
            type = 0,
            columns = img:getWidth() / 71,
            rows = img:getHeight() / 95,
        }
    end)

    if ok and atlas_obj and atlas_obj.image then
        G.ASSET_ATLAS[akey] = atlas_obj
        return atlas_obj
    end
    anim_load_failed[grp] = true
    return nil
end

function UmaX.get_awakened_anim_spec(card_or_key)
    local def = UmaX.get_awakening_def and UmaX.get_awakening_def(card_or_key) or nil
    if not (def and def.awake_pos) then return nil end
    local grp = tonumber(def.awake_pos.y) or 0
    local row = tonumber(def.awake_pos.x) or 0
    return {
        grp = grp,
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
-- 2. 161 Official Cygames CV Awakening Voices (LAZY-LOADED on first awakening!)
--    Only umax_awake_chime is registered eagerly at boot; character CV .ogg files
--    are pushed to G.SOUND_MANAGER.channel on first play -> 0 boot memory overhead.
-- ============================================================================
UmaX.AWAKENING_VOICE_KEYS = {}
UmaX.AWAKENING_CHIME_ONLY_IDS = {
    -- Manga-only / NPC / Three Goddesses / Historic figures without umamusume.jp CV pages
    norn = true,
    obey = true,
    mini = true,
    belno = true,
    casino = true,
    meek = true,
    glasse = true,
    cocon = true,
    rigantona = true,
    sonon = true,
    sugarlights = true,
    saintlite = true,
    speedsymboli = true,
    venus = true,
    godolphin = true,
    byerley = true,
    haiseiko = true,
    darley = true,
}

if SMODS and SMODS.Sound then
    SMODS.Sound({
        key = "umax_awake_chime",
        prefix_config = { key = false },
        path = "awake_chime.ogg",
        volume = 0.85,
        pitch = 1.0,
    })
end

for jkey, def in pairs(UmaX.AWAKENING_DEFS or {}) do
    if def and type(def.id) == "string" and def.id ~= "" then
        if UmaX.AWAKENING_CHIME_ONLY_IDS[def.id] then
            UmaX.AWAKENING_VOICE_KEYS[jkey] = "umax_awake_chime"
        else
            UmaX.AWAKENING_VOICE_KEYS[jkey] = "umax_awake_" .. def.id
        end
    end
end

local function ensure_cv_sound_loaded(sound_code, uma_id)
    if loaded_cv_sounds[sound_code] then return true end
    if SMODS and SMODS.Sounds and SMODS.Sounds[sound_code] then
        loaded_cv_sounds[sound_code] = true
        return true
    end
    if not (uma_id and NFS and G and G.SOUND_MANAGER and G.SOUND_MANAGER.channel) then
        return false
    end
    local mod_path = get_umax_mod_path()
    if not mod_path then return false end
    local ok, loaded = pcall(function()
        local rel = mod_path .. "assets/sounds/awake_" .. tostring(uma_id) .. ".ogg"
        local full = (NFS.getNormalizedPath and NFS.getNormalizedPath(rel)) or rel
        local data = NFS.read("data", full)
        if not data then return false end
        G.SOUND_MANAGER.channel:push({
            type = "sound_source",
            sound_code = sound_code,
            data = data,
            should_stream = false,
            per = 1.0,
            vol = 0.90,
        })
        if SMODS and SMODS.Sounds then
            SMODS.Sounds[sound_code] = SMODS.Sounds[sound_code] or { sound_code = sound_code, key = sound_code }
        end
        return true
    end)
    if ok and loaded then
        loaded_cv_sounds[sound_code] = true
        return true
    end
    return false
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
        local target_code = "umax_awake_" .. def.id
        if ensure_cv_sound_loaded(target_code, def.id) then
            sound_code = target_code
        end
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

    local anim_atlas = UmaX.get_or_load_awakened_anim_atlas(spec.grp)
        or (G and G.ASSET_ATLAS and G.ASSET_ATLAS[spec.atlas_key])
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

-- Attach non-destructive center.update wrappers for all 165 awakenable Umamusume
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
    UmaX.register_post_inject("free_redundant_atlas_image_data", UmaX.free_redundant_atlas_image_data)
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
