-- UmaSeasonExpanded V2: 40 High-Skill Tactical Milestone Awakenings
-- 18 Existing Core Umas + 22 New V2 Umas
-- Non-destructive wrappers; strictly primitive persistence (umax_awake_prog, umax_awakened)

UmaX.AWAKENING_DEFS = {
    -- ========================================================================
    -- 4.1 Existing 18 Core Awakenings (umax_awakened 10x4: slots 0..17)
    -- ========================================================================
    j_uma_teio = { id = "teio", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 0 } },
    j_uma_haru = { id = "haru", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 0 } },
    j_uma_bakushin = { id = "bakushin", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 0 } },
    j_uma_tamamo = { id = "tamamo", base_req = 1, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 0 } },
    j_umax_suzuka = { id = "suzuka", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 0 } },
    j_umax_spe = { id = "spe", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 0 } },
    j_umax_falco = { id = "falco", base_req = 13, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 0 } },
    j_umax_amazon = { id = "amazon", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 0 } },
    j_uma_oguri = { id = "oguri", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 0 } },
    j_uma_chiyono = { id = "chiyono", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 0 } },
    j_uma_vodka = { id = "vodka", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 1 } },
    j_uma_bourbon = { id = "bourbon", base_req = 8, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 1 } },
    j_uma_doto = { id = "doto", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 1 } },
    j_uma_goldship = { id = "goldship", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 1 } },
    j_uma_seek = { id = "seek", base_req = 6, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 1 } },
    j_umax_grass = { id = "grass", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 1 } },
    j_umax_mcqueen = { id = "mcqueen", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 1 } },
    j_umax_taishin = { id = "taishin", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 1 } },

    -- ========================================================================
    -- 4.2 New 22 V2 Awakenings (umax_awakened 10x4: slots 18..39)
    -- ========================================================================
    j_umax_acute = { id = "acute", base_req = 8, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 1 } },
    j_umax_condor = { id = "condor", base_req = 6, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 1 } },
    j_umax_kawakami = { id = "kawakami", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 2 } },
    j_umax_kinghalo = { id = "kinghalo", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 2 } },
    j_umax_machan = { id = "machan", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 2 } },
    j_umax_ines = { id = "ines", base_req = 8, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 2 } },
    j_umax_ticket = { id = "ticket", base_req = 8, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 2 } },
    j_umax_rice = { id = "rice", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 2 } },
    j_umax_miracle = { id = "miracle", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 2 } },
    j_umax_verxina = { id = "verxina", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 2 } },
    j_umax_diamond = { id = "diamond", base_req = 8, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 2 } },
    j_umax_tsuyoshi = { id = "tsuyoshi", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 2 } },
    j_umax_staygold = { id = "staygold", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 3 } },
    j_umax_windy = { id = "windy", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 3 } },
    j_umax_flash = { id = "flash", base_req = 6, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 3 } },
    j_umax_pocket = { id = "pocket", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 3 } },
    j_umax_ntr = { id = "ntr", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 3 } },
    j_umax_robroy = { id = "robroy", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 3 } },
    j_umax_sounds = { id = "sounds", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 3 } },
    j_umax_dantsu = { id = "dantsu", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 3 } },
    j_umax_kraft = { id = "kraft", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 3 } },
    j_umax_buena = { id = "buena", base_req = 8, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 3 } },
}

-- On-awaken one-time state mutations (all idempotent and primitive)
local ON_AWAKEN_HOOKS = {
    j_uma_teio = function(card)
        if card and card.ability and card.ability.extra then
            card.ability.extra.hospital = -99
            card.ability.extra.maxBuff = 0
            card.debuff = false
            if SMODS and type(SMODS.debuff_card) == "function" then
                pcall(SMODS.debuff_card, card, false, "breakLeg")
            end
        end
    end,
    j_uma_bakushin = function(card)
        if card and card.ability and card.ability.extra then
            card.ability.extra.mult_mod = 0
        end
    end,
    j_umax_suzuka = function(card)
        if card and card.ability and card.ability.extra then
            card.ability.extra.repetitions = 2
        end
    end,
    j_uma_oguri = function(card)
        if card and card.ability and card.ability.extra then
            card.ability.extra.chip_mod = 25
        end
    end,
    j_uma_seek = function(card)
        if card and card.ability and card.ability.extra then
            card.ability.extra.condense_req = 4
        end
    end,
    j_umax_taishin = function(card)
        if card and card.ability and card.ability.extra then
            card.ability.extra.threshold = 75
        end
    end,
    j_umax_rice = function(card)
        if card and card.ability and card.ability.extra then
            card.ability.extra.reduce_pct = 25
            card.ability.extra.xmult = 1.3
            if card.debuff and SMODS and SMODS.debuff_card then
                SMODS.debuff_card(card, false, "umax_rice_penalty")
            end
        end
    end,
    j_uma_goldship = function(card)
        if UmaX.recalc_playing_card_debuffs then
            UmaX.recalc_playing_card_debuffs()
        elseif G and G.playing_cards and SMODS and SMODS.recalc_debuff then
            for _, pc in ipairs(G.playing_cards) do
                if pc then pcall(SMODS.recalc_debuff, pc) end
            end
        end
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                if j and j.facing == "back" then
                    if type(j.flip) == "function" then
                        pcall(j.flip, j)
                    else
                        j.facing = "front"
                    end
                end
            end
        end
    end,
    j_umax_kraft = function(card)
        if card and not card.debuff and card.added_to_deck ~= false
            and card.ability and card.ability.extra and not card.ability.extra._kraft_slot_added
        then
            card.ability.extra._kraft_slot_added = true
            if G and G.consumeables then
                UmaX.change_area_limit(G.consumeables, 1)
            end
        end
    end,
}

-- ============================================================================
-- Core Awakening API
-- ============================================================================
function UmaX.get_awakening_def(card_or_key)
    local key = UmaX.get_card_key(card_or_key)
    return key and UmaX.AWAKENING_DEFS[key] or nil
end

function UmaX.is_awakened(card)
    return (card and card.ability and type(card.ability.extra) == "table" and card.ability.extra.umax_awakened == true) and true or false
end

function UmaX.get_awakening_req(base_req)
    local req = math.max(1, tonumber(base_req) or 1)
    if UmaX.get_selected_back_key and UmaX.get_selected_back_key() == "b_umax_tracen_season" then
        if req >= 5 then
            req = req - 1
        end
    end
    if UmaX.has_voucher and UmaX.has_voucher("v_umax_g1_license") then
        req = math.max(1, req - 1)
    end
    return req
end

function UmaX.get_awakening_progress(card)
    local def = UmaX.get_awakening_def(card)
    if not def then return 0, 0, false end
    local req = UmaX.get_awakening_req(def.base_req or 1)
    local extra = card and card.ability and type(card.ability.extra) == "table" and card.ability.extra or nil
    local awakened = (extra and extra.umax_awakened == true) and true or false
    local prog = (extra and tonumber(extra.umax_awake_prog)) or 0
    if awakened and prog < req then prog = req end
    return prog, req, awakened
end

function UmaX.apply_awakened_sprite(card)
    if not (card and UmaX.is_awakened(card)) then return false end
    local def = UmaX.get_awakening_def(card)
    if not (def and def.awake_pos) then return false end
    local sprite = card.children and card.children.center
    if not sprite then return false end
    if def.awake_atlas then
        local target_atlas = (G and G.ASSET_ATLAS and G.ASSET_ATLAS[def.awake_atlas])
            or (SMODS and type(SMODS.get_atlas) == "function" and SMODS.get_atlas(def.awake_atlas))
            or nil
        if target_atlas then
            sprite.atlas = target_atlas
            if type(sprite.scale) == "table" and target_atlas.px and target_atlas.py then
                sprite.scale.x = target_atlas.px
                sprite.scale.y = target_atlas.py
            end
        end
    end
    if type(sprite.set_sprite_pos) == "function" then
        local ok = pcall(sprite.set_sprite_pos, sprite, { x = def.awake_pos.x, y = def.awake_pos.y })
        local fs = card.children and card.children.floating_sprite
        if fs and type(fs.states) == "table" then
            fs.states.visible = false
        end
        return ok and true or false
    end
    return false
