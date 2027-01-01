-- UmaSeasonExpanded V3 Module 1: 5-Weather Stacking Engine & 6 Track/Weather Consumables
-- Non-mutually-exclusive weather stacks: Natural base (Dual Track deck only) + manual Sun/Rain stacks

local seen_weather_before = setmetatable({}, { __mode = "k" })
local seen_weather_after = setmetatable({}, { __mode = "k" })
local seen_weather_eor = setmetatable({}, { __mode = "k" })

-- ============================================================================
-- 1. Atlas & ConsumableType
-- ============================================================================
SMODS.Atlas({
    key = "umax_consumables",
    prefix_config = { key = false },
    path = "umax_consumables.png",
    px = 71,
    py = 95,
})

SMODS.ConsumableType({
    key = "umax_track",
    primary_colour = G.C.UMAX.TRACK,
    secondary_colour = G.C.UMAX.TRACK_LIGHT,
    collection_rows = { 3, 3 },
    shop_rate = 1.0,
    default = "c_umax_lay_turf",
})

-- ============================================================================
-- 2. Helpers & 5-Weather Stacking Engine
-- ============================================================================
function UmaX.is_dual_track_deck()
    return UmaX.get_selected_back_key() == "b_umax_dual_track"
end

function UmaX.is_in_active_blind()
    if not (G and G.GAME and G.GAME.blind) then return false end
    if G.GAME.blind.in_blind then return true end
    local blind_chips = tonumber(G.GAME.blind.chips) or 0
    if blind_chips > 0 and G.STATES and G.STATE == G.STATES.SELECTING_HAND then
        return true
    end
    return false
end

function UmaX.recalc_playing_card_debuffs()
    if not (G and G.playing_cards and SMODS and SMODS.recalc_debuff) then return end
    for _, v in ipairs(G.playing_cards) do
        if v then
            pcall(SMODS.recalc_debuff, v)
        end
    end
end

local function set_enh_safe(card, enh_key)
    if not (card and enh_key) then return false end
    if type(card.set_ability) == "function" then
        local target = (G and G.P_CENTERS and G.P_CENTERS[enh_key]) or enh_key
        local ok = pcall(card.set_ability, card, target, nil, true)
        if ok then return true end
        ok = pcall(card.set_ability, card, enh_key, nil, true)
        if ok then return true end
    end
    return false
end

local function notify_weather_banner(text, colour)
    if not text then return end
    if attention_text and G and G.ROOM then
        pcall(attention_text, {
            text = text,
            scale = 0.7,
            hold = 1.4,
            backdrop_colour = colour or G.C.UMAX.TRACK,
            align = "cm",
            major = G.ROOM,
            offset = { x = 0, y = -2.0 },
        })
    end
end

function UmaX.get_effective_weather_stacks()
    local st = UmaX.ensure_state()
    if not st then return 0, 0 end
    local is_dual = UmaX.is_dual_track_deck()
    local nat_sun = (is_dual and st.natural_weather == "sun") and 1 or 0
    local nat_rain = (is_dual and st.natural_weather == "rain") and 1 or 0
    local eff_sun = nat_sun + (tonumber(st.weather_sun_stacks) or 0)
    local eff_rain = nat_rain + (tonumber(st.weather_rain_stacks) or 0)
    return eff_sun, eff_rain
end

function UmaX.get_active_weather()
    local eff_sun, eff_rain = UmaX.get_effective_weather_stacks()
    if eff_sun >= 1 and eff_rain >= 1 then
        return "sunshower"
    elseif eff_sun >= 2 and eff_rain == 0 then
        return "heatwave"
    elseif eff_sun == 1 and eff_rain == 0 then
        return "sunny"
    elseif eff_sun == 0 and eff_rain >= 2 then
        return "typhoon"
    elseif eff_sun == 0 and eff_rain == 1 then
        return "rain"
    end
    return nil
end

function UmaX.is_dirt_debuff_immune()
    local w = UmaX.get_active_weather()
    return w == "rain" or w == "typhoon" or w == "sunshower"
end

