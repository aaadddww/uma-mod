-- UmaSeasonExpanded V4: 37 New Official Umamusume Jokers (128 -> 165 Pure Umamusume Roster)
-- Rarity Split: 14 Common (R1) / 14 Uncommon (R2) / 7 Rare (R3) / 2 Legendary (R4)
-- Atlas: umax_jokers_v4 (10x4, slots 0..36)
-- Strictly primitive persistence; Blueprint/Retrigger state-mutation safe.

local function v4_pos(idx)
    return { x = idx % 10, y = math.floor(idx / 10) }
end

local function reg_v4_joker(def)
    def.atlas = def.atlas or "umax_jokers_v4"
    def.pools = def.pools or { uma_jokers = true }
    if def.perishable_compat == nil then def.perishable_compat = true end
    if def.eternal_compat == nil then def.eternal_compat = true end
    if def.blueprint_compat == nil then def.blueprint_compat = true end
    if def.in_pool == nil then
        def.in_pool = function(self, args) return true end
    end
    local obj = SMODS.Joker(def)
    UmaX.register_uma_joker(obj.key or ("j_umax_" .. def.key))
    return obj
end

local function has_consecutive_run(cards, min_len)
    if type(cards) ~= "table" or #cards < min_len then return false end
    local ranks = {}
    for _, c in ipairs(cards) do
        if c and not c.debuff then
            local id = UmaX.get_card_rank_id(c)
            if id then
                ranks[id] = true
                if id == 14 then ranks[1] = true end -- Ace low
            end
        end
    end
    local run = 0
    for r = 1, 14 do
        if ranks[r] then
            run = run + 1
            if run >= min_len then return true end
        else
            run = 0
        end
    end
    return false
end

local function count_distinct_suits(cards)
    if type(cards) ~= "table" then return 0 end
    local seen = {}
    local wilds = 0
    for _, c in ipairs(cards) do
        if c and not c.debuff then
            if c.ability and c.ability.name == "Wild Card" then
                wilds = wilds + 1
            else
                local s = UmaX.get_card_primary_suit(c)
                if s then seen[s] = true end
            end
        end
    end
    local cnt = 0
    for _ in pairs(seen) do cnt = cnt + 1 end
    return math.min(4, cnt + wilds)
end

local function count_deck_spark_colors()
    if not (G and G.playing_cards) then return 0 end
    local seen = {}
    for _, c in ipairs(G.playing_cards) do
        if c and c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) then
            seen[c.seal] = true
        end
    end
    local n = 0
    for _ in pairs(seen) do n = n + 1 end
    return n
end

local function count_scoring_terrains(cards)
    if type(cards) ~= "table" then return 0 end
    local seen = {}
    for _, c in ipairs(cards) do
        if c and not c.debuff then
            if UmaX.has_enhancement(c, "m_uma_turf") then seen.turf = true
            elseif UmaX.has_enhancement(c, "m_uma_blossom") then seen.blossom = true
            elseif UmaX.has_enhancement(c, "m_uma_dirt") then seen.dirt = true
            elseif UmaX.has_enhancement(c, "m_uma_mossy") then seen.mossy = true
            end
        end
    end
    local n = 0
    for _ in pairs(seen) do n = n + 1 end
    return n
end

-- Weak per-context guards for once-per-hand checks
local seen_genuine_shatter = setmetatable({}, { __mode = "k" })
local seen_genuine_hand_has_glass = setmetatable({}, { __mode = "k" })

-- ============================================================================
-- A. 14 COMMON R1 JOKERS (pos 0..13)
-- ============================================================================