end

function UmaX.install_awakened_copy_hook()
    if type(copy_card) == "function" and not UmaX._copy_card_awake_hooked then
        UmaX._copy_card_awake_hooked = true
        local prev_copy_card = copy_card
        function copy_card(...)
            local new_card = prev_copy_card(...)
            if new_card and UmaX.is_awakened(new_card) then
                UmaX.apply_awakened_sprite(new_card)
            end
            return new_card
        end
    end
end

function UmaX.trigger_awakening(card)
    if not (card and card.ability) then return false end
    if type(card.ability.extra) ~= "table" then card.ability.extra = {} end
    local extra = card.ability.extra
    if extra.umax_awakened then return false end
    local def = UmaX.get_awakening_def(card)
    if not def then return false end

    local req = UmaX.get_awakening_req(def.base_req or 1)
    extra.umax_awakened = true
    extra.umax_awake_prog = math.max(tonumber(extra.umax_awake_prog) or 0, req)

    local st = UmaX.ensure_state()
    if st then st.awakened_count = (st.awakened_count or 0) + 1 end

    local key = UmaX.get_card_key(card)
    local hook = key and ON_AWAKEN_HOOKS[key]
    if hook then hook(card) end
    UmaX.apply_awakened_sprite(card)
    if type(UmaX.play_awakening_voice) == "function" then
        UmaX.play_awakening_voice(card)
    end

    if type(UmaX.on_uma_awakened) == "function" then
        UmaX.on_uma_awakened(card)
    end

    if type(card.juice_up) == "function" then pcall(card.juice_up, card, 0.8, 0.8) end
    if SMODS and SMODS.calculate_effect then
        SMODS.calculate_effect({
            message = UmaX.safe_localize("umax_awakened_banner", "觉醒！决胜服形态！", "Awakened! Signature Form!"),
            colour = G.C.UMAX.AWAKE,
        }, card)
    end
    return true
end

function UmaX.advance_awakening(card, amount, set_exact)
    if not (card and card.ability) then return false end
    local def = UmaX.get_awakening_def(card)
    if not def then return false end
    if type(card.ability.extra) ~= "table" then card.ability.extra = {} end
    local extra = card.ability.extra
    if extra.umax_awakened then return false end

    local cur = tonumber(extra.umax_awake_prog) or 0
    if set_exact then
        extra.umax_awake_prog = math.max(cur, tonumber(amount) or 0)
    else
        extra.umax_awake_prog = cur + (tonumber(amount) or 1)
    end
    if extra.umax_awake_prog >= UmaX.get_awakening_req(def.base_req or 1) then
        return UmaX.trigger_awakening(card)
    end
    return false
end

function UmaX.advance_awakening_once_per_round(card, amount)
    if not (card and card.ability) then return false end
    if type(card.ability.extra) ~= "table" then card.ability.extra = {} end
    local extra = card.ability.extra
    if extra.umax_awakened then return false end
    local cur_round = (G and G.GAME and tonumber(G.GAME.round)) or 0
    if cur_round > 0 and extra._umax_awake_prog_round == cur_round then
        return false
    end
    extra._umax_awake_prog_round = cur_round
    return UmaX.advance_awakening(card, amount or 1, false)
end

function UmaX.set_awakening_progress_raw(card, val)
    if not (card and card.ability) then return end
    if type(card.ability.extra) ~= "table" then card.ability.extra = {} end
    if card.ability.extra.umax_awakened then return end
    card.ability.extra.umax_awake_prog = math.max(0, tonumber(val) or 0)
end

function UmaX.restore_awakened_sprites()
    if not (G and G.jokers and G.jokers.cards) then return 0 end
    local n = 0
    for _, j in ipairs(G.jokers.cards) do
        if j and UmaX.is_awakened(j) then
            local key = UmaX.get_card_key(j)
            local hook = key and ON_AWAKEN_HOOKS[key]
            if hook then hook(j) end
            UmaX.apply_awakened_sprite(j)
            n = n + 1
        end
    end
    return n
end

function UmaX.is_awakened_ntr_active()
    for _, j in ipairs(UmaX.find_owned_jokers("j_umax_ntr", false)) do
        if UmaX.is_awakened(j) then return true end
    end
    return false
end

-- Helper to inject non-destructive Awakening tooltip into info_queue
local function append_awakening_tooltip(key, info_queue, card)
    if not info_queue then return end
    local def = UmaX.AWAKENING_DEFS[key]
    if not def then return end
    local prog, req, awakened = UmaX.get_awakening_progress(card)
    if awakened then
        local done_vars = {}
        if key == "j_umax_ticket" then
            local pc = (card and card.ability and type(card.ability.extra) == "table" and card.ability.extra.perma_chips) or 0
            done_vars = { pc }
        end
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_awake_done_" .. def.id,
            vars = done_vars,
        }
    else
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_awake_prog_" .. def.id,
            vars = { prog, req },
        }
    end
end

-- Registry of all 40 awakening wrappers so real Steamodded two-phase loading
-- (SMODS.Centers at load time -> G.P_CENTERS after SMODS.injectItems) ALWAYS wraps 40/40 Umas.
UmaX._awakening_handlers = UmaX._awakening_handlers or {}
UmaX._awakening_handler_order = UmaX._awakening_handler_order or {}