function UmaX.get_weather_display_name(w)
    if w == "sunny" then
        return UmaX.safe_localize("umax_weather_name_sunny", "晴天·良场", "Sunny - Firm")
    elseif w == "heatwave" then
        return UmaX.safe_localize("umax_weather_name_heatwave", "烈日·高速场", "Heatwave - Fast")
    elseif w == "rain" then
        return UmaX.safe_localize("umax_weather_name_rain", "降雨·重马场", "Rain - Heavy")
    elseif w == "typhoon" then
        return UmaX.safe_localize("umax_weather_name_typhoon", "台风·泥泞沼泽", "Typhoon - Mire")
    elseif w == "sunshower" then
        return UmaX.safe_localize("umax_weather_name_sunshower", "太阳雨·双栖奇迹", "Sunshower - Dual Miracle")
    end
    return UmaX.safe_localize("umax_weather_name_none", "无天象", "Clear")
end

function UmaX.get_weather_effect_summary(w)
    if w == "sunny" then
        return UmaX.safe_localize("umax_weather_eff_sunny", "草/樱+15筹且蔓延+1", "Turf+15 & +1 spread")
    elseif w == "heatwave" then
        return UmaX.safe_localize("umax_weather_eff_heatwave", "草/樱+30筹X1.2；3手-1上限", "Turf+30 X1.2; H3 -1 hand")
    elseif w == "rain" then
        return UmaX.safe_localize("umax_weather_eff_rain", "泥+4倍且免削弱；苔+25筹", "Dirt+4 no debuff; Moss+25")
    elseif w == "typhoon" then
        return UmaX.safe_localize("umax_weather_eff_typhoon", "泥+8倍双递增；苔+50筹", "Dirt+8 2x ramp; Moss+50")
    elseif w == "sunshower" then
        return UmaX.safe_localize("umax_weather_eff_sunshower", "无阻力！草+泥同手X1.5", "No debuff! Turf+Dirt X1.5")
    end
    return UmaX.safe_localize("umax_weather_eff_none", "使用晴天或暴雨叠天象", "Use Sunny or Rain")
end

function UmaX.get_weather_scope_label()
    local st = UmaX.ensure_state()
    if UmaX.has_voucher("v_umax_all_weather") or (st and st.weather_scope == "ante") then
        return UmaX.safe_localize("umax_weather_scope_ante", "整底注", "Full Ante")
    end
    return UmaX.safe_localize("umax_weather_scope_blind", "本盲注", "This Blind")
end

function UmaX.roll_natural_weather(seed_tag)
    local st = UmaX.ensure_state()
    if not st or not UmaX.is_dual_track_deck() then return nil end
    local pick = 1
    if type(pseudorandom) == "function" then
        pick = pseudorandom(seed_tag or ("umax_nat_weather_" .. tostring((G.GAME and G.GAME.round_resets and G.GAME.round_resets.ante) or 1)), 1, 2)
    end
    st.natural_weather = (pick == 1) and "sun" or "rain"
    UmaX.recalc_playing_card_debuffs()
    local label = (st.natural_weather == "sun")
        and UmaX.safe_localize("umax_nat_weather_sun", "本底注自然气象：晴天", "Ante Weather: Sunny")
        or UmaX.safe_localize("umax_nat_weather_rain", "本底注自然气象：降雨", "Ante Weather: Rainy")
    notify_weather_banner(label, (st.natural_weather == "sun") and G.C.UMAX.WEATHER_SUN or G.C.UMAX.WEATHER_RAIN)
    return st.natural_weather
end

function UmaX.restore_heatwave_hand_penalty()
    local st = UmaX.ensure_state()
    if not st then return false end
    local pen = tonumber(st.heatwave_hand_penalty) or 0
    if pen > 0 then
        if G and G.hand then
            UmaX.change_area_limit(G.hand, pen)
        end
        st.heatwave_hand_penalty = 0
        return true
    end
    st.heatwave_hand_penalty = 0
    return false
end

function UmaX.maybe_apply_heatwave_penalty()
    local st = UmaX.ensure_state()
    if not st then return false end
    if UmaX.get_active_weather() ~= "heatwave" or UmaX.has_voucher("v_umax_all_weather") or (UmaX.has_owned_joker and UmaX.has_owned_joker("j_umax_northflight")) then
        return false
    end
    if (tonumber(st.heatwave_hand_penalty) or 0) > 0 then
        return false
    end
    local played = math.max(
        (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_played) or 0,
        type(st.round_hand_scores) == "table" and #st.round_hand_scores or 0
    )
    if played >= 2 and G and G.hand then
        UmaX.change_area_limit(G.hand, -1)
        st.heatwave_hand_penalty = 1
        return true
    end
    return false