-- 1. Yamanin Zephyr (j_umax_zephyr) -- R1 / $4
reg_v4_joker({
    key = "zephyr",
    rarity = 1,
    cost = 4,
    pos = v4_pos(0),
    blueprint_compat = true,
    config = { extra = { chips = 75, mult = 12, xmult = 1.65, race = { r1 = 8, r2 = 5, r3 = 1, rt = 20 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
        local st = UmaX.ensure_state()
        local armed = (st and st.weather_changed_for_zephyr) and UmaX.loc_text("就绪", "Ready") or UmaX.loc_text("未就绪", "Idle")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 75, extra.mult or 12, extra.xmult or 1.65, armed, w and UmaX.get_weather_display_name(w) or UmaX.loc_text("无", "None") } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local st = UmaX.ensure_state()

        if context.joker_main then
            local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
            local res = {}
            if w then
                res.chips = extra.chips or 75
                res.mult = extra.mult or 12
            else
                res.chips = 35
                res.mult = 6
            end
            if st and st.weather_changed_for_zephyr then
                res.xmult = extra.xmult or 1.65
            end
            if next(res) then
                res.colour = G.C.UMAX.WEATHER_SUN
                return res
            end
        end

        if context.after and not context.blueprint and not context.retrigger_joker then
            if st and st.weather_changed_for_zephyr then
                st.weather_changed_for_zephyr = false
            end
        end
    end,
})

-- 2. Sakura Chitose O (j_umax_chitose) -- R1 / $5
reg_v4_joker({
    key = "chitose",
    rarity = 1,
    cost = 5,
    pos = v4_pos(1),
    blueprint_compat = true,
    config = { extra = { chips = 45, mult = 8, race = { r1 = 9, r2 = 2, r3 = 3, rt = 17 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS then
            if G.P_CENTERS.m_uma_blossom then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_blossom end
            if G.P_CENTERS.m_uma_turf then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_turf end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 35, extra.mult or 8 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 35, mult = 6, colour = G.C.UMAX.PINK }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.has_enhancement(context.other_card, "m_uma_blossom") then
                return { chips = extra.chips or 45, mult = extra.mult or 8, colour = G.C.UMAX.PINK }
            elseif UmaX.has_enhancement(context.other_card, "m_uma_turf") then
                return { chips = 25, mult = 5, colour = G.C.UMAX.TRACK }
            end
        end

        if context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            local bcnt = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_blossom", true)
            if bcnt >= 1 and G and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    if hc and UmaX.is_unenhanced(hc) and hc.set_ability then
                        hc:set_ability("m_uma_turf", nil, true)
                        if UmaX.increment_spread then UmaX.increment_spread(1, context.scoring_hand) end
                        return { message = UmaX.loc_text("樱落铺草！", "Turf Spread!"), colour = G.C.UMAX.TRACK }
                    end
                end
            end
        end
    end,
})

-- 3. Blast Onepiece (j_umax_blast) -- R1 / $5
reg_v4_joker({
    key = "blast",
    rarity = 1,
    cost = 5,
    pos = v4_pos(2),
    blueprint_compat = true,
    config = { extra = { chips = 30, rain_mult = 12, race = { r1 = 7, r2 = 0, r3 = 0, rt = 19 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS then
            if G.P_CENTERS.m_uma_dirt then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_dirt end
            if G.P_CENTERS.m_uma_mossy then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_mossy end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 30, extra.rain_mult or 12 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 35, mult = 6, colour = G.C.UMAX.MOSSY }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local c = context.other_card
            local is_dirt = UmaX.has_enhancement(c, "m_uma_dirt")
            local is_mossy = UmaX.has_enhancement(c, "m_uma_mossy")
            if is_dirt or is_mossy then
                local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
                local res = { chips = extra.chips or 30, mult = 4, colour = G.C.UMAX.MOSSY }
                if is_mossy and (w == "rain" or w == "typhoon" or w == "sunshower") then
                    res.mult = extra.rain_mult or 12
                end
                return res
            end
        end
    end,
})

-- 4. Believe (j_umax_believe) -- R1 / $4
reg_v4_joker({
    key = "believe",
    rarity = 1,
    cost = 4,
    pos = v4_pos(3),
    blueprint_compat = true,
    config = { extra = { chips = 75, mult = 14, dollars = 4, race = { r1 = 10, r2 = 6, r3 = 1, rt = 26 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 75, extra.mult or 14, extra.dollars or 4 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and context.scoring_hand then
            local full_str = context.poker_hands and (
                (context.poker_hands["Straight"] and next(context.poker_hands["Straight"]))
                or (context.poker_hands["Straight Flush"] and next(context.poker_hands["Straight Flush"]))
            )
            local is_str = full_str or has_consecutive_run(context.scoring_hand, 3)
            if is_str then
                local res = { chips = extra.chips or 75, mult = extra.mult or 14, colour = G.C.UMAX.PACE }
                if full_str then res.xmult = 1.35 end
                if UmaX.is_first_hand and UmaX.is_first_hand() then
                    res.dollars = extra.dollars or 4
                end
                return res
            end
            return { chips = 28, mult = 5, colour = G.C.UMAX.PACE }
        end
    end,
})

-- 5. Genuine (j_umax_genuine) -- R1 / $4
reg_v4_joker({
    key = "genuine",
    rarity = 1,
    cost = 4,
    pos = v4_pos(4),
    blueprint_compat = true,
    config = { extra = { chips = 25, mult = 0, mult_gain = 4, max_mult = 80, had_glass = false, shattered = false, race = { r1 = 5, r2 = 5, r3 = 1, rt = 17 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_glass then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 25, extra.mult_gain or 4, extra.mult or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.before and not context.blueprint and not context.retrigger_joker then
            extra.had_glass = false
            extra.shattered = false
            if type(context.scoring_hand) == "table" then
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and UmaX.has_enhancement(c, "m_glass") then
                        extra.had_glass = true
                        break
                    end
                end
            end
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.card_matches_suit(context.other_card, "Hearts") then
                return { chips = extra.chips or 25, mult = 3, colour = G.C.CHIPS }
            end
        end

        if context.joker_main and (extra.mult or 0) > 0 then
            return { mult = extra.mult }
        end

        if context.destroy_card and not context.blueprint and not context.retrigger_joker then
            local dc = context.destroy_card
            if dc and (dc.glass_trigger or dc.shattered) and UmaX.has_enhancement(dc, "m_glass") then
                extra.shattered = true
            end
        end

        if context.after and not context.blueprint and not context.retrigger_joker then
            if extra.had_glass and not extra.shattered then
                local cap = extra.max_mult or 80
                if (extra.mult or 0) < cap then
                    extra.mult = math.min(cap, (extra.mult or 0) + (extra.mult_gain or 4))
                    extra.had_glass = false
                    return { message = localize({ type = "variable", key = "a_mult", vars = { extra.mult_gain or 4 } }), colour = G.C.MULT }
                end
            end
            extra.had_glass = false
            extra.shattered = false
        end
    end,
})

-- 6. Daring Heart (j_umax_daringheart) -- R1 / $5
reg_v4_joker({
    key = "daringheart",
    rarity = 1,
    cost = 5,
    pos = v4_pos(5),
    blueprint_compat = true,
    config = { extra = { chips = 90, mult = 18, race = { r1 = 3, r2 = 2, r3 = 4, rt = 19 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 90, extra.mult or 18 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and type(context.scoring_hand) == "table" then
            local reds, blacks = 0, 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    local is_r = UmaX.card_matches_suit(c, "Hearts") or UmaX.card_matches_suit(c, "Diamonds")
                    local is_b = UmaX.card_matches_suit(c, "Spades") or UmaX.card_matches_suit(c, "Clubs")
                    if is_r and not is_b then reds = reds + 1
                    elseif is_b and not is_r then blacks = blacks + 1
                    elseif is_r and is_b then
                        if reds <= blacks then reds = reds + 1 else blacks = blacks + 1 end
                    end
                end
            end
            if reds == blacks and reds >= 2 then
                return { chips = extra.chips or 90, mult = extra.mult or 18, xmult = 1.35, colour = G.C.UMAX.PINK }
            elseif reds == 1 and blacks == 1 then
                return { chips = math.floor((extra.chips or 90) / 2), mult = math.floor((extra.mult or 18) / 2), colour = G.C.UMAX.PINK }
            end
        end
    end,
})

-- 7. Happy Meek (j_umax_meek) -- R1 / $4
reg_v4_joker({
    key = "meek",
    rarity = 1,
    cost = 4,
    pos = v4_pos(6),
    blueprint_compat = true,
    config = { extra = { chips_per = 20, mult_per = 3, fallback_chips = 40, race = { r1 = 4, r2 = 3, r3 = 2, rt = 12 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_per or 20, extra.mult_per or 3, extra.fallback_chips or 40 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local sealed = 0
            if type(context.scoring_hand) == "table" then
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and c.seal then sealed = sealed + 1 end
                end
            end
            if G and G.hand and G.hand.cards then
                for _, c in ipairs(G.hand.cards) do
                    if c and not c.debuff and c.seal then sealed = sealed + 1 end
                end
            end
            if sealed > 0 then
                return { chips = sealed * (extra.chips_per or 20), mult = sealed * (extra.mult_per or 3), colour = G.C.UMAX.BLUE_SPARK }
            elseif UmaX.is_first_hand and UmaX.is_first_hand() then
                return { chips = extra.fallback_chips or 40, mult = 4, colour = G.C.CHIPS }
            end
        end
    end,
})

-- 8. Bitter Glasse (j_umax_glasse) -- R1 / $5
reg_v4_joker({
    key = "glasse",
    rarity = 1,
    cost = 5,
    pos = v4_pos(7),
    blueprint_compat = true,
    config = { extra = { chips = 15, mult = 3, chips_gain = 8, mult_gain = 1, max_chips = 150, max_mult = 28, race = { r1 = 6, r2 = 2, r3 = 1, rt = 11 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 8, extra.mult_gain or 1, extra.chips or 15, extra.mult or 3 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            local n = #context.removed
            if n > 0 then
                extra.chips = math.min(extra.max_chips or 150, (extra.chips or 15) + n * (extra.chips_gain or 8))
                extra.mult = math.min(extra.max_mult or 28, (extra.mult or 3) + n * (extra.mult_gain or 1))
                return { message = UmaX.loc_text("烈焰蓄能！", "Charged!"), colour = G.C.UMAX.CRIMSON }
            end
        end

        if context.joker_main and ((extra.chips or 15) > 0 or (extra.mult or 3) > 0) then
            return { chips = extra.chips or 15, mult = extra.mult or 3 }
        end
    end,
})

-- 9. Little Cocon (j_umax_cocon) -- R1 / $4
reg_v4_joker({
    key = "cocon",
    rarity = 1,
    cost = 4,
    pos = v4_pos(8),
    blueprint_compat = true,
    config = { extra = { chips_per_star = 12, mult_per_star = 2, pair_xmult = 1.35, race = { r1 = 5, r2 = 3, r3 = 2, rt = 11 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_per_star or 12, extra.mult_per_star or 2, extra.pair_xmult or 1.35 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local c = context.other_card
            if c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) then
                local stars = UmaX.get_spark_star and UmaX.get_spark_star(c) or 1
                return {
                    chips = stars * (extra.chips_per_star or 12),
                    mult = stars * (extra.mult_per_star or 2),
                    colour = G.C.UMAX.GOLD_PEARL,
                }
            end
        end

        if context.joker_main then
            if UmaX.has_owned_joker and UmaX.has_owned_joker("j_umax_glasse") then
                return { xmult = extra.pair_xmult or 1.35, colour = G.C.UMAX.CRIMSON }
            elseif type(context.scoring_hand) == "table" then
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) then
                        return { xmult = 1.25, colour = G.C.UMAX.GOLD_PEARL }
                    end
                end
            end
        end
    end,
})

-- 10. Rigantona (j_umax_rigantona) -- R1 / $4
reg_v4_joker({
    key = "rigantona",
    rarity = 1,
    cost = 4,
    pos = v4_pos(9),
    blueprint_compat = true,
    config = { extra = { chips = 85, mult = 16, min_held = 4, race = { r1 = 6, r2 = 2, r3 = 2, rt = 14 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.min_held or 4, extra.chips or 85, extra.mult or 16 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local hn = context.scoring_name or ""
            local held = (G and G.hand and G.hand.cards) and #G.hand.cards or 0
            if (hn == "High Card" or hn == "Pair" or hn == "Two Pair") and held >= (extra.min_held or 4) then
                return { chips = extra.chips or 85, mult = extra.mult or 16, colour = G.C.UMAX.TEAL }
            end
            return { chips = 30, mult = 5, colour = G.C.UMAX.TEAL }
        end
    end,
})

-- 11. Sonon Elfie (j_umax_sonon) -- R1 / $4
reg_v4_joker({
    key = "sonon",
    rarity = 1,
    cost = 4,
    pos = v4_pos(10),
    blueprint_compat = true,
    config = { extra = { chips_per = 30, mult_per = 5, charges = 0, max_charges = 5, race = { r1 = 5, r2 = 4, r3 = 1, rt = 13 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_per or 30, extra.mult_per or 5, extra.charges or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.charges = 0
        end

        if context.pre_discard and not context.blueprint and not context.retrigger_joker then
            extra.charges = math.min(extra.max_charges or 5, (extra.charges or 0) + 1)
            return { message = UmaX.loc_text("蓄力+1", "Charge +1"), colour = G.C.UMAX.PACE }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and type(context.scoring_hand) == "table" and context.scoring_hand[1] == context.other_card
            and (extra.charges or 0) > 0
        then
            return {
                chips = extra.charges * (extra.chips_per or 30),
                mult = extra.charges * (extra.mult_per or 5),
                colour = G.C.UMAX.PACE,
            }
        end

        if context.after and not context.blueprint and not context.retrigger_joker then
            extra.charges = 0
        end
    end,
})

-- 12. Sugar Lights (j_umax_sugarlights) -- R1 / $5
reg_v4_joker({
    key = "sugarlights",
    rarity = 1,
    cost = 5,
    pos = v4_pos(11),
    blueprint_compat = true,
    config = { extra = { chips = 50, dollars = 2, active_round = false, race = { r1 = 7, r2 = 3, r3 = 2, rt = 15 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local status = extra.active_round and UmaX.loc_text("已激活", "Active") or UmaX.loc_text("待触发", "Idle")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 50, extra.dollars or 2, status } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.active_round = false
        end

        if context.using_consumeable and context.consumeable and not context.blueprint and not context.retrigger_joker then
            local set_name = context.consumeable.ability and context.consumeable.ability.set
            if not extra.active_round and (set_name == "umax_track" or set_name == "umax_training" or set_name == "Planet") then
                extra.active_round = true
                return { dollars = extra.dollars or 2, message = UmaX.loc_text("机械充能！", "Charged!"), colour = G.C.UMAX.TEAL }
            end
        end

        if context.joker_main then
            if extra.active_round then
                return { chips = (extra.chips or 50) + 40, mult = 12, colour = G.C.CHIPS }
            end
            return { chips = 45, mult = 6, colour = G.C.CHIPS }
        end
    end,
})

-- 13. Saint Lite (j_umax_saintlite) -- R1 / $5
reg_v4_joker({
    key = "saintlite",
    rarity = 1,
    cost = 5,
    pos = v4_pos(12),
    blueprint_compat = true,
    config = { extra = { chips = 0, chips_gain = 5, rounds_held = 0, req_rounds = 2, race = { r1 = 9, r2 = 1, r3 = 1, rt = 12 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 5, extra.req_rounds or 2, extra.chips or 0, extra.rounds_held or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.using_consumeable and context.consumeable and not context.blueprint and not context.retrigger_joker then
            local set_name = context.consumeable.ability and context.consumeable.ability.set
            if set_name == "umax_training" or set_name == "Planet" or set_name == "Tarot" then
                extra.chips = math.min(200, (extra.chips or 0) + (extra.chips_gain or 5))
                return { message = localize({ type = "variable", key = "a_chips", vars = { extra.chips_gain or 5 } }), colour = G.C.CHIPS }
            end
        end

        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint and not context.retrigger_joker then
            extra.rounds_held = (extra.rounds_held or 0) + 1
        end

        if context.selling_self and not context.blueprint and not context.retrigger_joker then
            if (extra.rounds_held or 0) >= (extra.req_rounds or 2) and G and G.jokers and G.jokers.cards then
                for _, j in ipairs(G.jokers.cards) do
                    if j and j ~= card and UmaX.get_awakening_def and UmaX.get_awakening_def(j) and not UmaX.is_awakened(j) then
                        if UmaX.advance_awakening then
                            UmaX.advance_awakening(j, 1)
                        end
                        return { message = UmaX.loc_text("传承启蒙！+1觉醒", "Mentored! +1 Awake"), colour = G.C.UMAX.AWAKE }
                    end
                end
            end
        end

        if context.joker_main and (extra.chips or 0) > 0 then
            return { chips = extra.chips }
        end
    end,
})

-- 14. Speed Symboli (j_umax_speedsymboli) -- R1 / $5
reg_v4_joker({
    key = "speedsymboli",
    rarity = 1,
    cost = 5,
    pos = v4_pos(13),
    blueprint_compat = true,
    config = { extra = { chips = 70, mult = 10, dollars = 2, race = { r1 = 17, r2 = 8, r3 = 5, rt = 43 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 70, extra.mult or 10, extra.dollars or 2 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            if UmaX.is_first_hand and UmaX.is_first_hand()
                and type(context.scoring_hand) == "table" and #context.scoring_hand >= 4
            then
                local st = UmaX.ensure_state()
                local no_prob = st and ((st.round_prob_successes or 0) + (st.round_prob_fails or 0) == 0)
                local res = { chips = extra.chips or 70, mult = extra.mult or 10, colour = G.C.UMAX.GOLD_PEARL }
                if no_prob then
                    res.dollars = extra.dollars or 2
                end
                return res
            end
            return { chips = 28, mult = 5, colour = G.C.UMAX.GOLD_PEARL }
        end
    end,
})

-- ============================================================================
-- B. 14 UNCOMMON R2 JOKERS (pos 14..27)
-- ============================================================================

-- 15. North Flight (j_umax_northflight) -- R2 / $6
reg_v4_joker({
    key = "northflight",
    rarity = 2,
    cost = 6,
    pos = v4_pos(14),
    blueprint_compat = true,
    config = { extra = { max_retrig = 3, race = { r1 = 8, r2 = 2, r3 = 0, rt = 11 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.max_retrig or 3 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and UmaX.count_deck_enhancement("m_uma_turf") == 0 and UmaX.count_deck_enhancement("m_uma_blossom") == 0 then
            return { chips = 45, mult = 8, colour = G.C.UMAX.TRACK }
        end

        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
            local lim = (w == "sunny" or w == "heatwave" or w == "sunshower") and (extra.max_retrig or 3) or 1
            if UmaX.is_turf_or_blossom(context.other_card) and type(context.scoring_hand) == "table" then
                local seen = 0
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and UmaX.is_turf_or_blossom(c) then
                        seen = seen + 1
                        if c == context.other_card then
                            if seen <= lim then
                                return {
                                    message = localize("k_again_ex"),
                                    repetitions = 1,
                                    card = card,
                                }
                            end
                            break
                        end
                    end
                end
            end
        end
    end,
})

-- 16. Daiichi Ruby (j_umax_ruby) -- R2 / $7
reg_v4_joker({
    key = "ruby",
    rarity = 2,
    cost = 7,
    pos = v4_pos(15),
    blueprint_compat = true,
    config = { extra = { chips = 20, xmult = 1.2, dollars = 3, race = { r1 = 6, r2 = 5, r3 = 0, rt = 15 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 20, extra.xmult or 1.2, extra.dollars or 3 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local c = context.other_card
            if c.is_face and c:is_face() and (UmaX.card_matches_suit(c, "Hearts") or UmaX.card_matches_suit(c, "Diamonds")) then
                return { chips = extra.chips or 20, xmult = extra.xmult or 1.2, colour = G.C.UMAX.CRIMSON }
            end
        end

        if context.joker_main and type(context.scoring_hand) == "table" and #context.scoring_hand >= 3 then
            if count_distinct_suits(context.scoring_hand) == 1 then
                return { dollars = extra.dollars or 3, colour = G.C.MONEY }
            end
        end
    end,
})

-- 17. Royce and Royce (j_umax_royce) -- R2 / $6
reg_v4_joker({
    key = "royce",
    rarity = 2,
    cost = 6,
    pos = v4_pos(16),
    blueprint_compat = true,
    config = { extra = { xmult_one = 2.25, xmult_both = 3.25, race = { r1 = 3, r2 = 4, r3 = 5, rt = 34 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult_one or 2.25, extra.xmult_both or 3.25 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and type(context.scoring_hand) == "table" and #context.scoring_hand >= 3 then
            local first = context.scoring_hand[1]
            local last = context.scoring_hand[#context.scoring_hand]
            if first and last and not first.debuff and not last.debuff then
                local r1, r2 = UmaX.get_card_rank_id(first), UmaX.get_card_rank_id(last)
                local s1, s2 = UmaX.get_card_primary_suit(first), UmaX.get_card_primary_suit(last)
                local same_r = (r1 ~= nil and r1 == r2)
                local same_s = (s1 ~= nil and s2 ~= nil and (s1 == s2 or UmaX.card_matches_suit(first, s2) or UmaX.card_matches_suit(last, s1)))
                if same_r and same_s then
                    return { xmult = extra.xmult_both or 3.25, colour = G.C.UMAX.GOLD_PEARL }
                elseif same_r or same_s then
                    return { xmult = extra.xmult_one or 2.25, colour = G.C.UMAX.PACE }
                end
            end
            return { chips = 30, mult = 5, colour = G.C.UMAX.PACE }
        end
    end,
})

-- 18. Bubble Gum Fellow (j_umax_bubblegum) -- R2 / $6
reg_v4_joker({
    key = "bubblegum",
    rarity = 2,
    cost = 6,
    pos = v4_pos(17),
    blueprint_compat = true,
    config = { extra = { white_mult_pct = 35, race = { r1 = 7, r2 = 3, r3 = 2, rt = 13 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.white_mult_pct or 35 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 38, mult = 7, colour = G.C.UMAX.BLUE_SPARK }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local c = context.other_card
            if c.seal == "umax_blue_spark" then
                local star = UmaX.get_spark_star and UmaX.get_spark_star(c) or 1
                local gain = (star == 3 and 15) or (star == 2 and 8) or 4
                c.ability = c.ability or {}
                c.ability.perma_bonus = (tonumber(c.ability.perma_bonus) or 0) + gain
                return { chips = 25, message = localize({ type = "variable", key = "a_chips", vars = { gain } }), colour = G.C.UMAX.BLUE_SPARK }
            end
        end

        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
            local c = context.other_card
            if c.seal == "umax_white_spark" then
                local star = UmaX.get_spark_star and UmaX.get_spark_star(c) or 1
                local held_chips = (star == 3 and 50) or (star == 2 and 30) or 15
                local conv = math.max(1, math.floor(held_chips * (extra.white_mult_pct or 35) / 100))
                return { mult = conv, colour = G.C.UMAX.WHITE_SPARK }
            end
        end
    end,
})

-- 19. Kiseki (j_umax_kiseki) -- R2 / $7
reg_v4_joker({
    key = "kiseki",
    rarity = 2,
    cost = 7,
    pos = v4_pos(18),
    blueprint_compat = true,
    config = { extra = { xmult_step = 1.35, stacks = 0, max_stacks = 4, sunshower_chips = 50, race = { r1 = 4, r2 = 6, r3 = 4, rt = 33 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local cur_x = (extra.xmult_step or 1.35) ^ (extra.stacks or 0)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult_step or 1.35, extra.sunshower_chips or 50, string.format("%.2f", cur_x) } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.stacks = 0
        end

        if context.before and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            local has_dm = false
            for _, c in ipairs(context.scoring_hand) do
                if c and UmaX.is_dirt_or_mossy(c) then has_dm = true; break end
            end
            if has_dm then
                local cap = (w == "rain" or w == "typhoon") and (extra.max_stacks or 4) or 2
                if (extra.stacks or 0) < cap then
                    extra.stacks = (extra.stacks or 0) + 1
                end
            end
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if w == "sunshower" then
                return { chips = extra.sunshower_chips or 50, colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if context.joker_main and (extra.stacks or 0) > 0 then
            return { xmult = (extra.xmult_step or 1.35) ^ extra.stacks, colour = G.C.UMAX.WEATHER_RAIN }
        end
    end,
})

-- 20. Marche Lorraine (j_umax_marche) -- R2 / $7
reg_v4_joker({
    key = "marche",
    rarity = 2,
    cost = 7,
    pos = v4_pos(19),
    blueprint_compat = true,
    config = { extra = { xmult = 1.3, dollars = 2, race = { r1 = 9, r2 = 3, r3 = 2, rt = 22 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_dirt then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_dirt
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.3, extra.dollars or 2 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 45, mult = 8, colour = G.C.UMAX.GOLD_PEARL }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local is_boss = (G and G.GAME and G.GAME.blind and G.GAME.blind.boss) and true or false
            local is_last = (UmaX.is_last_hand and UmaX.is_last_hand()) or ((G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left or 0) <= 0)
            if UmaX.has_enhancement(context.other_card, "m_uma_dirt") then
                if is_boss or is_last then
                    return { chips = 25, mult = 4, xmult = extra.xmult or 1.3, dollars = extra.dollars or 2, colour = G.C.UMAX.GOLD_PEARL }
                end
                return { chips = 25, mult = 4, colour = G.C.UMAX.GOLD_PEARL }
            end
        end
    end,
})

-- 21. Logotype (j_umax_logotype) -- R2 / $7
reg_v4_joker({
    key = "logotype",
    rarity = 2,
    cost = 7,
    pos = v4_pos(20),
    blueprint_compat = true,
    config = { extra = { chips = 0, mult = 0, str_count = 0, max_chips = 250, max_mult = 60, race = { r1 = 6, r2 = 3, r3 = 3, rt = 26 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 0, extra.mult or 0, (extra.str_count or 0) % 2 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.before and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            local is_str = context.poker_hands and (
                (context.poker_hands["Straight"] and next(context.poker_hands["Straight"]))
                or (context.poker_hands["Straight Flush"] and next(context.poker_hands["Straight Flush"]))
            )
            if is_str then
                local hi, lo = 0, 99
                for _, c in ipairs(context.scoring_hand) do
                    local id = UmaX.get_card_rank_id(c)
                    if id then
                        if id > hi then hi = id end
                        if id < lo then lo = id end
                    end
                end
                if hi > 0 and lo < 99 then
                    extra.chips = math.min(extra.max_chips or 250, (extra.chips or 0) + hi * 2)
                    extra.mult = math.min(extra.max_mult or 60, (extra.mult or 0) + lo)
                end
                extra.str_count = (extra.str_count or 0) + 1
                if extra.str_count % 2 == 0 and G and G.GAME and G.GAME.hands and G.GAME.hands["Straight"] then
                    if type(level_up_hand) == "function" then
                        pcall(level_up_hand, card, "Straight", true, 1)
                    else
                        local h = G.GAME.hands["Straight"]
                        h.level = (h.level or 1) + 1
                        h.chips = (h.chips or 30) + (h.l_chips or 30)
                        h.mult = (h.mult or 4) + (h.l_mult or 3)
                    end
                    return { message = UmaX.loc_text("顺子升级！", "Straight Up!"), colour = G.C.UMAX.PACE }
                end
            end
        end

        if context.joker_main and ((extra.chips or 0) > 0 or (extra.mult or 0) > 0) then
            local res = { chips = extra.chips or 0, mult = extra.mult or 0 }
            if (extra.str_count or 0) >= 2 then res.xmult = 1.4 end
            return res
        end
    end,
})

-- 22. Rose Kingdom (j_umax_rosekingdom) -- R2 / $7
reg_v4_joker({
    key = "rosekingdom",
    rarity = 2,
    cost = 7,
    pos = v4_pos(21),
    blueprint_compat = true,
    config = { extra = { chips = 45, mult = 10, save_odds = 2, race = { r1 = 6, r2 = 5, r3 = 2, rt = 22 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local num, den = UmaX.safe_prob_vars(card, 1, extra.save_odds or 2, "umax_rosekingdom")
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_glass then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 45, extra.mult or 10, num, den } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and UmaX.count_deck_enhancement("m_glass") == 0 then
            return { chips = 35, mult = 6, colour = G.C.UMAX.CRIMSON }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local c = context.other_card
            if UmaX.card_matches_suit(c, "Hearts") and (c.seal or UmaX.has_enhancement(c, "m_glass")) then
                return { chips = extra.chips or 45, mult = extra.mult or 10, xmult = 1.2, colour = G.C.UMAX.CRIMSON }
            end
        end

        if context.destroy_card and not context.blueprint and not context.retrigger_joker then
            local dc = context.destroy_card
            if dc and (dc.glass_trigger or dc.shattered) and UmaX.has_enhancement(dc, "m_glass")
                and UmaX.card_matches_suit(dc, "Hearts")
            then
                if SMODS and SMODS.pseudorandom_probability
                    and SMODS.pseudorandom_probability(card, "umax_rosekingdom", 1, extra.save_odds or 2, "umax_rosekingdom")
                then
                    dc.glass_trigger = false
                    dc.shattered = false
                    return { remove = false, message = UmaX.loc_text("蔷薇护佑！", "Rose Shield!"), colour = G.C.UMAX.CRIMSON }
                end
            end
        end
    end,
})

-- 23. Rulership (j_umax_rulership) -- R2 / $7
reg_v4_joker({
    key = "rulership",
    rarity = 2,
    cost = 7,
    pos = v4_pos(22),
    blueprint_compat = true,
    config = { extra = { x_star2 = 0.22, x_star3 = 0.45, max_xmult = 4.5, race = { r1 = 8, r2 = 2, r3 = 5, rt = 20 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local cur_x = 1.0
        if G and G.playing_cards then
            for _, c in ipairs(G.playing_cards) do
                if c and c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) then
                    local s = UmaX.get_spark_star(c)
                    if s == 1 then cur_x = cur_x + 0.08
                    elseif s == 2 then cur_x = cur_x + (extra.x_star2 or 0.22)
                    elseif s >= 3 then cur_x = cur_x + (extra.x_star3 or 0.45) end
                end
            end
        end
        cur_x = math.min(extra.max_xmult or 4.5, cur_x)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.x_star2 or 0.22, extra.x_star3 or 0.45, string.format("%.2f", cur_x), extra.max_xmult or 4.5 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and G and G.playing_cards then
            local cur_x = 1.0
            for _, c in ipairs(G.playing_cards) do
                if c and c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) then
                    local s = UmaX.get_spark_star(c)
                    if s == 1 then cur_x = cur_x + 0.08
                    elseif s == 2 then cur_x = cur_x + (extra.x_star2 or 0.22)
                    elseif s >= 3 then cur_x = cur_x + (extra.x_star3 or 0.45) end
                end
            end
            cur_x = math.min(extra.max_xmult or 4.5, cur_x)
            if cur_x > 1.0 then
                return { xmult = cur_x, colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint and not context.retrigger_joker then
            local is_boss = (G and G.GAME and G.GAME.blind and G.GAME.blind.boss) and true or false
            if is_boss and G and G.playing_cards then
                local candidates = {}
                for _, c in ipairs(G.playing_cards) do
                    if c and c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) and UmaX.get_spark_star(c) == 1 then
                        candidates[#candidates + 1] = c
                    end
                end
                if #candidates > 0 then
                    local idx = (#candidates > 1 and type(pseudorandom) == "function") and pseudorandom("umax_rulership_up", 1, #candidates) or 1
                    local target = candidates[idx] or candidates[1]
                    target.ability = target.ability or {}
                    target.ability.umax_spark_star = 2
                    return { message = UmaX.loc_text("因子升星★★！", "Spark 2*!"), colour = G.C.UMAX.GOLD_PEARL }
                end
            end
        end
    end,
})

-- 24. Phalaenopsis (j_umax_phala) -- R2 / $7
reg_v4_joker({
    key = "phala",
    rarity = 2,
    cost = 7,
    pos = v4_pos(23),
    blueprint_compat = true,
    config = { extra = { xmult = 1.3, max_held = 4, race = { r1 = 7, r2 = 2, r3 = 1, rt = 13 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_blossom then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_blossom
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.3, extra.max_held or 4 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 45, mult = 8, colour = G.C.UMAX.PINK }
        end

        if context.after and context.scoring_hand and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
            if UmaX.was_hand_first and UmaX.was_hand_first()
                and (UmaX.count_deck_enhancement("m_uma_turf") + UmaX.count_deck_enhancement("m_uma_blossom")) == 0
            then
                local c1 = context.scoring_hand[1]
                if c1 and UmaX.is_unenhanced(c1) and c1.set_ability then
                    c1:set_ability("m_uma_turf", nil, true)
                end
            end
        end

        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
            local sh = context.scoring_hand or UmaX._active_scoring_hand
            local has_tb = false
            if type(sh) == "table" then
                for _, sc in ipairs(sh) do
                    if sc and not sc.debuff and UmaX.is_turf_or_blossom(sc) then has_tb = true; break end
                end
            end
            if has_tb and UmaX.is_turf_or_blossom(context.other_card)
                and G and G.hand and G.hand.cards
            then
                local rank_idx = 0
                for _, hc in ipairs(G.hand.cards) do
                    if hc and not hc.debuff and UmaX.is_turf_or_blossom(hc) then
                        rank_idx = rank_idx + 1
                        if hc == context.other_card then
                            if rank_idx <= (extra.max_held or 4) then
                                return { xmult = extra.xmult or 1.3, colour = G.C.UMAX.PINK }
                            end
                            break
                        end
                    end
                end
            end
        end
    end,
})

-- 25. Win Marilyn (j_umax_marilyn) -- R2 / $7
reg_v4_joker({
    key = "marilyn",
    rarity = 2,
    cost = 7,
    pos = v4_pos(24),
    blueprint_compat = true,
    config = { extra = { xmult = 1.2, max_held = 4, race = { r1 = 6, r2 = 2, r3 = 1, rt = 23 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local active = (st and (st.round_consumables_used or 0) > 0) and UmaX.loc_text("已激活", "Active") or UmaX.loc_text("未用消耗牌", "Inactive")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.2, extra.max_held or 4, active } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local st = UmaX.ensure_state()
            if not (st and (st.round_consumables_used or 0) > 0) then
                return { chips = 25, mult = 4, colour = G.C.UMAX.PINK }
            end
        end

        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
            local st = UmaX.ensure_state()
            if context.other_card.is_face and context.other_card:is_face()
                and G and G.hand and G.hand.cards
            then
                local seen = 0
                for _, hc in ipairs(G.hand.cards) do
                    if hc and not hc.debuff and hc.is_face and hc:is_face() then
                        seen = seen + 1
                        if hc == context.other_card then
                            if seen <= (extra.max_held or 4) then
                                if st and (st.round_consumables_used or 0) > 0 then
                                    return { chips = 20, mult = 3, xmult = extra.xmult or 1.2, colour = G.C.UMAX.PINK }
                                end
                                return { chips = 20, mult = 3, colour = G.C.UMAX.PINK }
                            end
                            break
                        end
                    end
                end
            end
        end
    end,
})

-- 26. Venus Paques (j_umax_venus) -- R2 / $7
reg_v4_joker({
    key = "venus",
    rarity = 2,
    cost = 7,
    pos = v4_pos(25),
    blueprint_compat = true,
    config = { extra = { boss_xmult = 2.25, race = { r1 = 8, r2 = 2, r3 = 1, rt = 14 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.boss_xmult or 2.25 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and context.blind and context.blind.boss and not context.blueprint and not context.retrigger_joker then
            if UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                local sets = { "umax_track", "umax_training", "Tarot" }
                local idx = (type(pseudorandom) == "function") and pseudorandom("umax_venus_spawn", 1, #sets) or 1
                if UmaX.spawn_consumable(sets[idx], nil, nil, "umax_venus") then
                    return { message = UmaX.loc_text("远征补给！", "Expedition!"), colour = G.C.UMAX.GOLD_PEARL }
                end
            end
        end

        if context.joker_main and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            return { xmult = extra.boss_xmult or 2.25, colour = G.C.UMAX.CRIMSON }
        end
    end,
})

-- 27. Godolphin Barb (j_umax_godolphin) -- R2 / $7
reg_v4_joker({
    key = "godolphin",
    rarity = 2,
    cost = 7,
    pos = v4_pos(26),
    blueprint_compat = true,
    config = { extra = { chips_per = 25, mult_per = 4, round_hits = 0, max_hits = 8, race = { r1 = 10, r2 = 2, r3 = 0, rt = 12 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local hits = extra.round_hits or 0
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_per or 25, extra.mult_per or 4, hits * (extra.chips_per or 25), hits * (extra.mult_per or 4) } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.round_hits = 0
        end

        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff
            and not context.blueprint and not context.retrigger_joker
        then
            local c = context.other_card
            local has_held_eff = UmaX.has_enhancement(c, "m_steel")
                or UmaX.has_enhancement(c, "m_gold")
                or UmaX.has_enhancement(c, "m_uma_mossy")
                or c.seal == "umax_white_spark"
                or c.seal == "Blue"
            if has_held_eff and (extra.round_hits or 0) < (extra.max_hits or 8) then
                extra.round_hits = (extra.round_hits or 0) + 1
            end
        end

        if context.joker_main and (extra.round_hits or 0) > 0 then
            return {
                chips = extra.round_hits * (extra.chips_per or 25),
                mult = extra.round_hits * (extra.mult_per or 4),
                colour = G.C.UMAX.GOLD_PEARL,
            }
        end
    end,
})

-- 28. Byerley Turk (j_umax_byerley) -- R2 / $7
reg_v4_joker({
    key = "byerley",
    rarity = 2,
    cost = 7,
    pos = v4_pos(27),
    blueprint_compat = true,
    config = { extra = { chips_unawk = 15, mult_unawk = 3, xmult_awk = 1.14, max_awk = 5, race = { r1 = 10, r2 = 1, r3 = 1, rt = 12 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local unawk, awk = 0, 0
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                if j and not j.debuff and UmaX.get_awakening_def and UmaX.get_awakening_def(j) then
                    if UmaX.is_awakened(j) then awk = awk + 1 else unawk = unawk + 1 end
                end
            end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_unawk or 20, extra.mult_unawk or 4, extra.xmult_awk or 1.14, unawk, awk } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and G and G.jokers and G.jokers.cards then
            local unawk, awk = 0, 0
            for _, j in ipairs(G.jokers.cards) do
                if j and not j.debuff and UmaX.get_awakening_def and UmaX.get_awakening_def(j) then
                    if UmaX.is_awakened(j) then awk = awk + 1 else unawk = unawk + 1 end
                end
            end
            local res = {}
            if unawk > 0 then
                res.chips = unawk * (extra.chips_unawk or 20)
                res.mult = unawk * (extra.mult_unawk or 4)
            end
            if awk > 0 then
                res.xmult = (extra.xmult_awk or 1.14) ^ math.min(extra.max_awk or 5, awk)
            end
            if next(res) then
                res.colour = G.C.UMAX.AWAKE
                return res
            end
        end
    end,
})

-- ============================================================================
-- C. 7 RARE R3 JOKERS (pos 28..34)
-- ============================================================================

-- 29. Samson Big (j_umax_samson) -- R3 / $8
reg_v4_joker({
    key = "samson",
    rarity = 3,
    cost = 8,
    pos = v4_pos(28),
    blueprint_compat = true,
    config = { extra = { xmult_per = 0.25, max_xmult = 4.5, copy_pct = 25, copy_cap = 45, race = { r1 = 4, r2 = 2, r3 = 3, rt = 44 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local cnt = UmaX.count_deck_enhancement("m_uma_mossy") + UmaX.count_deck_enhancement("m_stone")
        local cur_x = math.min(extra.max_xmult or 4.5, 1 + cnt * (extra.xmult_per or 0.25))
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_mossy then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_mossy
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult_per or 0.25, extra.copy_pct or 25, string.format("%.2f", cur_x), extra.max_xmult or 4.5 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local cnt = UmaX.count_deck_enhancement("m_uma_mossy") + UmaX.count_deck_enhancement("m_stone")
            local cur_x = math.min(extra.max_xmult or 4.5, 1 + cnt * (extra.xmult_per or 0.25))
            if cur_x > 1.0 then
                return { xmult = cur_x, colour = G.C.UMAX.MOSSY }
            end
            return { chips = 25, mult = 4, colour = G.C.UMAX.MOSSY }
        end

        if context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            local mcnt, sum_pb = 0, 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.has_enhancement(c, "m_uma_mossy") then
                    mcnt = mcnt + 1
                    sum_pb = sum_pb + math.max(0, tonumber(c.ability and c.ability.perma_bonus) or 0)
                end
            end
            local leftmost = context.scoring_hand[1]
            if mcnt >= 2 and sum_pb > 0 and leftmost and not leftmost.debuff then
                local gain = math.min(extra.copy_cap or 45, math.max(1, math.floor(sum_pb * (extra.copy_pct or 25) / 100)))
                leftmost.ability = leftmost.ability or {}
                leftmost.ability.perma_bonus = (tonumber(leftmost.ability.perma_bonus) or 0) + gain
                return { message = localize({ type = "variable", key = "a_chips", vars = { gain } }), colour = G.C.UMAX.MOSSY }
            end
        end
    end,
})

-- 30. Gran Alegria (j_umax_gran) -- R3 / $9
reg_v4_joker({
    key = "gran",
    rarity = 3,
    cost = 9,
    pos = v4_pos(29),
    blueprint_compat = true,
    config = { extra = { max_retrig = 3, xmult = 1.85, race = { r1 = 9, r2 = 2, r3 = 1, rt = 15 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.max_retrig or 3, extra.xmult or 1.85 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil

        local function is_triggered(sh)
            return w == "sunshower" or count_scoring_terrains(sh) >= 2
        end

        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and type(context.scoring_hand) == "table" and is_triggered(context.scoring_hand)
        then
            for i = 1, math.min(extra.max_retrig or 3, #context.scoring_hand) do
                if context.scoring_hand[i] == context.other_card then
                    return {
                        message = localize("k_again_ex"),
                        repetitions = 1,
                        card = card,
                    }
                end
            end
        end

        if context.joker_main and type(context.scoring_hand) == "table" then
            if is_triggered(context.scoring_hand) then
                return { xmult = extra.xmult or 1.85, colour = G.C.UMAX.GOLD_PEARL }
            elseif count_scoring_terrains(context.scoring_hand) >= 1 then
                return { xmult = 1.35, colour = G.C.UMAX.TRACK }
            end
            return { chips = 32, mult = 5, colour = G.C.UMAX.TRACK }
        end
    end,
})

-- 31. Epiphaneia (j_umax_epiphaneia) -- R3 / $8
reg_v4_joker({
    key = "epiphaneia",
    rarity = 3,
    cost = 8,
    pos = v4_pos(30),
    blueprint_compat = true,
    config = { extra = { repetitions = 1, min_star = 1, race = { r1 = 6, r2 = 4, r3 = 0, rt = 14 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.min_star or 1, extra.repetitions or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.repetition and (context.cardarea == G.play or (context.cardarea == G.hand and not context.end_of_round))
            and context.other_card and not context.other_card.debuff
        then
            local c = context.other_card
            if c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal)
                and (UmaX.get_spark_star(c) >= (extra.min_star or 1))
            then
                return {
                    message = localize("k_again_ex"),
                    repetitions = extra.repetitions or 1,
                    card = card,
                }
            end
        end
    end,
})

-- 32. Victoire Pisa (j_umax_victoire) -- R3 / $8
reg_v4_joker({
    key = "victoire",
    rarity = 3,
    cost = 8,
    pos = v4_pos(31),
    blueprint_compat = true,
    config = { extra = { x3 = 2.25, x4 = 3.75, perma_chips = 18, race = { r1 = 8, r2 = 0, r3 = 3, rt = 15 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.x3 or 2.25, extra.x4 or 3.75, extra.perma_chips or 18 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and type(context.scoring_hand) == "table" then
            local suits = count_distinct_suits(context.scoring_hand)
            if suits >= 4 then
                return { xmult = extra.x4 or 3.75, colour = G.C.UMAX.GOLD_PEARL }
            elseif suits == 3 then
                return { xmult = extra.x3 or 2.25, colour = G.C.UMAX.PACE }
            end
            return { chips = 30, mult = 5, colour = G.C.UMAX.PACE }
        end

        if context.after and type(context.scoring_hand) == "table" and #context.scoring_hand >= 4
            and not context.blueprint and not context.retrigger_joker
        then
            if count_distinct_suits(context.scoring_hand) >= 4 then
                local g = extra.perma_chips or 18
                local first = context.scoring_hand[1]
                local last = context.scoring_hand[#context.scoring_hand]
                if first and not first.debuff then
                    first.ability = first.ability or {}
                    first.ability.perma_bonus = (tonumber(first.ability.perma_bonus) or 0) + g
                end
                if last and last ~= first and not last.debuff then
                    last.ability = last.ability or {}
                    last.ability.perma_bonus = (tonumber(last.ability.perma_bonus) or 0) + g
                end
                return { message = UmaX.loc_text("四色加冕！", "4-Suit Crown!"), colour = G.C.UMAX.GOLD_PEARL }
            end
        end
    end,
})

-- 33. Efforia (j_umax_efforia) -- R3 / $8
reg_v4_joker({
    key = "efforia",
    rarity = 3,
    cost = 8,
    pos = v4_pos(32),
    blueprint_compat = true,
    config = { extra = { x1 = 1.6, x2 = 2.5, x3 = 3.5, seen_count = 0, last_h1 = "", last_h2 = "", last_h3 = "", race = { r1 = 6, r2 = 1, r3 = 0, rt = 11 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.x1 or 1.5, extra.x2 or 2.25, extra.x3 or 3.25, extra.seen_count or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.seen_count = 0
            extra.last_h1 = ""
            extra.last_h2 = ""
            extra.last_h3 = ""
        end

        if context.before and context.scoring_name and not context.blueprint and not context.retrigger_joker then
            local hn = tostring(context.scoring_name)
            if hn ~= extra.last_h1 and hn ~= extra.last_h2 and hn ~= extra.last_h3 then
                extra.seen_count = (extra.seen_count or 0) + 1
                if extra.seen_count == 1 then extra.last_h1 = hn
                elseif extra.seen_count == 2 then extra.last_h2 = hn
                elseif extra.seen_count == 3 then extra.last_h3 = hn end
            end
        end

        if context.joker_main then
            local c = extra.seen_count or 0
            if c >= 3 then return { xmult = extra.x3 or 3.25, colour = G.C.UMAX.GOLD_PEARL }
            elseif c == 2 then return { xmult = extra.x2 or 2.25, colour = G.C.UMAX.PACE }
            elseif c == 1 then return { xmult = extra.x1 or 1.5, colour = G.C.MULT } end
        end
    end,
})

-- 34. Titleholder (j_umax_titleholder) -- R3 / $9
reg_v4_joker({
    key = "titleholder",
    rarity = 3,
    cost = 9,
    pos = v4_pos(33),
    blueprint_compat = true,
    config = { extra = { base_x = 2.5, bonus_x = 0, x_gain = 0.3, max_x = 4.5, used_discard = false, race = { r1 = 7, r2 = 3, r3 = 1, rt = 19 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local cur_x = math.min(extra.max_x or 4.5, (extra.base_x or 2.5) + (extra.bonus_x or 0))
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { string.format("%.2f", cur_x), extra.x_gain or 0.3, extra.max_x or 4.5 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.used_discard = false
        end

        if context.pre_discard and not context.blueprint and not context.retrigger_joker then
            extra.used_discard = true
        end

        if context.joker_main then
            local fh = context.full_hand or context.scoring_hand
            if UmaX.is_first_hand and UmaX.is_first_hand() and type(fh) == "table" and #fh >= 5 then
                local cur_x = math.min(extra.max_x or 4.5, (extra.base_x or 2.5) + (extra.bonus_x or 0))
                return { xmult = cur_x, colour = G.C.UMAX.CRIMSON }
            end
            return { xmult = 1.4, colour = G.C.UMAX.CRIMSON }
        end

        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint and not context.retrigger_joker then
            local played = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_played) or 99
            if played == 1 and not extra.used_discard then
                local cap_bonus = math.max(0, (extra.max_x or 4.5) - (extra.base_x or 2.5))
                if (extra.bonus_x or 0) < cap_bonus then
                    extra.bonus_x = math.min(cap_bonus, (extra.bonus_x or 0) + (extra.x_gain or 0.3))
                    return { message = UmaX.loc_text("一逃到底！+X0.3", "Wire-to-Wire!"), colour = G.C.UMAX.GOLD_PEARL }
                end
            end
        end
    end,
})

-- 35. Haiseiko (j_umax_haiseiko) -- R3 / $8
reg_v4_joker({
    key = "haiseiko",
    rarity = 3,
    cost = 8,
    pos = v4_pos(34),
    blueprint_compat = true,
    config = { extra = { x_step = 1.25, max_x = 2.5, boss_dollars = 6, race = { r1 = 13, r2 = 5, r3 = 2, rt = 22 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local actions = ((st and st.round_consumables_used) or 0) + ((st and st.ante_rerolls) or 0)
        local steps = math.floor(actions / 3)
        local cur_x = math.min(extra.max_x or 2.5, (extra.x_step or 1.25) ^ steps)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.x_step or 1.25, extra.max_x or 2.5, extra.boss_dollars or 6, string.format("%.2f", cur_x) } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local st = UmaX.ensure_state()
            local actions = ((st and st.round_consumables_used) or 0) + ((st and st.ante_rerolls) or 0)
            local steps = math.floor(actions / (extra.step_req or 3))
            if steps > 0 then
                local cur_x = math.min(extra.max_x or 2.5, (extra.x_step or 1.25) ^ steps)
                return { xmult = cur_x, colour = G.C.UMAX.GOLD_PEARL }
            end
            return { chips = 30, mult = 5, colour = G.C.UMAX.GOLD_PEARL }
        end

        if context.end_of_round and not context.individual and not context.repetition and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                return { dollars = extra.boss_dollars or 6, colour = G.C.MONEY }
            end
        end
    end,
})

-- ============================================================================
-- D. 2 LEGENDARY R4 JOKERS (pos 35..36)
-- ============================================================================

-- 36. Maurice (j_umax_maurice) -- R4 / $20
reg_v4_joker({
    key = "maurice",
    rarity = 4,
    cost = 20,
    pos = v4_pos(35),
    blueprint_compat = true,
    config = { extra = { edge_x = 1.15, unique5_x = 1.35, race = { r1 = 11, r2 = 2, r3 = 1, rt = 18 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.edge_x or 1.15, extra.unique5_x or 1.35 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and type(context.scoring_hand) == "table" and #context.scoring_hand >= 1
        then
            local first = context.scoring_hand[1]
            local last = context.scoring_hand[#context.scoring_hand]
            if context.other_card == first or context.other_card == last then
                return {
                    message = localize("k_again_ex"),
                    repetitions = 1,
                    card = card,
                }
            end
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and type(context.scoring_hand) == "table" and #context.scoring_hand >= 1
        then
            local first = context.scoring_hand[1]
            local last = context.scoring_hand[#context.scoring_hand]
            if context.other_card == first or context.other_card == last then
                return { xmult = extra.edge_x or 1.15, colour = G.C.UMAX.CRIMSON }
            end
        end

        if context.joker_main and type(context.scoring_hand) == "table" and #context.scoring_hand >= 5 then
            local seen = {}
            local distinct = 0
            for _, c in ipairs(context.scoring_hand) do
                local id = UmaX.get_card_rank_id(c)
                if id and not seen[id] then
                    seen[id] = true
                    distinct = distinct + 1
                end
            end
            if distinct >= 5 then
                return { xmult = extra.unique5_x or 1.65, colour = G.C.UMAX.GOLD_PEARL }
            end
        end
    end,
})

-- 37. Darley Arabian (j_umax_darley) -- R4 / $20
reg_v4_joker({
    key = "darley",
    rarity = 4,
    cost = 20,
    pos = v4_pos(36),
    blueprint_compat = true,
    config = { extra = { x_per_color = 1.11, spark_card_x = 1.07, sealed_this_round = false, race = { r1 = 12, r2 = 0, r3 = 0, rt = 12 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local cols = count_deck_spark_colors()
        local main_x = (extra.x_per_color or 1.11) ^ cols
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.x_per_color or 1.11, extra.spark_card_x or 1.07, cols, string.format("%.2f", main_x) } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.sealed_this_round = false
        end

        if context.before and type(context.scoring_hand) == "table" and not extra.sealed_this_round
            and not context.blueprint and not context.retrigger_joker
        then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and not c.seal and UmaX.set_spark_seal and UmaX.random_spark_seal then
                    UmaX.set_spark_seal(c, UmaX.random_spark_seal("umax_darley_seal"), 1)
                    extra.sealed_this_round = true
                    break
                end
            end
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local c = context.other_card
            if c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) then
                return { xmult = extra.spark_card_x or 1.07, colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if context.joker_main then
            local cols = count_deck_spark_colors()
            if cols > 0 then
                return { xmult = (extra.x_per_color or 1.11) ^ cols, colour = G.C.UMAX.GOLD_PEARL }
            end
        end
    end,
})