local function apply_single_awakening_wrapper(key, extra_calc_fn)
    local center = (UmaX.get_center and UmaX.get_center(key)) or (G and G.P_CENTERS and G.P_CENTERS[key])
    if not center or center._umax_v2_awake_wrapped then return false end
    center._umax_v2_awake_wrapped = true

    local orig_loc_vars = center.loc_vars
    center.loc_vars = function(self, info_queue, card)
        local ret = orig_loc_vars and orig_loc_vars(self, info_queue, card) or { vars = {} }
        if UmaX.append_top3_roster_tooltip then
            UmaX.append_top3_roster_tooltip(info_queue, card, key)
        end
        if UmaX.append_top3_tooltip then
            UmaX.append_top3_tooltip(info_queue, card, key)
        end
        append_awakening_tooltip(key, info_queue, card)
        return ret
    end

    local orig_set_badges = center.set_badges
    center.set_badges = function(self, card, badges)
        if type(orig_set_badges) == "function" then
            pcall(orig_set_badges, self, card, badges)
        end
        if type(badges) == "table" and create_badge then
            local white = (G and G.C and G.C.WHITE) or HEX("FFFFFF")
            if UmaX.get_top3_badge_info then
                local t3_lbl, t3_col = UmaX.get_top3_badge_info(card, key)
                if t3_lbl and t3_col then
                    badges[#badges + 1] = create_badge(t3_lbl, t3_col, white, 0.9)
                end
            end
            if card and UmaX.is_awakened(card) then
                local label = UmaX.safe_localize("umax_badge_awakened", "决胜服★", "Signature*")
                badges[#badges + 1] = create_badge(label, G.C.UMAX.AWAKE, white, 1.0)
            elseif card and G and G.jokers and card.area == G.jokers then
                local prog, req = UmaX.get_awakening_progress(card)
                local prefix = UmaX.safe_localize("umax_badge_awake_prog", "觉醒", "Awake")
                badges[#badges + 1] = create_badge(prefix .. " " .. tostring(prog) .. "/" .. tostring(req), G.C.UMAX.TRAIN, white, 0.95)
            else
                local label = UmaX.safe_localize("umax_badge_awakenable", "可觉醒", "Awakenable")
                badges[#badges + 1] = create_badge(label, G.C.UMAX.TEAL, white, 0.95)
            end
        end
    end

    local orig_load = center.load
    center.load = function(self, card, card_table, other_card)
        if type(orig_load) == "function" then
            pcall(orig_load, self, card, card_table, other_card)
        end
        if card and UmaX.is_awakened(card) then
            local hook = ON_AWAKEN_HOOKS[key]
            if hook then hook(card) end
            UmaX.apply_awakened_sprite(card)
        elseif key == "j_uma_oguri" and card and card.ability and type(card.ability.extra) == "table" then
            local st = (card.ability.extra.state == 1) and 1 or 0
            card.ability.extra.state = st
            local sp = card.children and card.children.center
            if sp and type(sp.set_sprite_pos) == "function" then
                pcall(sp.set_sprite_pos, sp, { x = 5, y = st })
            end
        end
    end

    local orig_set_sprites = center.set_sprites
    center.set_sprites = function(self, card, front)
        if type(orig_set_sprites) == "function" then
            pcall(orig_set_sprites, self, card, front)
        end
        if card and UmaX.is_awakened(card) then
            UmaX.apply_awakened_sprite(card)
        elseif key == "j_uma_oguri" and card and card.ability and type(card.ability.extra) == "table" then
            local st = (card.ability.extra.state == 1) and 1 or 0
            card.ability.extra.state = st
            local sp = card.children and card.children.center
            if sp and type(sp.set_sprite_pos) == "function" then
                pcall(sp.set_sprite_pos, sp, { x = 5, y = st })
            end
        end
    end

    local orig_calc = center.calculate
    center.calculate = function(self, card, context)
        if not (card and context) then
            return orig_calc and orig_calc(self, card, context) or nil
        end
        if type(card.ability) == "table" and type(card.ability.extra) ~= "table" then
            card.ability.extra = {}
        end
        -- Suppress base-mod dynamic set_sprite_pos calls (e.g. j_uma_oguri / j_uma_bakushin)
        -- during orig_calc when awakened so Signature Form atlas/tile is never transiently
        -- overwritten or forced through redundant Quad rebuilds.
        local sp = UmaX.is_awakened(card) and card.children and card.children.center or nil
        local res
        if sp and type(sp.set_sprite_pos) == "function" then
            local raw_ssp = rawget(sp, "set_sprite_pos")
            local noop_ssp = function() end
            sp.set_sprite_pos = noop_ssp
            local ok, ret = pcall(extra_calc_fn, self, card, context, orig_calc)
            if sp.set_sprite_pos == noop_ssp then
                sp.set_sprite_pos = raw_ssp
            end
            if not ok then error(ret) end
            res = ret
        else
            res = extra_calc_fn(self, card, context, orig_calc)
        end
        -- Fallback guard if any path mutated sprite.atlas or sprite_pos without set_sprite_pos
        if UmaX.is_awakened(card) then
            local def = UmaX.AWAKENING_DEFS[key]
            local sp2 = card.children and card.children.center
            if def and def.awake_pos and sp2 then
                local cur = sp2.sprite_pos
                local is_valid_anim = (type(UmaX.is_awakened_anim_atlas_obj) == "function"
                    and UmaX.is_awakened_anim_atlas_obj(sp2.atlas, def)
                    and cur and cur.y == def.awake_pos.x)
                if not is_valid_anim then
                    local need_fix = (not cur) or cur.x ~= def.awake_pos.x or cur.y ~= def.awake_pos.y
                    if not need_fix and def.awake_atlas and G and G.ASSET_ATLAS and G.ASSET_ATLAS[def.awake_atlas] then
                        need_fix = (sp2.atlas ~= G.ASSET_ATLAS[def.awake_atlas])
                    end
                    if need_fix then
                        UmaX.apply_awakened_sprite(card)
                    end
                end
            end
        end
        return res
    end
    return true
end

function UmaX.apply_awakening_wrappers()
    local wrapped = 0
    for _, key in ipairs(UmaX._awakening_handler_order) do
        local fn = UmaX._awakening_handlers[key]
        if fn and apply_single_awakening_wrapper(key, fn) then
            wrapped = wrapped + 1
        end
    end
    return wrapped
end

-- Non-destructive center wrapper helper (exposed for src/awakening_v5_125.lua)
local function wrap_awakening_center(key, extra_calc_fn)
    if not UmaX._awakening_handlers[key] then
        UmaX._awakening_handler_order[#UmaX._awakening_handler_order + 1] = key
    end
    UmaX._awakening_handlers[key] = extra_calc_fn
    return apply_single_awakening_wrapper(key, extra_calc_fn)
end
UmaX.wrap_awakening_center = wrap_awakening_center
UmaX.ON_AWAKEN_HOOKS = ON_AWAKEN_HOOKS

-- Helper to merge two SMODS calculate return tables safely
local function merge_calc_res(a, b)
    if type(a) ~= "table" or next(a) == nil then return b end
    if type(b) ~= "table" or next(b) == nil then return a end
    local out = {}
    for k, v in pairs(a) do out[k] = v end
    local tail = out
    while type(tail.extra) == "table" do tail = tail.extra end
    tail.extra = b
    return out
end
UmaX.merge_calc_res = merge_calc_res

-- ============================================================================
-- Global Event Listeners for Specific Awakenings
-- ============================================================================

-- #1 Tokai Teio debuff absorption is handled pre-debuff inside core.lua's SMODS.debuff_card hook
-- so target cards never have debuff_sources polluted.

-- #15 Seeking the Pearl: forging a Negative Golden Pearl or collecting Pearls triggers awakening
function UmaX.on_golden_pearl_forged(golden_card)
    for _, seek in ipairs(UmaX.find_owned_jokers("j_uma_seek", false)) do
        if not UmaX.is_awakened(seek) then
            UmaX.trigger_awakening(seek)
        end
    end
end

function UmaX.on_pearl_created()
    for _, seek in ipairs(UmaX.find_owned_jokers("j_uma_seek", false)) do
        if not UmaX.is_awakened(seek) then
            UmaX.advance_awakening(seek, 1)
        end
    end
end

local seen_seek_eor = setmetatable({}, { __mode = "k" })

-- #15 Awakened Seeking the Pearl global pearl enhancement (+10 total mult & $2 per pearl when holding Golden Pearl)
UmaX.register_global_calculator("awakened_seek_pearls", function(context)
    if not (context and G and G.consumeables and G.consumeables.cards) then return nil end
    local has_awake_seek = false
    for _, s in ipairs(UmaX.find_owned_jokers("j_uma_seek", false)) do
        if UmaX.is_awakened(s) then has_awake_seek = true; break end
    end
    if not has_awake_seek then return nil end

    local golden_cnt, pearl_cnt = 0, 0
    for _, c in ipairs(G.consumeables.cards) do
        local ck = UmaX.get_card_key(c)
        if ck == "c_uma_golden_pearl" then golden_cnt = golden_cnt + 1
        elseif ck == "c_uma_pearl" then pearl_cnt = pearl_cnt + 1 end
    end
    if golden_cnt <= 0 then return nil end

    -- Each ordinary pearl upgrades from +3 to +10 Mult (+7 extra)
    if context.other_consumeable and UmaX.get_card_key(context.other_consumeable) == "c_uma_pearl" then
        return { mult = 7, message_card = context.other_consumeable }
    end

    -- EOR: each ordinary pearl yields $2
    if UmaX.is_end_of_round_main(context) and not seen_seek_eor[context] and pearl_cnt > 0 then
        seen_seek_eor[context] = true
        UmaX.give_dollars(pearl_cnt * 2)
    end
    return nil
end)

-- ============================================================================
-- WRAP ALL 18 EXISTING CORE AWAKENINGS
-- ============================================================================

-- 1. Tokai Teio (j_uma_teio)
wrap_awakening_center("j_uma_teio", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local awakened = UmaX.is_awakened(card)

    -- Track hospital recoveries OR Boss Blind wins without breaking leg
    if not awakened and not context.blueprint and not context.retrigger_joker then
        local recovered = math.max(0, 2 - (extra.maxBuff or 2))
        if recovered > (extra.umax_awake_prog or 0) then
            UmaX.advance_awakening(card, recovered, true)
            awakened = UmaX.is_awakened(card)
        elseif UmaX.is_end_of_round_main(context) and G and G.GAME and G.GAME.blind and G.GAME.blind.boss and not card.debuff then
            UmaX.advance_awakening(card, 1)
            awakened = UmaX.is_awakened(card)
        end
    end

    -- Awakened Teio skips breakLeg press_play roll entirely
    if awakened and context.press_play then
        return nil
    end

    return orig_calc and orig_calc(self, card, context) or nil
end)

-- 2. Haru Urara (j_uma_haru)
wrap_awakening_center("j_uma_haru", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local awakened = UmaX.is_awakened(card)

    if awakened and context.repetition and context.cardarea == G.play and context.other_card
        and not context.other_card.debuff
        and UmaX.has_enhancement(context.other_card, "m_uma_dirt")
    then
        local st = UmaX.ensure_state()
        local failed = (st and st.round_failed_hands) or 0
        return {
            message = localize("k_again_ex"),
            repetitions = 1 + failed,
            colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.UMAX.AWAKE,
            card = context.blueprint_card or card,
        }
    end

    local res = orig_calc and orig_calc(self, card, context) or nil

    if not awakened and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local st = UmaX.ensure_state()
        local failed = (st and st.round_failed_hands) or 0
        if failed > 0 then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 3. Sakura Bakushin O (j_uma_bakushin)
wrap_awakening_center("j_uma_bakushin", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local awakened = UmaX.is_awakened(card)

    if context.before and context.scoring_hand and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
        local first_c = context.scoring_hand[1]
        extra._first_card_chips = (first_c and first_c.get_chip_bonus and first_c:get_chip_bonus())
            or (first_c and first_c.base and first_c.base.nominal) or 0
    end

    if awakened then extra.mult_mod = 0 end
    local res = orig_calc and orig_calc(self, card, context) or nil

    if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local used = UmaX.get_round_hands_used()
        if not awakened then
            if used == 1 then
                UmaX.advance_awakening(card, 1)
            else
                UmaX.set_awakening_progress_raw(card, 0)
            end
        else
            local left = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left) or 0
            local gain = math.min(18, math.floor((extra._first_card_chips or 0) / 4) * left)
            if gain > 0 then
                extra.mult = (extra.mult or 0) + gain
                res = merge_calc_res(res, { message = localize({ type = "variable", key = "a_mult", vars = { gain } }), colour = G.C.MULT })
            end
        end
    end
    return res
end)

-- 4. Tamamo Cross (j_uma_tamamo)
local SEAL_POOL = { "Red", "Blue", "Gold", "Purple" }
wrap_awakening_center("j_uma_tamamo", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local awakened = UmaX.is_awakened(card)
    local pre_det = extra.detonated_bolts or 0
    local res = orig_calc and orig_calc(self, card, context) or nil

    if context.after and not context.blueprint and not context.retrigger_joker then
        local beat = UmaX.did_hand_beat_blind(context)
        local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
        if beat and pre_det > 0 then
            if awakened and context.scoring_hand and #context.scoring_hand > 0 then
                local first_c = context.scoring_hand[1]
                local last_c = context.scoring_hand[#context.scoring_hand]
                local function give_seal(c, tag)
                    if c and c.set_seal then
                        local idx = pseudorandom and pseudorandom(tag, 1, #SEAL_POOL) or 1
                        c:set_seal(SEAL_POOL[idx], nil, true)
                    end
                end
                give_seal(first_c, "umax_tamamo_seal_l")
                if last_c and last_c ~= first_c then give_seal(last_c, "umax_tamamo_seal_r") end
            elseif not awakened and is_boss and pre_det >= 3 then
                UmaX.advance_awakening(card, 1)
            end
        end
    end
    return res
end)

-- 5. Silence Suzuka (j_umax_suzuka)
wrap_awakening_center("j_umax_suzuka", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil

    if context.after and not context.blueprint and not context.retrigger_joker then
        local beat = UmaX.did_hand_beat_blind(context)
        if beat then
            local was_first = UmaX.was_hand_first()
            local clean_sweep = was_first or (not UmaX.has_discarded_this_round())
            if not UmaX.is_awakened(card) then
                if clean_sweep then
                    UmaX.advance_awakening_once_per_round(card, 1)
                end
            elseif was_first then
                local st = UmaX.ensure_state()
                if st then st.next_round_hand_size_bonus = (st.next_round_hand_size_bonus or 0) + 2 end
            end
        end
    end
    return res
end)

-- 6. Special Week (j_umax_spe)
wrap_awakening_center("j_umax_spe", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil

    if UmaX.is_awakened(card) and context.joker_main and UmaX.is_last_hand() and context.scoring_name then
        if UmaX.is_highest_level_hand(context.scoring_name) then
            local h = G and G.GAME and G.GAME.hands and G.GAME.hands[context.scoring_name]
            local lvl = (h and tonumber(h.level)) or 1
            res = merge_calc_res(res, { xmult = 1 + math.min(10, lvl) * 0.06, colour = G.C.UMAX.AWAKE })
        end
    end

    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local st = UmaX.ensure_state()
        if st and UmaX.is_strictly_increasing_scores(st.round_hand_scores) then
            UmaX.advance_awakening(card, 1)
        end
    end
    return res
end)

-- 7. Smart Falcon (j_umax_falco)
wrap_awakening_center("j_umax_falco", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil

    if UmaX.is_awakened(card) and context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
        if UmaX.has_enhancement(context.other_card, "m_uma_dirt") then
            res = merge_calc_res(res, { xmult = 1.06, colour = G.C.UMAX.AWAKE })
        end
    end

    if context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
        local dirt_cnt = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_dirt", true)
        if not UmaX.is_awakened(card) then
            if dirt_cnt >= 1 or ((G and G.GAME and G.GAME.uma_dirt_value) or 0) >= 8 then
                UmaX.advance_awakening_once_per_round(card, 1)
            end
        else
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.has_enhancement(c, "m_uma_dirt") then
                    if SMODS.pseudorandom_probability(card, "umax_falco_wealth", 1, 3) then
                        if c.add_sticker then c:add_sticker("uma_wealth", true)
                        else
                            c.ability = c.ability or {}
                            c.ability.uma_wealth = { extra = { safe = true } }
                        end
                    end
                end
            end
        end
    elseif not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
        local cur_ante = (G and G.GAME and G.GAME.round_resets and tonumber(G.GAME.round_resets.ante)) or 1
        if is_boss or cur_ante >= 2 or UmaX.count_deck_enhancement("m_uma_dirt") >= 1 then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 8. Hishi Amazon (j_umax_amazon)
wrap_awakening_center("j_umax_amazon", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil

    if UmaX.is_awakened(card) then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.has_enhancement(context.other_card, "m_uma_mossy") then
                local total_chips = (context.other_card.get_chip_bonus and context.other_card:get_chip_bonus())
                    or ((context.other_card.ability.bonus or 100) + (context.other_card.ability.perma_bonus or 0))
                local steps = math.floor(total_chips / 100)
                if steps > 0 then
                    res = merge_calc_res(res, { xmult = 1 + 0.25 * steps, colour = G.C.UMAX.MOSSY })
                end
            end
        end
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker and G and G.hand and G.hand.cards then
            for _, hc in ipairs(G.hand.cards) do
                if hc and UmaX.is_unenhanced(hc) and UmaX.is_number_card(hc) then
                    if SMODS.pseudorandom_probability(card, "umax_amazon_moss", 1, 2) then
                        hc:set_ability("m_uma_mossy", nil, true)
                        UmaX.increment_spread(1)
                    end
                end
            end
        end
    elseif (context.after or UmaX.is_end_of_round_main(context)) and not context.blueprint and not context.retrigger_joker then
        if context.after and context.scoring_hand then
            local m_scored = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_mossy", true)
            if m_scored > 0 then
                UmaX.advance_awakening(card, m_scored)
            end
        elseif UmaX.is_end_of_round_main(context) then
            local big_mossy = 0
            for _, pc in ipairs((G and G.playing_cards) or {}) do
                if pc and UmaX.has_enhancement(pc, "m_uma_mossy") and ((pc.ability and pc.ability.perma_bonus) or 0) >= 40 then
                    big_mossy = big_mossy + 1
                end
            end
            if big_mossy > 0 then
                UmaX.advance_awakening(card, big_mossy, true)
            elseif UmaX.count_deck_enhancement("m_uma_mossy") > 0 then
                UmaX.advance_awakening(card, 1)
            elseif G and G.GAME and G.GAME.round_resets and (G.GAME.round_resets.ante or 1) >= 2 then
                UmaX.advance_awakening_once_per_round(card, 1)
            end
        end
    end
    return res
end)

-- 9. Oguri Cap (j_uma_oguri)
wrap_awakening_center("j_uma_oguri", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    if type(extra.umax_eaten_ranks) ~= "table" then extra.umax_eaten_ranks = {} end
    -- Normalize state before base-mod jokers.lua:554 set_sprite_pos({ x = 5, y = state })
    extra.state = (extra.state == 1) and 1 or 0
    local pre_state = extra.state

    -- Intercept Oguri's eat event on EOR individual so we know exactly which card was eaten
    local pre_chips = extra.chips or 0
    local victim_rank, victim_enh, victim_ed, victim_seal, victim_spark_star = nil, nil, nil, nil, nil
    if context.end_of_round and context.individual and not context.game_over and not context.blueprint and context.other_card then
        victim_rank = UmaX.get_card_rank_id(context.other_card)
        victim_enh = UmaX.get_card_enhancement_key(context.other_card)
        local ed = context.other_card.edition
        if type(ed) == "string" then
            victim_ed = ed
        elseif type(ed) == "table" then
            victim_ed = ed.key
                or (ed.polychrome and "e_polychrome")
                or (ed.holo and "e_holo")
                or (ed.foil and "e_foil")
                or (ed.negative and "e_negative")
                or nil
        end
        victim_seal = context.other_card.seal
        if victim_seal and UmaX.is_spark_seal and UmaX.is_spark_seal(victim_seal) and UmaX.get_spark_star then
            victim_spark_star = UmaX.get_spark_star(context.other_card)
        end
    end

    -- For unawakened Oguri, unconditionally suppress base-mod jokers.lua:554 premature sprite update
    -- during orig_calc(); also guard against base-mod jokers.lua:560 nil .base crash on cards lacking .base!
    local res = nil
    local patched_no_base = nil
    if context.end_of_round and G and G.hand and G.hand.cards then
        for _, hc in ipairs(G.hand.cards) do
            if hc and hc.base == nil then
                patched_no_base = patched_no_base or {}
                patched_no_base[#patched_no_base + 1] = hc
                hc.base = { id = 99, nominal = 0 }
            end
        end
    end
    local ok_og, err_og = pcall(function()
        if orig_calc then
            local sp = (not UmaX.is_awakened(card)) and card.children and card.children.center or nil
            if sp and type(sp.set_sprite_pos) == "function" then
                local raw_ssp = rawget(sp, "set_sprite_pos")
                local noop_ssp = function() end
                sp.set_sprite_pos = noop_ssp
                local ok, ret = pcall(orig_calc, self, card, context)
                if sp.set_sprite_pos == noop_ssp then
                    sp.set_sprite_pos = raw_ssp
                end
                if not ok then error(ret) end
                res = ret
            elseif not (card.children and card.children.center) then
                local orig_children = card.children
                local temp_children = {}
                if type(orig_children) == "table" then
                    for ck, cv in pairs(orig_children) do temp_children[ck] = cv end
                end
                temp_children.center = { set_sprite_pos = function() end }
                card.children = temp_children
                local ok, ret = pcall(orig_calc, self, card, context)
                card.children = orig_children
                if not ok then error(ret) end
                res = ret
            else
                res = orig_calc(self, card, context)
            end
        end
    end)
    if patched_no_base then
        for _, hc in ipairs(patched_no_base) do hc.base = nil end
    end
    if not ok_og then error(err_og) end

    if (extra.chips or 0) > pre_chips and not context.blueprint and not context.retrigger_joker then
        if UmaX.is_awakened(card) and (victim_enh or victim_ed or victim_seal) and G and G.hand and G.hand.cards then
            -- Digest modifiers onto highest-rank remaining card in G.hand
            local best, best_id = nil, -1
            for _, hc in ipairs(G.hand.cards) do
                if hc and hc ~= context.other_card and not hc.removed then
                    local id = UmaX.get_card_rank_id(hc) or -1
                    if id > best_id then best_id = id; best = hc end
                end
            end
            if best then
                if victim_enh and best.set_ability then best:set_ability(victim_enh, nil, true) end
                if victim_ed and best.set_edition then best:set_edition(victim_ed, true, true) end
                if victim_seal then
                    if victim_spark_star and UmaX.set_spark_seal then
                        UmaX.set_spark_seal(best, victim_seal, victim_spark_star)
                    elseif best.set_seal then
                        best:set_seal(victim_seal, nil, true)
                    end
                end
            end
        elseif not UmaX.is_awakened(card) and victim_rank then
            local rk = "r" .. tostring(victim_rank)
            if not extra.umax_eaten_ranks[rk] then
                extra.umax_eaten_ranks[rk] = true
                local cnt = 0
                for _ in pairs(extra.umax_eaten_ranks) do cnt = cnt + 1 end
                UmaX.advance_awakening(card, cnt, true)
            end
        end
    end

    -- Sync unawakened Oguri's portrait immediately after eating (0->1) or setting_blind (1->0)
    -- so it never lags behind until the next unrelated consumable use.
    if not UmaX.is_awakened(card) and not context.blueprint and not context.retrigger_joker
        and (context.end_of_round or context.setting_blind)
    then
        local next_state = (extra.state == 1) and 1 or 0
        extra.state = next_state
        local sp2 = card.children and card.children.center or nil
        if sp2 and type(sp2.set_sprite_pos) == "function" then
            local cur = sp2.sprite_pos or sp2.pos
            if (extra.chips or 0) > pre_chips or pre_state ~= next_state or not cur or cur.x ~= 5 or cur.y ~= next_state then
                pcall(sp2.set_sprite_pos, sp2, { x = 5, y = next_state })
            end
        end
    end
    return res
end)

-- 10. Sakura Chiyono O (j_uma_chiyono)
wrap_awakening_center("j_uma_chiyono", function(self, card, context, orig_calc)
    local awakened = UmaX.is_awakened(card)
    local res = orig_calc and orig_calc(self, card, context) or nil

    if awakened and context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
        -- Uncapped: convert ALL remaining scoring Turf cards to Blossom
        for _, v in ipairs(context.scoring_hand) do
            if v and UmaX.has_enhancement(v, "m_uma_turf") and v.set_ability then
                v:set_ability("m_uma_blossom", nil, true)
                UmaX.increment_bloom(1, context.scoring_hand)
            end
        end
    elseif not awakened and context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
        local tb_cnt = 0
        for _, v in ipairs(context.scoring_hand) do
            if UmaX.is_turf_or_blossom(v) then tb_cnt = tb_cnt + 1 end
        end
        if tb_cnt >= 1 then UmaX.advance_awakening_once_per_round(card, 1) end
    elseif not awakened and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local deck_tb = UmaX.count_deck_enhancement("m_uma_turf") + UmaX.count_deck_enhancement("m_uma_blossom")
        if deck_tb >= 2 then UmaX.advance_awakening_once_per_round(card, 1) end
    end

    if awakened and context.joker_main then
        local blossoms = UmaX.count_deck_enhancement("m_uma_blossom")
        local groups = math.floor(blossoms / 4)
        if groups > 0 then
            res = merge_calc_res(res, { xchips = 1.15 ^ groups, colour = G.C.UMAX.PINK })
        end
    end
    return res
end)

-- 11. Vodka (j_uma_vodka)
wrap_awakening_center("j_uma_vodka", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local awakened = UmaX.is_awakened(card)
    local res = orig_calc and orig_calc(self, card, context) or nil

    if awakened then
        if context.individual and context.cardarea == G.play and context.other_card and UmaX.get_card_rank_id(context.other_card) == 12
            and not context.blueprint and not context.retrigger_joker and G and G.hand and G.hand.cards
        then
            for _, hc in ipairs(G.hand.cards) do
                if hc and not hc.debuff and UmaX.get_card_rank_id(hc) == 12 then
                    hc.ability = hc.ability or {}
                    hc.ability.perma_bonus = (hc.ability.perma_bonus or 0) + (extra.chips or 10)
                    hc.ability.perma_mult = (hc.ability.perma_mult or 0) + (extra.mult or 5)
                    if type(hc.juice_up) == "function" then pcall(hc.juice_up, hc, 0.25, 0.25) end
                    if SMODS and SMODS.calculate_effect then
                        pcall(SMODS.calculate_effect, { message = localize("k_upgrade_ex"), colour = G.C.UMAX.AWAKE }, hc)
                    end
                end
            end
        end
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
            if UmaX.get_card_rank_id(context.other_card) == 12 then
                res = merge_calc_res(res, { xmult = 1.2, colour = G.C.UMAX.AWAKE })
            end
        end
    elseif context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
        local q_cnt, big_qs = 0, 0
        for _, c in ipairs(context.scoring_hand) do
            if c and UmaX.get_card_rank_id(c) == 12 then
                q_cnt = q_cnt + 1
                if ((c.ability and c.ability.perma_bonus) or 0) >= 15 then
                    big_qs = big_qs + 1
                end
            end
        end
        if big_qs >= 1 or q_cnt >= 1 then UmaX.advance_awakening_once_per_round(card, 1) end
    end
    return res
end)

-- 12. Mihono Bourbon (j_uma_bourbon)
wrap_awakening_center("j_uma_bourbon", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    local st = UmaX.ensure_state()

    if UmaX.is_awakened(card) and context.setting_blind and not context.blueprint and not context.retrigger_joker then
        if st and (tonumber(st.last_round_hands_used) or 0) >= 1 and G and G.GAME and G.GAME.current_round then
            local cur_h = G.GAME.current_round.hands_left or 0
            local target_h = math.max(1, tonumber(st.last_round_hands_used) or 1)
            local excess = cur_h - target_h
            if excess > 0 then
                if type(ease_hands_played) == "function" then
                    ease_hands_played(-excess)
                else
                    G.GAME.current_round.hands_left = math.max(1, cur_h - excess)
                end
                if type(ease_discard) == "function" then
                    ease_discard(excess)
                else
                    G.GAME.current_round.discards_left = (G.GAME.current_round.discards_left or 0) + excess
                end
            end
        end
    elseif not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        if st and (st.bourbon_streak or 0) > 0 then
            UmaX.advance_awakening(card, st.bourbon_streak, true)
        end
    end
    return res
end)

-- 13. Meisho Doto (j_uma_doto)
wrap_awakening_center("j_uma_doto", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil

    if UmaX.is_end_of_round_main(context) and G and G.GAME and G.GAME.blind and G.GAME.blind.boss
        and not context.blueprint and not context.retrigger_joker
    then
        if UmaX.is_awakened(card) then
            extra.basechips = (extra.basechips or 8) + 5
            extra.basemult = (extra.basemult or 3) + 2
        else
            UmaX.advance_awakening(card, 1)
        end
    end

    if UmaX.is_awakened(card) and context.retrigger_joker_check and not context.retrigger_joker and context.other_card == card then
        local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
        if is_boss and context.other_context and context.other_context.joker_main then
            return { message = localize("k_again_ex"), repetitions = 1, card = card }
        end
    end
    return res
end)

-- 14. Gold Ship (j_uma_goldship)
local GOLDSHIP_SUIT_MAP = { [5] = "Spades", [6] = "Hearts", [7] = "Clubs", [8] = "Diamonds" }
wrap_awakening_center("j_uma_goldship", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    if type(extra.umax_gs_hands) ~= "table" then extra.umax_gs_hands = {} end
    local awakened = UmaX.is_awakened(card)

    if awakened then
        local rb = extra.randomBlind or 0
        -- Roll randomBlind at setting_blind WITHOUT applying negative debuffs/penalties
        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.randomBlind = pseudorandom and pseudorandom("goldship", 1, 8) or 1
            if UmaX.recalc_playing_card_debuffs then
                UmaX.recalc_playing_card_debuffs()
            elseif G and G.playing_cards and SMODS and SMODS.recalc_debuff then
                for _, pc in ipairs(G.playing_cards) do
                    if pc then pcall(SMODS.recalc_debuff, pc) end
                end
            end
            return { message = UmaX.safe_localize("umax_goldship_invert", "奇策反转！", "Inverted!"), colour = G.C.UMAX.AWAKE }
        end
        if context.joker_main then
            local rand_m = pseudorandom and pseudorandom("goldship_m", extra.min or 0, extra.max or 100) or 50
            if rb == 1 then
                return { mult = rand_m + 20, xmult = 1.35, colour = G.C.UMAX.AWAKE }
            end
            return { mult = rand_m }
        end
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if rb == 2 and context.other_card.is_face and context.other_card:is_face() then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            elseif GOLDSHIP_SUIT_MAP[rb] and UmaX.card_matches_suit(context.other_card, GOLDSHIP_SUIT_MAP[rb]) then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        end
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if rb == 3 then
                return { dollars = 2 }
            elseif rb == 4 and context.other_card.is_face and context.other_card:is_face() then
                return { chips = 40 }
            end
        end
        return nil
    end

    local pre_rb = extra.randomBlind or 0
    if pre_rb > 0 and not context.end_of_round and not context.blueprint and not context.retrigger_joker then
        extra.umax_gs_round_rb = pre_rb
    end
    local res = orig_calc and orig_calc(self, card, context) or nil
    if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local st = UmaX.ensure_state()
        local last_h = st and st.round_last_hand_name
        local effective_rb = pre_rb > 0 and pre_rb or (extra.umax_gs_round_rb or 0)
        extra.umax_gs_round_rb = 0
        if effective_rb > 0 and last_h then
            local dup = false
            for _, h in ipairs(extra.umax_gs_hands) do
                if h == last_h then dup = true; break end
            end
            if not dup then
                extra.umax_gs_hands[#extra.umax_gs_hands + 1] = last_h
                UmaX.advance_awakening(card, #extra.umax_gs_hands, true)
            else
                extra.umax_gs_hands = { last_h }
                UmaX.set_awakening_progress_raw(card, 1)
            end
        end
    end
    return res
end)

-- 15. Seeking the Pearl (j_uma_seek)
wrap_awakening_center("j_uma_seek", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local pearls = 0
        if G and G.consumeables and G.consumeables.cards then
            for _, c in ipairs(G.consumeables.cards) do
                local ck = UmaX.get_card_key(c)
                if ck == "c_uma_pearl" then pearls = pearls + 1
                elseif ck == "c_uma_golden_pearl" then pearls = pearls + 5 end
            end
        end
        if pearls > 0 then UmaX.advance_awakening(card, pearls, true) end
    end
    return res
end)

-- 16. Grass Wonder (j_umax_grass)
wrap_awakening_center("j_umax_grass", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil

    if context.joker_main and not context.blueprint and not context.retrigger_joker then
        local consumed = extra._last_consumed or 0
        if not UmaX.is_awakened(card) and consumed >= 10 then
            extra._pending_grass_awake = true
        elseif UmaX.is_awakened(card) and consumed >= 5 and context.scoring_hand and context.scoring_hand[1] then
            local left_c = context.scoring_hand[1]
            local gain = math.floor(consumed / 5) * 15
            left_c.ability = left_c.ability or {}
            left_c.ability.perma_bonus = (left_c.ability.perma_bonus or 0) + gain
            if type(left_c.juice_up) == "function" then pcall(left_c.juice_up, left_c, 0.3, 0.3) end
            if SMODS and SMODS.calculate_effect then
                pcall(SMODS.calculate_effect, {
                    message = localize({ type = "variable", key = "a_chips", vars = { gain } }),
                    colour = G.C.CHIPS,
                }, left_c)
            end
        end
    end
    if context.after and extra._pending_grass_awake and not context.blueprint and not context.retrigger_joker then
        extra._pending_grass_awake = nil
        UmaX.advance_awakening_once_per_round(card, 1)
    elseif not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local d_used = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.discards_used) or 0
        if d_used >= 1 then UmaX.advance_awakening_once_per_round(card, 1) end
    end
    return res
end)

-- 17. Mejiro McQueen (j_umax_mcqueen)
wrap_awakening_center("j_umax_mcqueen", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil

    if UmaX.is_awakened(card) and context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
        local dom_suit = UmaX.get_dominant_suit(context.scoring_hand)
        if dom_suit and UmaX.card_matches_suit(context.other_card, dom_suit) then
            local oc = context.other_card
            if UmaX.has_enhancement(oc, "m_bonus") then res = merge_calc_res(res, { chips = 30 })
            elseif UmaX.has_enhancement(oc, "m_mult") then res = merge_calc_res(res, { mult = 4 })
            elseif UmaX.has_enhancement(oc, "m_glass") then res = merge_calc_res(res, { xmult = 2 })
            elseif UmaX.has_enhancement(oc, "m_uma_turf") then res = merge_calc_res(res, { xchips = 1.1 })
            elseif UmaX.has_enhancement(oc, "m_uma_blossom") then res = merge_calc_res(res, { xchips = 1.25 }) end
        end
    elseif not UmaX.is_awakened(card) and context.after and not context.blueprint and not context.retrigger_joker then
        if not UmaX.was_hand_first() and G and G.hand and G.hand.cards then
            local dom_suit = UmaX.get_dominant_suit(context.scoring_hand)
            if dom_suit then
                local held_match = 0
                for _, hc in ipairs(G.hand.cards) do
                    if hc and not hc.debuff and UmaX.card_matches_suit(hc, dom_suit) then held_match = held_match + 1 end
                end
                if held_match >= 2 then UmaX.advance_awakening_once_per_round(card, 1) end
            end
        end
    end
    return res
end)

-- 18. Narita Taishin (j_umax_taishin)
wrap_awakening_center("j_umax_taishin", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    if context.before and not context.blueprint and not context.retrigger_joker then
        extra._was_clutch = UmaX.is_last_hand()
    end
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.after and extra._was_clutch and not context.blueprint and not context.retrigger_joker then
        extra._was_clutch = false
        if UmaX.did_hand_beat_blind(context) then
            UmaX.advance_awakening(card, 1)
        end
    end
    return res
end)

-- ============================================================================
-- WRAP ALL 22 NEW V2 AWAKENINGS
-- ============================================================================

-- 19. Wonder Acute (j_umax_acute)
wrap_awakening_center("j_umax_acute", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.after and not context.blueprint and not context.retrigger_joker then
        local dirt_hand = (G and G.hand and G.hand.cards) and UmaX.count_enhancement_in_list(G.hand.cards, "m_uma_dirt", true) or 0
        local dirt_play = context.scoring_hand and UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_dirt", true) or 0
        if (UmaX.did_hand_beat_blind(context) and dirt_hand >= 1) or dirt_play >= 1 then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    elseif not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        if UmaX.count_deck_enhancement("m_uma_dirt") >= 1 or (G and G.GAME and G.GAME.round_resets and (G.GAME.round_resets.ante or 1) >= 2) then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 20. El Condor Pasa (j_umax_condor)
wrap_awakening_center("j_umax_condor", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local tb = UmaX.count_deck_enhancement("m_uma_turf") + UmaX.count_deck_enhancement("m_uma_blossom")
        local dm = UmaX.count_deck_enhancement("m_uma_dirt") + UmaX.count_deck_enhancement("m_uma_mossy")
        if (tb >= 1 and dm >= 1) or (tb + dm >= 3) or (G and G.GAME and G.GAME.round_resets and (G.GAME.round_resets.ante or 1) >= 2) then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 21. Kawakami Princess (j_umax_kawakami)
wrap_awakening_center("j_umax_kawakami", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and not context.blueprint and not context.retrigger_joker then
        if (extra.umax_smash_count or 0) > (extra._last_kawakami_smash or 0) then
            extra._last_kawakami_smash = extra.umax_smash_count
            UmaX.advance_awakening_once_per_round(card, 1)
        elseif context.after and context.scoring_hand then
            local fcnt = 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and c.is_face and c:is_face() then fcnt = fcnt + 1 end
            end
            if fcnt >= 2 then UmaX.advance_awakening_once_per_round(card, 1) end
        end
    end
    return res
end)

-- 22. King Halo (j_umax_kinghalo)
wrap_awakening_center("j_umax_kinghalo", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
        local has_k, has_q, face_n = false, false, 0
        for _, c in ipairs(context.scoring_hand) do
            if c and not c.debuff then
                local id = UmaX.get_card_rank_id(c)
                if id == 13 then has_k = true end
                if id == 12 then has_q = true end
                if c.is_face and c:is_face() then face_n = face_n + 1 end
            end
        end
        for _, hc in ipairs((G and G.hand and G.hand.cards) or {}) do
            if hc and not hc.debuff and UmaX.get_card_rank_id(hc) == 12 then has_q = true; break end
        end
        if (has_k and has_q) or face_n >= 2 then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 23. Aston Machan (j_umax_machan)
wrap_awakening_center("j_umax_machan", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and not context.blueprint and not context.retrigger_joker then
        if (extra.distinct_count or 0) > (extra._last_machan_dist or 0) then
            extra._last_machan_dist = extra.distinct_count
            UmaX.advance_awakening_once_per_round(card, 1)
        elseif context.after and context.scoring_hand and UmaX.did_hand_beat_blind(context) and #context.scoring_hand <= 3 then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 24. Ines Fujin (j_umax_ines)
wrap_awakening_center("j_umax_ines", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and not context.blueprint and not context.retrigger_joker then
        if (extra.umax_ines_hits or 0) > (extra._last_ines_hits or 0) then
            extra._last_ines_hits = extra.umax_ines_hits
            UmaX.advance_awakening_once_per_round(card, 1)
        elseif context.after and UmaX.was_hand_first() and UmaX.did_hand_beat_blind(context) then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 25. Winning Ticket (j_umax_ticket)
wrap_awakening_center("j_umax_ticket", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local d_left = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.discards_left) or 0
        local d_used = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.discards_used) or 0
        if d_left == 0 or d_used >= 1 then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 26. Rice Shower (j_umax_rice)
wrap_awakening_center("j_umax_rice", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
        if is_boss or UmaX.is_last_hand() then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 27. Hishi Miracle (j_umax_miracle)
wrap_awakening_center("j_umax_miracle", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local st = UmaX.ensure_state()
        local misses = (st and ((st.round_lucky_misses or 0) + (st.round_prob_fails or 0))) or 0
        if misses > 0 or (st and (st.round_failed_hands or 0) >= 1) then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 28. Verxina (j_umax_verxina)
wrap_awakening_center("j_umax_verxina", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    if context.before and context.scoring_name and not context.blueprint and not context.retrigger_joker then
        local rank = UmaX.get_hand_play_rank(context.scoring_name)
        extra._was_rank2 = (rank == 2)
    end
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.after and extra._was_rank2 and not context.blueprint and not context.retrigger_joker then
        extra._was_rank2 = false
        if UmaX.did_hand_beat_blind(context) then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 29. Satono Diamond (j_umax_diamond)
wrap_awakening_center("j_umax_diamond", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and not context.blueprint and not context.retrigger_joker then
        if context.after and context.scoring_hand then
            local dia_n = 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.card_matches_suit(c, "Diamonds") then
                    dia_n = dia_n + 1
                end
            end
            if dia_n >= 2 then UmaX.advance_awakening_once_per_round(card, 1) end
        elseif UmaX.is_end_of_round_main(context) then
            local dollars = (G and G.GAME and G.GAME.dollars) or 0
            if dollars >= 12 or (dollars > 0 and dollars % 10 == 0) then
                UmaX.advance_awakening_once_per_round(card, 1)
            end
        end
    end
    return res
end)

-- 30. Tsurumaru Tsuyoshi (j_umax_tsuyoshi)
wrap_awakening_center("j_umax_tsuyoshi", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and G and G.GAME and G.GAME.blind and G.GAME.blind.boss
        and not context.blueprint and not context.retrigger_joker
    then
        local low_cnt = 0
        for _, j in ipairs((G and G.jokers and G.jokers.cards) or {}) do
            local raw = UmaX.get_top3_ratio(UmaX.get_card_race(j))
            if raw ~= nil and raw < 0.6 then low_cnt = low_cnt + 1 end
        end
        if low_cnt >= 2 then UmaX.advance_awakening_once_per_round(card, 1) end
    end
    return res
end)

-- 31. Stay Gold (j_umax_staygold)
wrap_awakening_center("j_umax_staygold", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and (extra.umax_staygold_hits or 0) > (extra._last_staygold_hits or 0)
        and not context.blueprint and not context.retrigger_joker
    then
        extra._last_staygold_hits = extra.umax_staygold_hits
        UmaX.advance_awakening_once_per_round(card, 1)
    end
    return res
end)

-- 32. Shinko Windy (j_umax_windy)
wrap_awakening_center("j_umax_windy", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.joker_main and extra._last_branch and not context.blueprint and not context.retrigger_joker then
        local branch = extra._last_branch
        extra._last_branch = nil
        if branch == "mult" then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 33. Eishin Flash (j_umax_flash)
wrap_awakening_center("j_umax_flash", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    if context.setting_blind and not context.blueprint and not context.retrigger_joker then
        local st = UmaX.ensure_state()
        extra._no_skip_this_blind = not (st and st.blind_skipped_last)
    end
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local bchips = (G and G.GAME and G.GAME.blind and G.GAME.blind.chips) or 0
        local st = UmaX.ensure_state()
        local total_score = math.max((G and G.GAME and G.GAME.chips) or 0, (st and st.round_expected_chips) or 0)
        if extra._no_skip_this_blind ~= false and bchips > 0 and total_score >= bchips * 1.50 then
            UmaX.advance_awakening_once_per_round(card, 1)
        else
            UmaX.set_awakening_progress_raw(card, 0)
        end
    end
    return res
end)

-- 34. Jungle Pocket (j_umax_pocket)
wrap_awakening_center("j_umax_pocket", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and G and G.GAME and G.GAME.blind and G.GAME.blind.boss
        and not context.blueprint and not context.retrigger_joker
    then
        UmaX.advance_awakening_once_per_round(card, 1)
    end
    return res
end)

-- 35. Narita Top Road (j_umax_ntr)
wrap_awakening_center("j_umax_ntr", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
        local is_straight = (context.poker_hands and next(context.poker_hands["Straight"] or {}) ~= nil)
            or context.scoring_name == "Straight" or context.scoring_name == "Straight Flush" or context.scoring_name == "Royal Flush"
        local distinct_r, rseen = 0, {}
        for _, c in ipairs(context.scoring_hand) do
            local id = UmaX.get_card_rank_id(c)
            if id and not rseen[id] then rseen[id] = true; distinct_r = distinct_r + 1 end
        end
        if is_straight then
            UmaX.advance_awakening_once_per_round(card, 2)
        elseif distinct_r >= 4 then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 36. Zenno Rob Roy (j_umax_robroy)
wrap_awakening_center("j_umax_robroy", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.after and context.scoring_hand and #context.scoring_hand > 0
        and not context.blueprint and not context.retrigger_joker
    then
        local all_odd, all_even = true, true
        for _, c in ipairs(context.scoring_hand) do
            if not UmaX.is_odd_rank(c) then all_odd = false end
            if not UmaX.is_even_rank(c) then all_even = false end
        end
        if all_odd or all_even then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 37. Sounds of Earth (j_umax_sounds)
wrap_awakening_center("j_umax_sounds", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.after and not context.blueprint and not context.retrigger_joker then
        local function count_rs(tbl)
            if type(tbl) ~= "table" then return 0, 0 end
            local ranks, suits = {}, {}
            local rc, sc = 0, 0
            for _, c in ipairs(tbl) do
                local id = UmaX.get_card_rank_id(c)
                if id and not ranks[id] then ranks[id] = true; rc = rc + 1 end
                local s = UmaX.get_card_primary_suit(c)
                if s and not suits[s] then suits[s] = true; sc = sc + 1 end
            end
            return rc, sc
        end
        local src_rc, src_sc = count_rs(context.scoring_hand)
        local full_rc, full_sc = count_rs(context.full_hand)
        if (src_rc >= 2 and src_sc >= 2) or (full_sc >= 3) then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    return res
end)

-- 38. Dantsu Flame (j_umax_dantsu)
wrap_awakening_center("j_umax_dantsu", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.after and not context.blueprint and not context.retrigger_joker then
        if UmaX.did_hand_beat_blind(context) and G and G.hand and G.hand.cards then
            local enh_cnt = 0
            for _, hc in ipairs(G.hand.cards) do
                if hc and UmaX.is_enhanced(hc) then enh_cnt = enh_cnt + 1 end
            end
            if enh_cnt >= 1 then UmaX.advance_awakening_once_per_round(card, 1) end
        end
    end
    return res
end)

-- 39. Rhein Kraft (j_umax_kraft)
wrap_awakening_center("j_umax_kraft", function(self, card, context, orig_calc)
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and not context.blueprint and not context.retrigger_joker then
        if context.using_consumeable then
            UmaX.advance_awakening_once_per_round(card, 1)
        elseif UmaX.is_end_of_round_main(context) then
            local lim = UmaX.get_real_consumable_limit()
            local cur = UmaX.count_real_consumables()
            if lim > 0 and cur >= lim then
                UmaX.advance_awakening_once_per_round(card, 1)
            end
        end
    end
    return res
end)

-- 40. Buena Vista (j_umax_buena)
wrap_awakening_center("j_umax_buena", function(self, card, context, orig_calc)
    local extra = card.ability.extra
    local res = orig_calc and orig_calc(self, card, context) or nil
    if not UmaX.is_awakened(card) and context.individual and context.cardarea == G.hand and not context.end_of_round
        and context.other_card and not context.other_card.debuff and not context.blueprint and not context.retrigger_joker
    then
        if UmaX.has_enhancement(context.other_card, "m_steel") or UmaX.has_enhancement(context.other_card, "m_gold") then
            UmaX.advance_awakening_once_per_round(card, 1)
        end
    end
    if not UmaX.is_awakened(card) and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
        local sg = UmaX.count_deck_enhancement("m_steel") + UmaX.count_deck_enhancement("m_gold")
        if sg >= 1 then UmaX.advance_awakening_once_per_round(card, 1) end
    end
    return res
end)

UmaX.sync_registered_uma_jokers()
UmaX.apply_awakening_wrappers()
UmaX.install_awakened_copy_hook()
if UmaX.register_post_inject then
    UmaX.register_post_inject("sync_uma_jokers", UmaX.sync_registered_uma_jokers)
    UmaX.register_post_inject("awakening_40", UmaX.apply_awakening_wrappers)
    UmaX.register_post_inject("copy_card_awakened_sprite", UmaX.install_awakened_copy_hook)
end