end

function UmaX.clear_manual_weather()
    local st = UmaX.ensure_state()
    if not st then return false end
    st.weather_sun_stacks = 0
    st.weather_rain_stacks = 0
    st.weather_scope = UmaX.has_voucher("v_umax_all_weather") and "ante" or "blind"
    UmaX.recalc_playing_card_debuffs()
    return true
end

function UmaX.add_weather_stack(kind)
    local st = UmaX.ensure_state()
    if not st then return nil, nil, nil end

    if kind == "sun" then
        st.weather_sun_stacks = (tonumber(st.weather_sun_stacks) or 0) + 1
        st.weather_changed_for_zephyr = true
    elseif kind == "rain" then
        st.weather_rain_stacks = (tonumber(st.weather_rain_stacks) or 0) + 1
        st.weather_changed_for_zephyr = true
    end

    if UmaX.has_voucher("v_umax_all_weather") then
        st.weather_scope = "ante"
    elseif st.weather_scope ~= "ante" then
        st.weather_scope = "blind"
    end

    local eff_sun, eff_rain = UmaX.get_effective_weather_stacks()
    local converted = nil
    -- Overstack (>=3 total effective stacks): upgrade duration to full ante & convert 1 unenhanced hand card
    if (eff_sun + eff_rain) >= 3 then
        st.weather_scope = "ante"
        if G and G.hand and G.hand.cards then
            local plain = {}
            for _, c in ipairs(G.hand.cards) do
                if c and UmaX.is_unenhanced(c) then
                    plain[#plain + 1] = c
                end
            end
            if #plain > 0 then
                local idx = 1
                if #plain > 1 and type(pseudorandom) == "function" then
                    idx = pseudorandom("umax_weather_overstack", 1, #plain)
                end
                converted = plain[idx] or plain[1]
                local target_enh = (kind == "sun") and "m_uma_turf" or "m_uma_dirt"
                set_enh_safe(converted, target_enh)
                if type(converted.juice_up) == "function" then
                    pcall(converted.juice_up, converted, 0.3, 0.3)
                end
            end
        end
    end

    UmaX.recalc_playing_card_debuffs()
    local active = UmaX.get_active_weather()
    if active ~= "heatwave" and (st.heatwave_hand_penalty or 0) > 0 then
        UmaX.restore_heatwave_hand_penalty()
    elseif active == "heatwave" then
        UmaX.maybe_apply_heatwave_penalty()
    end
    local colour = (active == "sunshower" and G.C.UMAX.GOLD_PEARL)
        or ((active == "sunny" or active == "heatwave") and G.C.UMAX.WEATHER_SUN)
        or G.C.UMAX.WEATHER_RAIN
    notify_weather_banner(UmaX.get_weather_display_name(active), colour)
    return active, st.weather_scope, converted
end

-- Non-destructive SMODS.debuff_card hook so Dirt cards stay immune to direct debuffs under Rain/Typhoon/Sunshower
if SMODS and type(SMODS.debuff_card) == "function" and not UmaX._v3_weather_debuff_hooked then
    UmaX._v3_weather_debuff_hooked = true
    local prev_debuff_card = SMODS.debuff_card
    function SMODS.debuff_card(card, debuff, source)
        if card and debuff and card.base and UmaX.has_enhancement(card, "m_uma_dirt") and UmaX.is_dirt_debuff_immune() then
            card.debuff = false
            return
        end
        return prev_debuff_card(card, debuff, source)
    end
end

-- ============================================================================
-- 3. Global Calculator for 5-Weather Engine
-- ============================================================================
UmaX.register_global_calculator("v3_weather_engine", function(context)
    if not context then return nil end
    local st = UmaX.ensure_state()
    if not st then return nil end

    -- Clear transient heatwave hand penalty if deck/state no longer has active heatwave
    local w = UmaX.get_active_weather()
    local is_dual = UmaX.is_dual_track_deck()
    local all_weather = UmaX.has_voucher("v_umax_all_weather")
    if not context.debuff_card and w ~= "heatwave" and (st.heatwave_hand_penalty or 0) > 0 then
        UmaX.restore_heatwave_hand_penalty()
    end

    -- Dirt debuff immunity under Rain / Typhoon / Sunshower
    if context.debuff_card and UmaX.is_dirt_debuff_immune() and UmaX.has_enhancement(context.debuff_card, "m_uma_dirt") then
        return { prevent_debuff = true }
    end

    -- Heatwave 3rd-hand+ temporary -1 hand size fallback (if stacked into Heatwave right before hand 3+)
    if context.before and not seen_weather_before[context] then
        seen_weather_before[context] = true
        UmaX.maybe_apply_heatwave_penalty()
    end

    -- Individual scoring card effects
    if w and context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
        local c = context.other_card
        local is_turf = UmaX.is_turf_or_blossom(c)
        local is_dirt = UmaX.has_enhancement(c, "m_uma_dirt")
        local is_mossy = UmaX.has_enhancement(c, "m_uma_mossy")
        local is_plain = UmaX.is_unenhanced(c)
        local cur_chips = (type(c.get_chip_bonus) == "function" and c:get_chip_bonus())
            or ((c.base and c.base.nominal or 0) + (c.ability and c.ability.bonus or 0) + (c.ability and c.ability.perma_bonus or 0))
        cur_chips = math.max(0, tonumber(cur_chips) or 0)

        local out = {}

        if w == "sunny" then
            if is_turf then
                out.chips = (out.chips or 0) + 15
                out.colour = G.C.UMAX.WEATHER_SUN
            elseif is_dual and is_dirt and cur_chips > 0 then
                out.chips = (out.chips or 0) - math.min(10, cur_chips)
            end
        elseif w == "heatwave" then
            if is_turf then
                out.chips = (out.chips or 0) + 30
                out.xmult = 1.2
                out.colour = G.C.UMAX.WEATHER_SUN
            elseif is_dual and is_dirt and cur_chips > 0 then
                out.chips = (out.chips or 0) - math.min(10, cur_chips)
            end
        elseif w == "rain" then
            if is_dirt then
                out.mult = (out.mult or 0) + 4
                out.colour = G.C.UMAX.WEATHER_RAIN
            elseif is_mossy then
                out.chips = (out.chips or 0) + 25
                out.colour = G.C.UMAX.MOSSY
            elseif is_dual and is_turf and cur_chips > 0 then
                out.chips = (out.chips or 0) - math.min(10, cur_chips)
            end
        elseif w == "typhoon" then
            if is_dirt then
                if G and G.GAME then
                    G.GAME.uma_dirt_value = (G.GAME.uma_dirt_value or 0) + 1
                end
                out.mult = (out.mult or 0) + 8
                out.colour = G.C.UMAX.WEATHER_RAIN
            elseif is_mossy then
                out.chips = (out.chips or 0) + 50
                out.colour = G.C.UMAX.MOSSY
            elseif is_dual and is_turf and cur_chips > 0 then
                out.chips = (out.chips or 0) - math.min(10, cur_chips)
            elseif is_plain and not all_weather and cur_chips > 0 then
                local pen = math.floor(cur_chips / 2)
                if pen > 0 then
                    out.chips = (out.chips or 0) - pen
                end
            end
        elseif w == "sunshower" then
            if is_turf then
                out.chips = (out.chips or 0) + 15
                out.colour = G.C.UMAX.GOLD_PEARL
            elseif is_dirt then
                out.mult = (out.mult or 0) + 4
                out.colour = G.C.UMAX.GOLD_PEARL
            elseif is_mossy then
                out.chips = (out.chips or 0) + 25
                out.colour = G.C.UMAX.GOLD_PEARL
            end
        end

        if next(out) ~= nil then
            return out
        end
    end

    -- Sunshower dual-terrain synergy X1.5 Mult on mod main_scoring
    if w == "sunshower" and UmaX.is_mod_main_scoring(context) and type(context.scoring_hand) == "table" then
        local has_turf, has_dirt = false, false
        for _, c in ipairs(context.scoring_hand) do
            if c and not c.debuff then
                if UmaX.is_turf_or_blossom(c) then has_turf = true end
                if UmaX.is_dirt_or_mossy(c) then has_dirt = true end
            end
        end
        if has_turf and has_dirt then
            return {
                xmult = 1.5,
                message = UmaX.safe_localize("umax_sunshower_miracle", "太阳雨奇迹！X1.5", "Sunshower Miracle! X1.5"),
                colour = G.C.UMAX.GOLD_PEARL,
            }
        end
    end

    -- Post-hand spread (Sunny/Heatwave/Sunshower), Heatwave pre-Hand-3 draw penalty, & Typhoon bog flip
    if context.after and not seen_weather_after[context] then
        seen_weather_after[context] = true
        -- Apply Heatwave -1 hand size right after Hand 2 completes (BEFORE drawing Hand 3!)
        UmaX.maybe_apply_heatwave_penalty()
        if (w == "sunny" or w == "heatwave" or w == "sunshower") and type(context.scoring_hand) == "table" then
            local has_turf = false
            for _, c in ipairs(context.scoring_hand) do
                if UmaX.is_turf_or_blossom(c) then
                    has_turf = true
                    break
                end
            end
            if has_turf then
                local spreads = (w == "heatwave") and 2 or 1
                for i = 1, spreads do
                    UmaX.spread_one_in_hand(context.scoring_hand, "umax_weather_spread_" .. tostring(i))
                end
            end
        end

        if w == "typhoon" and not all_weather and G and G.hand and G.hand.cards then
            local plain_faceup = {}
            for _, hc in ipairs(G.hand.cards) do
                if hc and UmaX.is_unenhanced(hc) and hc.facing ~= "back" then
                    plain_faceup[#plain_faceup + 1] = hc
                end
            end
            if #plain_faceup > 0 then
                local idx = 1
                if #plain_faceup > 1 and type(pseudorandom) == "function" then
                    idx = pseudorandom("umax_typhoon_flip", 1, #plain_faceup)
                end
                local victim = plain_faceup[idx] or plain_faceup[1]
                if victim then
                    if type(victim.flip) == "function" then
                        pcall(victim.flip, victim)
                    else
                        victim.facing = "back"
                    end
                end
            end
        end
    end

    -- End-of-round cleanup & Ante transition natural weather roll
    if UmaX.is_end_of_round_main(context) and not seen_weather_eor[context] then
        seen_weather_eor[context] = true
        UmaX.restore_heatwave_hand_penalty()
        local is_boss = (G and G.GAME and G.GAME.blind and G.GAME.blind.boss) and true or false
        if is_boss then
            UmaX.clear_manual_weather()
            if is_dual then
                local next_ante = ((G and G.GAME and G.GAME.round_resets and G.GAME.round_resets.ante) or 1) + 1
                UmaX.roll_natural_weather("umax_nat_ante_" .. tostring(next_ante))
            end
        elseif st.weather_scope ~= "ante" then
            UmaX.clear_manual_weather()
        end
    end

    if context.starting_shop then
        UmaX.restore_heatwave_hand_penalty()
    end

    return nil
end)

-- ============================================================================
-- 4. 6 Track & Weather Consumables (set = "umax_track", umax_consumables y = 0)
-- ============================================================================
local function can_use_highlighted_hand(card, default_max)
    if not (G and G.hand and G.hand.highlighted) then return false end
    local max_h = (card and card.ability and card.ability.max_highlighted) or default_max or 2
    local cnt = #G.hand.highlighted
    return cnt >= 1 and cnt <= max_h
end

local function finish_hand_consumable()
    if G and G.hand and type(G.hand.unhighlight_all) == "function" then
        G.hand:unhighlight_all()
    end
end

-- 1. Lay Turf (c_umax_lay_turf, $3)
SMODS.Consumable({
    key = "lay_turf",
    set = "umax_track",
    cost = 3,
    atlas = "umax_consumables",
    pos = { x = 0, y = 0 },
    config = { max_highlighted = 2 },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 2
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_turf then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_turf
        end
        return { vars = { max_h } }
    end,
    can_use = function(self, card)
        return can_use_highlighted_hand(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted) then return end
        for _, target in ipairs(G.hand.highlighted) do
            if target then
                set_enh_safe(target, "m_uma_turf")
                if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
            end
        end
        finish_hand_consumable()
    end,
})

-- 2. Mud Splash (c_umax_mud_splash, $3)
SMODS.Consumable({
    key = "mud_splash",
    set = "umax_track",
    cost = 3,
    atlas = "umax_consumables",
    pos = { x = 1, y = 0 },
    config = { max_highlighted = 2 },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 2
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_dirt then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_dirt
        end
        return { vars = { max_h } }
    end,
    can_use = function(self, card)
        return can_use_highlighted_hand(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted) then return end
        for _, target in ipairs(G.hand.highlighted) do
            if target then
                set_enh_safe(target, "m_uma_dirt")
                if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
            end
        end
        finish_hand_consumable()
    end,
})

-- 3. Sakura Fete (c_umax_sakura_fete, $4)
SMODS.Consumable({
    key = "sakura_fete",
    set = "umax_track",
    cost = 4,
    atlas = "umax_consumables",
    pos = { x = 2, y = 0 },
    config = { max_highlighted = 3 },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 3
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_blossom then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_blossom
        end
        return { vars = { max_h } }
    end,
    can_use = function(self, card)
        return can_use_highlighted_hand(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted) then return end
        for _, target in ipairs(G.hand.highlighted) do
            if target then
                if UmaX.has_enhancement(target, "m_uma_blossom") then
                    target.ability = target.ability or {}
                    target.ability.perma_bonus = (tonumber(target.ability.perma_bonus) or 0) + 25
                    UmaX.increment_bloom(1)
                elseif UmaX.has_enhancement(target, "m_uma_turf") then
                    set_enh_safe(target, "m_uma_blossom")
                    UmaX.increment_bloom(1)
                else
                    set_enh_safe(target, "m_uma_turf")
                end
                if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
            end
        end
        finish_hand_consumable()
    end,
})

-- 4. Moss Carve (c_umax_moss_carve, $3)
SMODS.Consumable({
    key = "moss_carve",
    set = "umax_track",
    cost = 3,
    atlas = "umax_consumables",
    pos = { x = 3, y = 0 },
    config = { max_highlighted = 2, extra = { stone_bonus = 40 } },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 2
        local bonus = (card and card.ability and card.ability.extra and card.ability.extra.stone_bonus) or self.config.extra.stone_bonus or 40
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_mossy then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_mossy
        end
        return { vars = { max_h, bonus } }
    end,
    can_use = function(self, card)
        return can_use_highlighted_hand(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted) then return end
        local bonus = (card and card.ability and card.ability.extra and card.ability.extra.stone_bonus) or self.config.extra.stone_bonus or 40
        for _, target in ipairs(G.hand.highlighted) do
            if target then
                local was_stone = UmaX.has_enhancement(target, "m_stone")
                set_enh_safe(target, "m_uma_mossy")
                if was_stone then
                    target.ability = target.ability or {}
                    target.ability.perma_bonus = (tonumber(target.ability.perma_bonus) or 0) + bonus
                end
                if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
            end
        end
        finish_hand_consumable()
    end,
})

-- 5. Weather Sunny (c_umax_weather_sunny, $4)
SMODS.Consumable({
    key = "weather_sunny",
    set = "umax_track",
    cost = 4,
    atlas = "umax_consumables",
    pos = { x = 4, y = 0 },
    config = {},
    loc_vars = function(self, info_queue, card)
        local active = UmaX.get_active_weather()
        local eff_sun, eff_rain = UmaX.get_effective_weather_stacks()
        return { vars = { UmaX.get_weather_display_name(active), eff_sun, eff_rain } }
    end,
    can_use = function(self, card)
        return UmaX.is_in_active_blind()
    end,
    use = function(self, card, area, copier)
        UmaX.add_weather_stack("sun")
    end,
})

-- 6. Weather Rain (c_umax_weather_rain, $4)
SMODS.Consumable({
    key = "weather_rain",
    set = "umax_track",
    cost = 4,
    atlas = "umax_consumables",
    pos = { x = 5, y = 0 },
    config = {},
    loc_vars = function(self, info_queue, card)
        local active = UmaX.get_active_weather()
        local eff_sun, eff_rain = UmaX.get_effective_weather_stacks()
        return { vars = { UmaX.get_weather_display_name(active), eff_sun, eff_rain } }
    end,
    can_use = function(self, card)
        return UmaX.is_in_active_blind()
    end,
    use = function(self, card, area, copier)
        UmaX.add_weather_stack("rain")
    end,
})
