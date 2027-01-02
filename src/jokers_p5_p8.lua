-- UmaSeasonExpanded V2: 33 New Umamusume Jokers (Archetypes 5 to 8)
-- P5: Team / Stats / Slots / Economy (8: 4C/2U/1R/1L)
-- P6: Rules / Probability / Boss / Overkill (8: 4C/1U/2R/1L)
-- P7: Straight & Rank Order (9: 5C/3U/1R)
-- P8: Held-in-Hand & Consumable Loop (8: 4C/2U/2R)

local seen_lovesonly_before_ctx = setmetatable({}, { __mode = "k" })
local pandora_last_scoring_card = setmetatable({}, { __mode = "k" })

local function p_pos(idx)
    return { x = idx % 10, y = math.floor(idx / 10) }
end

local function reg_v2_joker(def)
    def.atlas = def.atlas or "umax_jokers_v2"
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

-- ============================================================================
-- ARCHETYPE 5: Team / Historical Top-3 / Slots & Economy (8 Jokers: 4C/2U/1R/1L)
-- ============================================================================

-- 34. Tosen Jordan (j_umax_jordan) -- R1 / $4
reg_v2_joker({
    key = "jordan",
    rarity = 1,
    cost = 4,
    pos = p_pos(33),
    blueprint_compat = true,
    config = { extra = { chips = 0, chips_gain = 2, mult_per_reroll = 3, race = { r1 = 9, r2 = 4, r3 = 3, rt = 30 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local rr = (st and st.ante_rerolls) or 0
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 2, extra.mult_per_reroll or 3, extra.chips or 0, rr * (extra.mult_per_reroll or 3) } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.reroll_shop and not context.blueprint and not context.retrigger_joker then
            extra.chips = (extra.chips or 0) + (extra.chips_gain or 2)
            return { message = localize({ type = "variable", key = "a_chips", vars = { extra.chips_gain or 2 } }), colour = G.C.CHIPS }
        end

        if context.joker_main then
            local st = UmaX.ensure_state()
            local rr = (st and st.ante_rerolls) or 0
            local res = {}
            if (extra.chips or 0) > 0 then res.chips = extra.chips end
            if rr > 0 then res.mult = rr * (extra.mult_per_reroll or 3) end
            if next(res) then return res end
        end
    end,
})

-- 35. Tsurumaru Tsuyoshi (j_umax_tsuyoshi) -- R1 / $4
reg_v2_joker({
    key = "tsuyoshi",
    rarity = 1,
    cost = 4,
    pos = p_pos(34),
    blueprint_compat = true,
    config = { extra = { chips_per = 25, mult_per = 5, race = { r1 = 5, r2 = 0, r3 = 0, rt = 11 } } },
    add_to_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.uma_placing_req = (G.GAME.uma_placing_req or 0) + 1
            G.GAME.show_placings = G.GAME.uma_placing_req > 0
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.uma_placing_req = math.max(0, (G.GAME.uma_placing_req or 0) - 1)
            G.GAME.show_placings = G.GAME.uma_placing_req > 0
        end
    end,
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local cnt = 0
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                local raw = UmaX.get_top3_ratio(UmaX.get_card_race(j))
                if raw ~= nil and raw < 0.6 then cnt = cnt + 1 end
            end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_per or 25, extra.mult_per or 5, cnt } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main and G and G.jokers and G.jokers.cards then
            local cnt = 0
            for _, j in ipairs(G.jokers.cards) do
                local raw = UmaX.get_top3_ratio(UmaX.get_card_race(j))
                if raw ~= nil and raw < 0.6 then cnt = cnt + 1 end
            end
            if cnt > 0 then
                return { chips = cnt * (extra.chips_per or 25), mult = cnt * (extra.mult_per or 5) }
            end
        end
    end,
})

-- 36. Yukino Bijin (j_umax_yukino) -- R1 / $4
reg_v2_joker({
    key = "yukino",
    rarity = 1,
    cost = 4,
    pos = p_pos(35),
    blueprint_compat = true,
    config = { extra = { chips_per = 12, mult_per = 2, dollars = 4, race = { r1 = 5, r2 = 4, r3 = 0, rt = 10 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local commons = 0
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                local r = j and j.config and j.config.center and j.config.center.rarity
                if r == 1 then commons = commons + 1 end
            end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_per or 12, extra.mult_per or 2, extra.dollars or 4, commons } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and G and G.jokers and G.jokers.cards then
            local commons = 0
            for _, j in ipairs(G.jokers.cards) do
                local r = j and j.config and j.config.center and j.config.center.rarity
                if r == 1 then commons = commons + 1 end
            end
            if commons > 0 then
                return { chips = commons * (extra.chips_per or 12), mult = commons * (extra.mult_per or 2) }
            end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.jokers and G.jokers.cards and #G.jokers.cards > 0 then
                local all_common = true
                for _, j in ipairs(G.jokers.cards) do
                    local r = j and j.config and j.config.center and j.config.center.rarity
                    if r ~= 1 then all_common = false; break end
                end
                if all_common then
                    UmaX.give_dollars(extra.dollars or 4)
                    return { message = "$" .. tostring(extra.dollars or 4), colour = G.C.MONEY }
                end
            end
        end
    end,
})

-- 37. Yaeno Muteki (j_umax_yaeno) -- R1 / $4
reg_v2_joker({
    key = "yaeno",
    rarity = 1,
    cost = 4,
    pos = p_pos(36),
    blueprint_compat = true,
    config = { extra = { left_chips = 60, right_mult = 14, mid_chips = 40, mid_mult = 8, race = { r1 = 8, r2 = 5, r3 = 1, rt = 23 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.left_chips or 60, extra.right_mult or 14, extra.mid_chips or 40, extra.mid_mult or 8 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main and G and G.jokers and G.jokers.cards then
            local host = context.blueprint_card or card
            local idx = UmaX.get_joker_index(host)
            local total = #G.jokers.cards
            if idx == 1 then
                return { chips = extra.left_chips or 60 }
            elseif idx == total then
                return { mult = extra.right_mult or 14 }
            elseif idx then
                return { chips = extra.mid_chips or 40, mult = extra.mid_mult or 8 }
            end
        end
    end,
})

-- 38. Stay Gold (j_umax_staygold) -- R2 / $7
reg_v2_joker({
    key = "staygold",
    rarity = 2,
    cost = 7,
    pos = p_pos(37),
    blueprint_compat = true,
    config = { extra = { dollars = 8, xmult = 1, xmult_gain = 0.35, race = { r1 = 7, r2 = 12, r3 = 8, rt = 50 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.dollars or 8, extra.xmult_gain or 0.35, extra.xmult or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.after and context.scoring_hand and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
            local last_c = context.scoring_hand[#context.scoring_hand]
            if last_c and last_c.base then
                extra._last_suit = string.sub(tostring(last_c.base.suit or "Hearts"), 1, 1)
                extra._last_rank = last_c.base.value == "10" and "T" or string.sub(tostring(last_c.base.value or "Ace"), 1, 1)
            end
        end

        if context.joker_main and (extra.xmult or 1) > 1 then
            return { xmult = extra.xmult, colour = G.C.UMAX.GOLD_PEARL }
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local bchips = (G and G.GAME and G.GAME.blind and G.GAME.blind.chips) or 0
            local st = UmaX.ensure_state()
            local total_score = math.max((G and G.GAME and G.GAME.chips) or 0, (st and st.round_expected_chips) or 0)
            if bchips > 0 and total_score >= bchips and total_score <= bchips * 1.2 then
                extra.xmult = (extra.xmult or 1) + (extra.xmult_gain or 0.35)
                UmaX.give_dollars(extra.dollars or 8)
                extra.umax_staygold_hits = (extra.umax_staygold_hits or 0) + 1
                if extra.umax_awakened and extra._last_suit and extra._last_rank then
                    UmaX.create_playing_card_in_deck(extra._last_suit, extra._last_rank, "m_gold", G and G.deck)
                end
                return { message = localize({ type = "variable", key = "a_xmult", vars = { extra.xmult } }), colour = G.C.UMAX.GOLD_PEARL }
            end
        end
    end,
})

-- 39. Satono Crown (j_umax_crown) -- R2 / $7
reg_v2_joker({
    key = "crown",
    rarity = 2,
    cost = 7,
    pos = p_pos(38),
    blueprint_compat = true,
    config = { extra = { mult = 0, race = { r1 = 7, r2 = 3, r3 = 3, rt = 20 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local sell_sum = 0
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                sell_sum = sell_sum + (j.sell_cost or math.max(1, math.floor((j.cost or 2) / 2)))
            end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { sell_sum * 2, extra.mult or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.selling_card and context.card and context.card ~= card and not context.blueprint and not context.retrigger_joker then
            if UmaX.is_uma_joker(context.card) then
                local sc = context.card.sell_cost or math.max(1, math.floor((context.card.cost or 2) / 2))
                local gain = math.floor(sc / 2)
                if gain > 0 then
                    extra.mult = (extra.mult or 0) + gain
                    return { message = localize({ type = "variable", key = "a_mult", vars = { gain } }), colour = G.C.MULT }
                end
            end
        end

        if context.joker_main then
            local sell_sum = 0
            if G and G.jokers and G.jokers.cards then
                for _, j in ipairs(G.jokers.cards) do
                    sell_sum = sell_sum + (j.sell_cost or math.max(1, math.floor((j.cost or 2) / 2)))
                end
            end
            local res = {}
            if sell_sum > 0 then res.chips = sell_sum * 2 end
            if (extra.mult or 0) > 0 then res.mult = extra.mult end
            if next(res) then return res end
        end
    end,
})

-- 40. Symboli Kris S (j_umax_kriss) -- R3 / $8
reg_v2_joker({
    key = "kriss",
    rarity = 3,
    cost = 8,
    pos = p_pos(39),
    blueprint_compat = true,
    config = { extra = { xmult_per = 1.08, race = { r1 = 8, r2 = 4, r3 = 4, rt = 16 } } },
    add_to_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.uma_placing_req = (G.GAME.uma_placing_req or 0) + 1
            G.GAME.show_placings = G.GAME.uma_placing_req > 0
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.uma_placing_req = math.max(0, (G.GAME.uma_placing_req or 0) - 1)
            G.GAME.show_placings = G.GAME.uma_placing_req > 0
        end
    end,
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local cnt = 0
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                local ratio = UmaX.get_effective_top3_ratio(j)
                if ratio ~= nil and ratio >= 0.75 then cnt = cnt + 1 end
            end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult_per or 1.08, cnt } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and G and G.jokers and G.jokers.cards then
            local cnt = 0
            for _, j in ipairs(G.jokers.cards) do
                local ratio = UmaX.get_effective_top3_ratio(j)
                if ratio ~= nil and ratio >= 0.75 then cnt = cnt + 1 end
            end
            if cnt > 0 then
                return { xmult = (extra.xmult_per or 1.08) ^ cnt, colour = G.C.UMAX.END }
            end
        end

        -- If any teammate is debuffed/intimidated, Kris S triggers 1 extra time on joker_main
        if context.retrigger_joker_check and not context.retrigger_joker and context.other_card == card then
            local oc = context.other_context
            if oc and oc.joker_main and G and G.jokers and G.jokers.cards then
                for _, j in ipairs(G.jokers.cards) do
                    if j and j ~= card and j.debuff then
                        return { message = localize("k_again_ex"), repetitions = 1, card = card }
                    end
                end
            end
        end
    end,
})

-- 41. Duramente (j_umax_duramente) -- LEGENDARY R4 / $20
-- Leftmost Uma r1*2 -> +Mult; Rightmost Uma rt*5 -> +Chips; Boss defeated -> +X0.5 & first 2 Bosses +1 Joker slot
reg_v2_joker({
    key = "duramente",
    rarity = 4,
    cost = 20,
    pos = p_pos(40),
    blueprint_compat = true,
    config = { extra = { xmult = 1, xmult_gain = 0.15, slots_given = 0, max_slots = 1, race = { r1 = 5, r2 = 4, r3 = 0, rt = 9 } } },
    add_to_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.uma_placing_req = (G.GAME.uma_placing_req or 0) + 1
            G.GAME.show_placings = G.GAME.uma_placing_req > 0
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.uma_placing_req = math.max(0, (G.GAME.uma_placing_req or 0) - 1)
            G.GAME.show_placings = G.GAME.uma_placing_req > 0
        end
    end,
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local l_mult, r_chips = 0, 0
        if G and G.jokers and G.jokers.cards then
            local left_u, right_u = nil, nil
            for _, j in ipairs(G.jokers.cards) do
                if UmaX.is_uma_joker(j) then
                    if not left_u then left_u = j end
                    right_u = j
                end
            end
            local lr = UmaX.get_card_race(left_u)
            local rr = UmaX.get_card_race(right_u)
            if lr then l_mult = math.min(12, lr.r1 or 0) end
            if rr then r_chips = math.min(40, (rr.rt or 0) * 2) end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { l_mult, r_chips, extra.xmult_gain or 0.15, extra.xmult or 1, extra.slots_given or 0, extra.max_slots or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and G and G.jokers and G.jokers.cards then
            local left_u, right_u = nil, nil
            for _, j in ipairs(G.jokers.cards) do
                if UmaX.is_uma_joker(j) then
                    if not left_u then left_u = j end
                    right_u = j
                end
            end
            local lr = UmaX.get_card_race(left_u)
            local rr = UmaX.get_card_race(right_u)
            local res = {}
            if lr and (lr.r1 or 0) > 0 then res.mult = math.min(12, lr.r1) end
            if rr and (rr.rt or 0) > 0 then res.chips = math.min(40, rr.rt * 2) end
            if (extra.xmult or 1) > 1 then res.xmult = extra.xmult end
            if next(res) then return res end
        end

        if UmaX.is_end_of_round_main(context) and G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            and not context.blueprint and not context.retrigger_joker
        then
            extra.xmult = (extra.xmult or 1) + (extra.xmult_gain or 0.15)
            if (extra.slots_given or 0) < (extra.max_slots or 1) and G.jokers then
                extra.slots_given = (extra.slots_given or 0) + 1
                UmaX.change_area_limit(G.jokers, 1)
            end
            return { message = localize({ type = "variable", key = "a_xmult", vars = { extra.xmult } }), colour = G.C.UMAX.GOLD_PEARL }
        end
    end,
})

-- ============================================================================
-- ARCHETYPE 6: Rules / Probability / Boss & Overkill (8 Jokers: 4C/1U/2R/1L)
-- ============================================================================

-- 42. Shinko Windy (j_umax_windy) -- R1 / $4
reg_v2_joker({
    key = "windy",
    rarity = 1,
    cost = 4,
    pos = p_pos(41),
    blueprint_compat = true,
    config = { extra = { odds = 2, mult = 14, dollars = 2, race = { r1 = 5, r2 = 2, r3 = 2, rt = 14 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local num, den = UmaX.safe_prob_vars(card, 1, extra.odds or 2, "umax_windy")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { num, den, extra.umax_awakened and 18 or (extra.mult or 14), extra.dollars or 2 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            if extra.umax_awakened then
                UmaX.give_dollars(extra.dollars or 2)
                if context.scoring_hand and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
                    if SMODS.pseudorandom_probability(card, "umax_windy_lucky", 1, 4) then
                        local rc = context.scoring_hand[#context.scoring_hand]
                        if rc and rc.set_ability then
                            rc:set_ability("m_lucky", nil, true)
                            if type(rc.juice_up) == "function" then pcall(rc.juice_up, rc, 0.3, 0.3) end
                        end
                    end
                end
                return { mult = 18, colour = G.C.UMAX.AWAKE }
            end
            if SMODS.pseudorandom_probability(card, "umax_windy", 1, extra.odds or 2) then
                if not context.blueprint and not context.retrigger_joker then
                    extra._last_branch = "mult"
                end
                return { mult = extra.mult or 14 }
            else
                if not context.blueprint and not context.retrigger_joker then
                    extra._last_branch = "money"
                end
                UmaX.give_dollars(extra.dollars or 2)
                return { message = "$" .. tostring(extra.dollars or 2), colour = G.C.MONEY }
            end
        end
    end,
})

-- 43. Marvelous Sunday (j_umax_marvelous) -- R1 / $5
UmaX.register_prob_listener("marvelous_sunday_scale", function(hit, trigger_obj, seed, identifier)
    if not hit then return end
    local marvs = UmaX.find_owned_jokers("j_umax_marvelous", false)
    for _, m in ipairs(marvs) do
        local ex = m.ability and type(m.ability.extra) == "table" and m.ability.extra
        if ex then
            ex.chips = (ex.chips or 0) + (ex.chips_gain or 4)
            ex.mult = (ex.mult or 0) + (ex.mult_gain or 1)
            if type(m.juice_up) == "function" then pcall(m.juice_up, m, 0.25, 0.25) end
            if SMODS and SMODS.calculate_effect then
                pcall(SMODS.calculate_effect, { message = localize("k_upgrade_ex"), colour = G.C.UMAX.GOLD_PEARL }, m)
            end
        end
    end
end)

reg_v2_joker({
    key = "marvelous",
    rarity = 1,
    cost = 5,
    pos = p_pos(42),
    blueprint_compat = true,
    config = { extra = { chips = 0, mult = 0, chips_gain = 4, mult_gain = 1, dollars = 4, race = { r1 = 10, r2 = 4, r3 = 1, rt = 15 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 4, extra.mult_gain or 1, extra.dollars or 4, extra.chips or 0, extra.mult or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local res = {}
            if (extra.chips or 0) > 0 then res.chips = extra.chips end
            if (extra.mult or 0) > 0 then res.mult = extra.mult end
            if next(res) then return res end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and (st.round_prob_successes or 0) == 0 then
                UmaX.give_dollars(extra.dollars or 4)
                return { message = "$" .. tostring(extra.dollars or 4), colour = G.C.MONEY }
            end
        end
    end,
})

-- 44. Eishin Flash (j_umax_flash) -- R1 / $5
reg_v2_joker({
    key = "flash",
    rarity = 1,
    cost = 5,
    pos = p_pos(43),
    blueprint_compat = true,
    config = { extra = { dollars_per = 1, max_tiers = 3, xmult = 1, race = { r1 = 6, r2 = 3, r3 = 7, rt = 27 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.dollars_per or 2, extra.max_tiers or 4, extra.xmult or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and not st.blind_skipped_last then
                if G and G.hand and G.hand.change_size then
                    G.hand:change_size(1)
                    st.applied_round_hand_size_bonus = (st.applied_round_hand_size_bonus or 0) + 1
                end
            end
            -- st.blind_skipped_last is cleared in UmaX.reset_round_state() after all jokers evaluate setting_blind
        end

        if context.joker_main and extra.umax_awakened and (extra.xmult or 1) > 1 then
            return { xmult = extra.xmult, colour = G.C.UMAX.AWAKE }
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local bchips = (G and G.GAME and G.GAME.blind and G.GAME.blind.chips) or 0
            local st = UmaX.ensure_state()
            local total_score = math.max((G and G.GAME and G.GAME.chips) or 0, (st and st.round_expected_chips) or 0)
            if bchips > 0 and total_score >= bchips * 1.25 then
                local over_ratio = (total_score / bchips) - 1.0
                local raw_tiers = math.floor(over_ratio / 0.25)
                local max_t = extra.umax_awakened and 16 or (extra.max_tiers or 4)
                local tiers = math.min(max_t, raw_tiers)
                local pay = tiers * (extra.dollars_per or 2)
                if pay > 0 then UmaX.give_dollars(pay) end
                if extra.umax_awakened then
                    local x_steps = math.min(2, math.floor(over_ratio / 0.5))
                    if x_steps > 0 then
                        extra.xmult = math.min(2.4, math.floor(((extra.xmult or 1) + x_steps * 0.1) * 100 + 0.5) / 100)
                    end
                end
                if pay > 0 then return { message = "$" .. tostring(pay), colour = G.C.MONEY } end
            end
        end
    end,
})

-- 45. Air Messiah (j_umax_messiah) -- R1 / $5
reg_v2_joker({
    key = "messiah",
    rarity = 1,
    cost = 5,
    pos = p_pos(44),
    blueprint_compat = true,
    config = { extra = { boss_chips = 60, boss_mult = 12, debuff_mult = 10, race = { r1 = 4, r2 = 5, r3 = 0, rt = 10 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.boss_chips or 60, extra.boss_mult or 12, extra.debuff_mult or 10 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main then
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            local c = is_boss and (extra.boss_chips or 60) or math.floor((extra.boss_chips or 60) / 2)
            local m = is_boss and (extra.boss_mult or 12) or math.floor((extra.boss_mult or 12) / 2)
            local debuffed = 0
            local areas = { G and G.jokers and G.jokers.cards, G and G.hand and G.hand.cards, context.scoring_hand }
            local seen = {}
            for _, list in ipairs(areas) do
                if type(list) == "table" then
                    for _, obj in ipairs(list) do
                        if obj and obj.debuff and not seen[obj] then
                            seen[obj] = true
                            debuffed = debuffed + 1
                        end
                    end
                end
            end
            m = m + debuffed * (extra.debuff_mult or 10)
            return { chips = c, mult = m }
        end
    end,
})

-- 46. K.S. Miracle (j_umax_ksmiracle) -- R2 / $6
reg_v2_joker({
    key = "ksmiracle",
    rarity = 2,
    cost = 6,
    pos = p_pos(45),
    blueprint_compat = false,
    eternal_compat = false,
    config = { extra = { grant_xmult = 1.5, race = { r1 = 5, r2 = 2, r3 = 2, rt = 10 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.grant_xmult or 1.5 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.end_of_round and context.game_over
            and (context.main_eval or (not context.individual and not context.repetition))
            and not card.getting_sliced and not extra._ks_triggered
            and not context.blueprint and not context.retrigger_joker
        then
            extra._ks_triggered = true
            -- 1. Cure all Joker debuffs thoroughly (clear named debuff_sources as well)
            if G and G.jokers and G.jokers.cards then
                for _, j in ipairs(G.jokers.cards) do
                    if j and j.debuff then
                        if j.ability then
                            j.ability.debuff_sources = {}
                            j.ability.umax_overtrain_injured = nil
                            j.ability.umax_recreation_cured_round = true
                        end
                        j._debuff_sources = nil
                        if SMODS and SMODS.debuff_card then pcall(SMODS.debuff_card, j, false) end
                        if SMODS and SMODS.recalc_debuff then pcall(SMODS.recalc_debuff, j) end
                        j.debuff = false
                    end
                end
            end
            -- 2. Bless right-adjacent Uma Joker permanently with +X1.5 and +1 retrigger
            local right_uma = UmaX.get_right_adjacent_uma(card)
            if right_uma and right_uma.ability then
                right_uma.ability.extra = type(right_uma.ability.extra) == "table" and right_uma.ability.extra or {}
                right_uma.ability.extra.umax_ks_xmult = (right_uma.ability.extra.umax_ks_xmult or 0) + (extra.grant_xmult or 1.5)
                UmaX.add_joker_retrigger(right_uma, 1)
            end
            -- 3. Safely self-destruct
            card.getting_sliced = true
            local function destroy_self()
                if card.removed then return end
                if SMODS and SMODS.destroy_cards then
                    SMODS.destroy_cards(card)
                else
                    if card.remove_from_deck then card:remove_from_deck() end
                    if G and G.jokers and G.jokers.remove_card then G.jokers:remove_card(card) end
                    if card.remove then card:remove() end
                end
            end
            if G and G.E_MANAGER and Event then
                G.E_MANAGER:add_event(Event({ func = function() destroy_self(); return true end }))
            else
                destroy_self()
            end
            return {
                saved = true,
                message = UmaX.safe_localize("umax_miracle_save", "奇迹托付！", "Miracle Saved!"),
                colour = G.C.UMAX.GOLD_PEARL,
            }
        end
    end,
})

-- 47. Jungle Pocket (j_umax_pocket) -- R3 / $8
reg_v2_joker({
    key = "pocket",
    rarity = 3,
    cost = 8,
    pos = p_pos(46),
    blueprint_compat = true,
    config = { extra = { boss_xmult = 2, base_xmult = 1, xmult_gain = 0.25, race = { r1 = 5, r2 = 2, r3 = 2, rt = 13 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.boss_xmult or 2, extra.xmult_gain or 0.25, extra.base_xmult or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            local base = extra.base_xmult or 1
            if is_boss then
                return { xmult = (extra.boss_xmult or 2) * base, colour = G.C.UMAX.CRIMSON }
            elseif base > 1 then
                local non_boss = extra.umax_awakened and (base * 1.35) or base
                return { xmult = non_boss, colour = G.C.UMAX.CRIMSON }
            end
        end

        if UmaX.is_end_of_round_main(context) and G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            and not context.blueprint and not context.retrigger_joker
        then
            extra.base_xmult = (extra.base_xmult or 1) + (extra.xmult_gain or 0.25)
            local sets = { "Tarot", "Planet" }
            local pick = pseudorandom and pseudorandom("umax_pocket_c", 1, 2) or 1
            UmaX.spawn_consumable(sets[pick], nil, nil, "umax_pocket")
            if extra.umax_awakened then
                local st = UmaX.ensure_state()
                if st then st.pocket_free_packs = true end
            end
            return { message = localize({ type = "variable", key = "a_xmult", vars = { extra.base_xmult } }), colour = G.C.UMAX.CRIMSON }
        end
    end,
})

-- 48. Chrono Genesis (j_umax_chrono) -- R3 / $9
UmaX.register_prob_listener("chrono_genesis_fail", function(hit, trigger_obj, seed, identifier)
    if hit then return end
    local chronos = UmaX.find_owned_jokers("j_umax_chrono", false)
    if #chronos == 0 then return end
    local st = UmaX.ensure_state()
    if st then st.chrono_next_xmult_charges = (st.chrono_next_xmult_charges or 0) + 1 end
    for _, ch in ipairs(chronos) do
        if type(ch.juice_up) == "function" then pcall(ch.juice_up, ch, 0.25, 0.25) end
    end
end)

reg_v2_joker({
    key = "chrono",
    rarity = 3,
    cost = 9,
    pos = p_pos(47),
    blueprint_compat = true,
    config = { extra = { xmult = 1.5, race = { r1 = 8, r2 = 3, r3 = 3, rt = 17 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.5, (st and st.chrono_next_xmult_charges) or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local st = UmaX.ensure_state()
            if st and (st.chrono_next_xmult_charges or 0) > 0 then
                if not context.blueprint and not context.retrigger_joker then
                    st.chrono_next_xmult_charges = st.chrono_next_xmult_charges - 1
                end
                return { xmult = extra.xmult or 1.5, colour = G.C.UMAX.END }
            end
        end
    end,
})

-- 49. Narita Brian (j_umax_brian) -- LEGENDARY R4 / $20
-- All blinds +50% chips; starts X1.5, +X0.75 per blind defeated; Boss Blind retriggers ALL other Uma Jokers 1x
reg_v2_joker({
    key = "brian",
    rarity = 4,
    cost = 20,
    pos = p_pos(48),
    blueprint_compat = true,
    config = { extra = { xmult = 1.0, xmult_gain = 0.03, blind_boost = 50, race = { r1 = 12, r2 = 3, r3 = 1, rt = 21 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.blind_boost or 50, extra.xmult_gain or 0.03, extra.xmult or 1.0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and (G.GAME.blind.chips or 0) > 0 then
                G.GAME.blind.chips = math.floor(G.GAME.blind.chips * 1.5)
                if number_format then G.GAME.blind.chip_text = number_format(G.GAME.blind.chips) end
            end
        end

        if context.joker_main then
            return { xmult = extra.xmult or 1.0, colour = G.C.UMAX.CRIMSON }
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            extra.xmult = (extra.xmult or 1.0) + (extra.xmult_gain or 0.03)
            return { message = localize({ type = "variable", key = "a_xmult", vars = { extra.xmult } }), colour = G.C.UMAX.CRIMSON }
        end

        if context.retrigger_joker_check and not context.retrigger_joker and context.other_card
            and context.other_card ~= (context.blueprint_card or card) and not context.other_card.debuff
        then
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            local oc = context.other_context
            local valid_ctx = oc and (oc.joker_main or (oc.individual and not oc.end_of_round) or (oc.repetition and not oc.end_of_round))
            if is_boss and valid_ctx and UmaX.is_uma_joker(context.other_card) then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        end
    end,
})

-- ============================================================================
-- ARCHETYPE 7: Straight & Rank Order (9 Jokers: 5C / 3U / 1R)
-- ============================================================================

-- 50. Narita Top Road (j_umax_ntr) -- R1 / $4
reg_v2_joker({
    key = "ntr",
    rarity = 1,
    cost = 4,
    pos = p_pos(49),
    blueprint_compat = true,
    config = { extra = { chips = 65, mult = 12, straight_chip_gain = 10, race = { r1 = 8, r2 = 10, r3 = 6, rt = 30 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 65, extra.mult or 12, extra.straight_chip_gain or 10 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        local is_straight = (context.poker_hands and next(context.poker_hands["Straight"] or {}) ~= nil)
            or context.scoring_name == "Straight"
            or context.scoring_name == "Straight Flush"
            or context.scoring_name == "Royal Flush"

        if context.before and is_straight and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.hands and G.GAME.hands["Straight"] then
                local h = G.GAME.hands["Straight"]
                local gain = extra.straight_chip_gain or 10
                h.chips = (h.chips or 30) + gain
                if h.s_chips then h.s_chips = h.s_chips + gain end
                return { message = localize({ type = "variable", key = "a_chips", vars = { gain } }), colour = G.C.CHIPS }
            end
        end

        if context.joker_main then
            if is_straight then
                return { chips = extra.chips or 65, mult = extra.mult or 12 }
            end
            return { chips = 30, mult = 5 }
        end

        if extra.umax_awakened and context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if is_straight then
                return { xmult = 1.2, colour = G.C.UMAX.AWAKE }
            end
        end
    end,
})

-- 51. Zenno Rob Roy (j_umax_robroy) -- R1 / $5
reg_v2_joker({
    key = "robroy",
    rarity = 1,
    cost = 5,
    pos = p_pos(50),
    blueprint_compat = true,
    config = { extra = { odd_chips = 30, even_mult = 5, race = { r1 = 7, r2 = 6, r3 = 4, rt = 20 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.odd_chips or 30, extra.even_mult or 5 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        local function classify_hand(sh)
            if type(sh) ~= "table" or #sh == 0 then return false, false end
            local all_odd, all_even = true, true
            for _, c in ipairs(sh) do
                if not UmaX.is_odd_rank(c) then all_odd = false end
                if not UmaX.is_even_rank(c) then all_even = false end
            end
            return all_odd, all_even
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local all_odd, all_even = classify_hand(context.scoring_hand)
            local mult_times = (all_odd or all_even) and 2 or 1
            if UmaX.is_odd_rank(context.other_card) then
                return { chips = (extra.odd_chips or 30) * mult_times }
            elseif UmaX.is_even_rank(context.other_card) then
                return { mult = (extra.even_mult or 5) * mult_times }
            end
        end

        if extra.umax_awakened and context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local all_odd, _ = classify_hand(context.scoring_hand)
            if all_odd then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        end

        if extra.umax_awakened and context.joker_main and context.scoring_hand then
            local _, all_even = classify_hand(context.scoring_hand)
            if all_even then
                return { xmult = 2.25, colour = G.C.UMAX.AWAKE }
            end
        end
    end,
})

-- 52. Calstone Light O (j_umax_calstone) -- R1 / $5
reg_v2_joker({
    key = "calstone",
    rarity = 1,
    cost = 5,
    pos = p_pos(51),
    blueprint_compat = true,
    config = { extra = { chips = 80, mult = 14, race = { r1 = 9, r2 = 4, r3 = 0, rt = 22 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 80, extra.mult or 14 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main and context.scoring_hand and #context.scoring_hand >= 3 then
            local ids = {}
            for _, c in ipairs(context.scoring_hand) do
                local id = UmaX.get_card_rank_id(c)
                if not id then return end
                ids[#ids + 1] = id
            end
            table.sort(ids)
            local ok = true
            for i = 2, #ids do
                if ids[i] ~= ids[i - 1] + 1 then ok = false; break end
            end
            if not ok and ids[#ids] == 14 and ids[1] == 2 then
                ok = true
                for i = 2, #ids - 1 do
                    if ids[i] ~= ids[i - 1] + 1 then ok = false; break end
                end
            end
            if ok then
                return { chips = extra.chips or 80, mult = extra.mult or 14 }
            end
        end
    end,
})

-- 53. Sounds of Earth (j_umax_sounds) -- R1 / $5
reg_v2_joker({
    key = "sounds",
    rarity = 1,
    cost = 5,
    pos = p_pos(52),
    blueprint_compat = true,
    config = { extra = { chips = 0, mult = 0, chips_gain = 12, mult_gain = 2, race = { r1 = 2, r2 = 7, r3 = 2, rt = 25 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 12, extra.mult_gain or 2, extra.chips or 0, extra.mult or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        local function count_distinct_ranks_and_suits(sh)
            if type(sh) ~= "table" then return 0, 0 end
            local ranks, suits = {}, {}
            local r_cnt, s_cnt = 0, 0
            for _, c in ipairs(sh) do
                local id = UmaX.get_card_rank_id(c)
                if id and not ranks[id] then ranks[id] = true; r_cnt = r_cnt + 1 end
                local s = UmaX.get_card_primary_suit(c)
                if s and not suits[s] then suits[s] = true; s_cnt = s_cnt + 1 end
            end
            return r_cnt, s_cnt
        end

        if context.before and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            local r_cnt = count_distinct_ranks_and_suits(context.scoring_hand)
            if r_cnt == 5 then
                extra.chips = (extra.chips or 0) + (extra.chips_gain or 12)
                extra.mult = (extra.mult or 0) + (extra.mult_gain or 2)
                return { message = localize("k_upgrade_ex"), colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if context.joker_main then
            local res = {}
            if (extra.chips or 0) > 0 then res.chips = extra.chips end
            if (extra.mult or 0) > 0 then res.mult = extra.mult end
            if extra.umax_awakened and context.scoring_hand then
                local _, s_cnt = count_distinct_ranks_and_suits(context.scoring_hand)
                if s_cnt > 0 then res.xmult = 1 + s_cnt * 0.35 end
            end
            if next(res) then return res end
        end
    end,
})

-- 54. Durandal (j_umax_durandal) -- R1 / $4
reg_v2_joker({
    key = "durandal",
    rarity = 1,
    cost = 4,
    pos = p_pos(53),
    blueprint_compat = true,
    config = { extra = { chips = 35, mult = 8, race = { r1 = 8, r2 = 3, r3 = 1, rt = 18 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 35, extra.mult or 8 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local id = UmaX.get_card_rank_id(context.other_card)
            local has_a, has_2 = false, false
            for _, c in ipairs(context.scoring_hand or {}) do
                local cid = UmaX.get_card_rank_id(c)
                if cid == 14 then has_a = true end
                if cid == 2 then has_2 = true end
            end
            local res = {}
            if id and id <= 6 then
                res.chips = extra.chips or 35
                res.mult = 4
            end
            if has_a or has_2 then
                res.mult = (res.mult or 0) + (extra.mult or 8)
                if has_a and has_2 then res.xmult = 1.25 end
            end
            if next(res) then return res end
        end
    end,
})

-- 55. Tanino Gimlet (j_umax_gimlet) -- R2 / $7
reg_v2_joker({
    key = "gimlet",
    rarity = 2,
    cost = 7,
    pos = p_pos(54),
    blueprint_compat = true,
    config = { extra = { mult = 0, race = { r1 = 5, r2 = 1, r3 = 2, rt = 8 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.mult or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and (extra.mult or 0) > 0 then
            return { mult = extra.mult }
        end

        if context.after and context.scoring_hand and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
            local name = context.scoring_name
            local match = (name == "Straight" or name == "Straight Flush" or name == "Full House" or name == "Flush House")
            if match then
                local lowest, low_id = nil, 999
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.removed and not c.shattered and not c.destroyed and not c.getting_sliced then
                        local id = UmaX.get_card_rank_id(c)
                        if id and id < low_id then
                            low_id = id
                            lowest = c
                        end
                    end
                end
                if lowest then
                    local gain = math.min(10, low_id)
                    extra.mult = (extra.mult or 0) + gain
                    UmaX.destroy_playing_cards({ lowest })
                    return { message = localize({ type = "variable", key = "a_mult", vars = { gain } }), colour = G.C.MULT }
                end
            end
        end
    end,
})

-- 56. Tap Dance City (j_umax_tapdance) -- R2 / $7
reg_v2_joker({
    key = "tapdance",
    rarity = 2,
    cost = 7,
    pos = p_pos(55),
    blueprint_compat = true,
    config = { extra = { xmult_per_gap = 1.25, race = { r1 = 12, r2 = 6, r3 = 3, rt = 41 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult_per_gap or 1.25 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main and context.scoring_hand then
            local is_straight = (context.poker_hands and next(context.poker_hands["Straight"] or {}) ~= nil)
                or context.scoring_name == "Straight"
                or context.scoring_name == "Straight Flush"
                or context.scoring_name == "Royal Flush"
            if is_straight then
                local rank_set, ranks = {}, {}
                for _, c in ipairs(context.scoring_hand) do
                    local id = UmaX.get_card_rank_id(c)
                    if id and not rank_set[id] then rank_set[id] = true; ranks[#ranks + 1] = id end
                end
                table.sort(ranks)
                -- Handle Ace-low if 2 or 3 present and no King
                if rank_set[14] and not rank_set[13] and (rank_set[2] or rank_set[3]) then
                    table.remove(ranks)
                    table.insert(ranks, 1, 1)
                end
                local gaps = 0
                for i = 2, #ranks do
                    if ranks[i] - ranks[i - 1] == 2 then gaps = gaps + 1 end
                end
                if gaps > 0 then
                    return { xmult = (extra.xmult_per_gap or 1.25) ^ gaps, colour = G.C.UMAX.GOLD_PEARL }
                end
            end
            return { chips = 30, mult = 5, colour = G.C.UMAX.GOLD_PEARL }
        end
    end,
})

-- 57. No Reason (j_umax_noreason) -- R2 / $6
reg_v2_joker({
    key = "noreason",
    rarity = 2,
    cost = 6,
    pos = p_pos(56),
    blueprint_compat = true,
    config = { extra = { min_diff = 8, xmult = 2.25, perma_chips = 15, race = { r1 = 3, r2 = 0, r3 = 0, rt = 7 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.min_diff or 8, extra.xmult or 2.25, extra.perma_chips or 15 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        local function rank_span(sh)
            if type(sh) ~= "table" or #sh == 0 then return nil end
            local mn, mx = 999, -1
            for _, c in ipairs(sh) do
                local id = UmaX.get_card_rank_id(c)
                if id then
                    if id < mn then mn = id end
                    if id > mx then mx = id end
                end
            end
            if mx < 0 then return nil end
            return mx - mn
        end

        if context.before and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            local diff = rank_span(context.scoring_hand)
            if diff == 0 then
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff then
                        c.ability = c.ability or {}
                        c.ability.perma_bonus = (c.ability.perma_bonus or 0) + (extra.perma_chips or 15)
                    end
                end
                return { message = localize({ type = "variable", key = "a_chips", vars = { extra.perma_chips or 15 } }), colour = G.C.CHIPS }
            end
        end

        if context.joker_main and context.scoring_hand then
            local diff = rank_span(context.scoring_hand)
            if diff and diff >= (extra.min_diff or 8) then
                return { xmult = extra.xmult or 2.25, colour = G.C.UMAX.CRIMSON }
            end
            return { chips = 25, mult = 4, colour = G.C.UMAX.CRIMSON }
        end
    end,
})

-- 58. Loves Only You (j_umax_lovesonly) -- R3 / $8
reg_v2_joker({
    key = "lovesonly",
    rarity = 3,
    cost = 8,
    pos = p_pos(57),
    blueprint_compat = true,
    config = { extra = { xmult_step = 1.35, race = { r1 = 8, r2 = 2, r3 = 3, rt = 16 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult_step or 1.35, (st and st.round_lovesonly_chain) or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local name = context.scoring_name
        local match = name and (name == "Straight" or name == "Straight Flush" or name == "Full House" or UmaX.is_hidden_poker_hand(name))

        if context.before and match and not context.blueprint and not context.retrigger_joker then
            if not seen_lovesonly_before_ctx[context] then
                seen_lovesonly_before_ctx[context] = true
                local st = UmaX.ensure_state()
                if st then st.round_lovesonly_chain = (st.round_lovesonly_chain or 0) + 1 end
            end
        end

        if context.joker_main and match and context.scoring_hand then
            local st = UmaX.ensure_state()
            local chain = math.max(1, (st and st.round_lovesonly_chain) or 1)
            local sum_ranks = 0
            for _, c in ipairs(context.scoring_hand) do
                local id = UmaX.get_card_rank_id(c)
                if id then sum_ranks = sum_ranks + id end
            end
            return {
                chips = sum_ranks * 2,
                xmult = (extra.xmult_step or 1.35) ^ chain,
                colour = G.C.UMAX.PINK,
            }
        elseif context.joker_main then
            return { chips = 35, mult = 6, colour = G.C.UMAX.PINK }
        end
    end,
})

-- ============================================================================
-- ARCHETYPE 8: Held-in-Hand & Consumable Loop (8 Jokers: 4C / 2U / 2R)
-- ============================================================================

-- 59. Dantsu Flame (j_umax_dantsu) -- R1 / $4
reg_v2_joker({
    key = "dantsu",
    rarity = 1,
    cost = 4,
    pos = p_pos(58),
    blueprint_compat = true,
    config = { extra = { h_chips = 30, h_mult = 5, race = { r1 = 5, r2 = 3, r3 = 3, rt = 22 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.h_chips or 30, extra.h_mult or 5 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.is_enhanced(context.other_card) then
                return { chips = 20, mult = 2 }
            end
        end

        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card then
            if not context.other_card.debuff and UmaX.is_enhanced(context.other_card) then
                local res = { chips = extra.h_chips or 30, mult = extra.h_mult or 5 }
                if extra.umax_awakened then res.xmult = 1.15 end
                return res
            end
        end

        if extra.umax_awakened and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.hand and G.hand.cards then
                local enh_keys = {}
                local left_plain = nil
                for _, hc in ipairs(G.hand.cards) do
                    if hc and UmaX.is_enhanced(hc) then
                        local k = UmaX.get_card_enhancement_key(hc)
                        if k then enh_keys[#enh_keys + 1] = k end
                    elseif hc and UmaX.is_unenhanced(hc) and not left_plain then
                        left_plain = hc
                    end
                end
                if left_plain and #enh_keys > 0 and left_plain.set_ability then
                    local idx = (#enh_keys > 1 and pseudorandom) and pseudorandom("umax_dantsu_inh", 1, #enh_keys) or 1
                    left_plain:set_ability(enh_keys[idx], nil, true)
                    return { message = UmaX.safe_localize("umax_dantsu_inherit", "增强传承！", "Inherited!"), colour = G.C.UMAX.AWAKE }
                end
            end
        end
    end,
})

-- 60. Rhein Kraft (j_umax_kraft) -- R1 / $5
reg_v2_joker({
    key = "kraft",
    rarity = 1,
    cost = 5,
    pos = p_pos(59),
    blueprint_compat = true,
    config = { extra = { chips_per = 25, mult_per = 5, dollars = 3, race = { r1 = 6, r2 = 1, r3 = 2, rt = 11 } } },
    add_to_deck = function(self, card, from_debuff)
        local extra = card and card.ability and card.ability.extra
        if extra and extra.umax_awakened and not extra._kraft_slot_added and G and G.consumeables then
            extra._kraft_slot_added = true
            UmaX.change_area_limit(G.consumeables, 1)
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        local extra = card and card.ability and card.ability.extra
        if extra and extra._kraft_slot_added and G and G.consumeables then
            extra._kraft_slot_added = false
            UmaX.change_area_limit(G.consumeables, -1)
        end
    end,
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local cnt = UmaX.count_real_consumables()
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_per or 25, extra.mult_per or 5, extra.dollars or 3, cnt } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and G and G.consumeables and G.consumeables.cards then
            local cnt = UmaX.count_real_consumables()
            local res = {
                chips = 35 + cnt * (extra.chips_per or 25),
                mult = 6 + cnt * (extra.mult_per or 5),
            }
            if extra.umax_awakened then res.xmult = 1.2 * (1.15 ^ cnt) end
            return res
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.consumeables and G.consumeables.cards and G.consumeables.config then
                local lim = UmaX.get_real_consumable_limit()
                if lim > 0 and UmaX.count_real_consumables() >= lim then
                    UmaX.give_dollars(extra.dollars or 3)
                    return { message = "$" .. tostring(extra.dollars or 3), colour = G.C.MONEY }
                end
            end
        end
    end,
})

-- 61. Cesario (j_umax_cesario) -- R1 / $5
reg_v2_joker({
    key = "cesario",
    rarity = 1,
    cost = 5,
    pos = p_pos(60),
    blueprint_compat = true,
    config = { extra = { chips = 0, chips_gain = 6, dollars = 4, race = { r1 = 5, r2 = 1, r3 = 0, rt = 6 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 6, extra.dollars or 4, extra.chips or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.using_consumeable and context.consumeable and not UmaX.is_tactic_token(context.consumeable) and not context.blueprint and not context.retrigger_joker then
            local set_name = context.consumeable.ability and context.consumeable.ability.set
            local did_scale = false
            if set_name == "Planet" or set_name == "Tarot" then
                extra.chips = (extra.chips or 0) + (extra.chips_gain or 6)
                did_scale = true
            end
            local st = UmaX.ensure_state()
            local in_blind = (UmaX.is_in_active_blind and UmaX.is_in_active_blind())
                or (G and G.GAME and G.GAME.blind and G.GAME.blind.in_blind)
            local in_shop_or_pack = G and G.STATES and (
                G.STATE == G.STATES.SHOP
                or G.STATE == G.STATES.TAROT_PACK
                or G.STATE == G.STATES.PLANET_PACK
                or G.STATE == G.STATES.SPECTRAL_PACK
                or G.STATE == G.STATES.BUFFOON_PACK
                or G.STATE == G.STATES.STANDARD_PACK
                or G.STATE == G.STATES.SMODS_BOOSTER_OPENED
                or (not in_blind and G.STATE ~= G.STATES.SELECTING_HAND and G.STATE ~= G.STATES.HAND_PLAYED)
            )
            if st and in_shop_or_pack and not in_blind and not st.shop_cesario_paid then
                st.shop_used_sets[set_name or "Other"] = true
                local kinds = 0
                for _ in pairs(st.shop_used_sets) do kinds = kinds + 1 end
                if kinds >= 2 then
                    st.shop_cesario_paid = true
                    UmaX.give_dollars(extra.dollars or 4)
                    return { message = "$" .. tostring(extra.dollars or 4), colour = G.C.MONEY }
                end
            end
            if did_scale then
                return { message = localize({ type = "variable", key = "a_chips", vars = { extra.chips_gain or 6 } }), colour = G.C.CHIPS }
            end
        end

        if context.joker_main and (extra.chips or 0) > 0 then
            return { chips = extra.chips }
        end
    end,
})

-- 62. Fusaichi Pandora (j_umax_pandora) -- R1 / $5
reg_v2_joker({
    key = "pandora",
    rarity = 1,
    cost = 5,
    pos = p_pos(61),
    blueprint_compat = false,
    config = { extra = { perma_chips = 10, race = { r1 = 4, r2 = 5, r3 = 3, rt = 19 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.perma_chips or 10 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 35, mult = 6, colour = G.C.CHIPS }
        end

        if context.after and context.scoring_hand and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
            local last_c = context.scoring_hand[#context.scoring_hand]
            pandora_last_scoring_card[card] = last_c
            local st = UmaX.ensure_state()
            if st and (st.round_consumables_used or 0) >= 1 and UmaX.did_hand_beat_blind(context) then
                if last_c then
                    local gain = extra.perma_chips or 10
                    last_c.ability = last_c.ability or {}
                    last_c.ability.perma_bonus = (last_c.ability.perma_bonus or 0) + gain
                    extra._buffed_last = true
                    if type(last_c.juice_up) == "function" then pcall(last_c.juice_up, last_c, 0.3, 0.3) end
                    if SMODS and SMODS.calculate_effect then
                        pcall(SMODS.calculate_effect, {
                            message = localize({ type = "variable", key = "a_chips", vars = { gain } }),
                            colour = G.C.CHIPS,
                        }, last_c)
                    end
                end
            end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and (st.round_consumables_used or 0) >= 1 then
                local sets = { "Tarot", "Planet" }
                local pick = pseudorandom and pseudorandom("umax_pandora_c", 1, 2) or 1
                UmaX.spawn_consumable(sets[pick], nil, nil, "umax_pandora")
                if not extra._buffed_last then
                    local last_c = pandora_last_scoring_card[card]
                        or (G and G.play and G.play.cards and #G.play.cards > 0 and G.play.cards[#G.play.cards])
                        or nil
                    if last_c and not last_c.removed then
                        local gain = extra.perma_chips or 10
                        last_c.ability = last_c.ability or {}
                        last_c.ability.perma_bonus = (last_c.ability.perma_bonus or 0) + gain
                        if type(last_c.juice_up) == "function" then pcall(last_c.juice_up, last_c, 0.3, 0.3) end
                    end
                end
                extra._buffed_last = false
                pandora_last_scoring_card[card] = nil
                return { message = localize("k_upgrade_ex"), colour = G.C.UMAX.PINK }
            end
            extra._buffed_last = false
            pandora_last_scoring_card[card] = nil
        end
    end,
})

-- 63. Buena Vista (j_umax_buena) -- R2 / $7
reg_v2_joker({
    key = "buena",
    rarity = 2,
    cost = 7,
    pos = p_pos(62),
    blueprint_compat = true,
    config = { extra = { h_mult = 15, race = { r1 = 9, r2 = 8, r3 = 3, rt = 23 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local hm = extra.umax_awakened and 22 or (extra.h_mult or 15)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { hm } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and UmaX.is_first_hand and UmaX.is_first_hand() then
            return { chips = 30, mult = 5, colour = G.C.UMAX.PACE }
        end

        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card then
            if not context.other_card.debuff
                and (UmaX.has_enhancement(context.other_card, "m_steel") or UmaX.has_enhancement(context.other_card, "m_gold"))
            then
                return { mult = extra.umax_awakened and 22 or (extra.h_mult or 15), xmult = extra.umax_awakened and 1.25 or 1.15, colour = G.C.MULT }
            end
        end

        if context.after and UmaX.was_hand_first() and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and not st.round_buena_applied and G and G.hand and G.hand.cards then
                for i = #G.hand.cards, 1, -1 do
                    local hc = G.hand.cards[i]
                    if hc and UmaX.is_unenhanced(hc) and hc.set_ability then
                        hc:set_ability("m_steel", nil, true)
                        if not extra.umax_awakened then
                            hc.ability = hc.ability or {}
                            hc.ability.umax_temp_steel = true
                        end
                        st.round_buena_applied = true
                        return { message = UmaX.safe_localize("umax_buena_steel", "镀钢蓄力！", "Steeled!"), colour = G.C.UMAX.PACE }
                    end
                end
            end
        end
    end,
})

-- 64. Espoir City (j_umax_espoir) -- R2 / $7
reg_v2_joker({
    key = "espoir",
    rarity = 2,
    cost = 7,
    pos = p_pos(63),
    blueprint_compat = true,
    config = { extra = { xmult_per = 1.25, race = { r1 = 12, r2 = 5, r3 = 3, rt = 40 } } },
    add_to_deck = function(self, card, from_debuff)
        if G and G.consumeables then
            UmaX.change_area_limit(G.consumeables, 1)
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if G and G.consumeables then
            UmaX.change_area_limit(G.consumeables, -1)
        end
    end,
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local used = (st and st.round_consumables_used) or 0
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult_per or 1.25, used } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main then
            local st = UmaX.ensure_state()
            local used = (st and st.round_consumables_used) or 0
            if used > 0 then
                return { xmult = (extra.xmult_per or 1.25) ^ used, colour = G.C.UMAX.GOLD_PEARL }
            end
            return { chips = 38, mult = 7, colour = G.C.UMAX.GOLD_PEARL }
        end
    end,
})

-- 65. Furioso (j_umax_furioso) -- R3 / $9
-- Retriggers ALL held-in-hand triggers (scoring G.hand AND EOR G.hand) 1 extra time!
reg_v2_joker({
    key = "furioso",
    rarity = 3,
    cost = 9,
    pos = p_pos(64),
    blueprint_compat = true,
    config = { extra = { repetitions = 1, race = { r1 = 11, r2 = 16, r3 = 3, rt = 39 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.repetitions or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.repetition and context.cardarea == G.hand and context.other_card and not context.other_card.debuff then
            if context.end_of_round then
                local ce = context.card_effects
                if type(ce) == "table" then
                    local has_eor = false
                    for _, eff in pairs(ce) do
                        if type(eff) == "table" and next(eff) ~= nil then
                            has_eor = true
                            break
                        elseif type(eff) ~= "table" and eff ~= nil then
                            has_eor = true
                            break
                        end
                    end
                    if not has_eor then return end
                end
            end
            return {
                message = localize("k_again_ex"),
                repetitions = extra.repetitions or 1,
                card = context.blueprint_card or card,
            }
        end
    end,
})

-- 66. Win Variation (j_umax_winvar) -- R3 / $8
reg_v2_joker({
    key = "winvar",
    rarity = 3,
    cost = 8,
    pos = p_pos(65),
    blueprint_compat = true,
    config = { extra = { odds = 2, xmult = 1, xmult_gain = 0.1, pearl_xmult = 1.12, race = { r1 = 4, r2 = 9, r3 = 3, rt = 23 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local num, den = UmaX.safe_prob_vars(card, 1, extra.odds or 2, "umax_winvar")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { num, den, extra.xmult_gain or 0.1, extra.pearl_xmult or 1.12, extra.xmult or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.using_consumeable and not UmaX.is_tactic_token(context.consumeable) and not context.blueprint and not context.retrigger_joker then
            if SMODS.pseudorandom_probability(card, "umax_winvar", 1, extra.odds or 2) then
                extra.xmult = (extra.xmult or 1) + (extra.xmult_gain or 0.1)
                return { message = localize({ type = "variable", key = "a_xmult", vars = { extra.xmult } }), colour = G.C.UMAX.END }
            end
        end

        if context.joker_main then
            local bonus_cnt = 0
            if G and G.consumeables and G.consumeables.cards then
                for _, c in ipairs(G.consumeables.cards) do
                    if c and not UmaX.is_tactic_token(c) then
                        local ck = UmaX.get_card_key(c)
                        if (c.edition and c.edition.negative) or ck == "c_uma_pearl" or ck == "c_uma_golden_pearl" then
                            bonus_cnt = bonus_cnt + 1
                        end
                    end
                end
            end
            local total_x = (extra.xmult or 1) * ((extra.pearl_xmult or 1.12) ^ bonus_cnt)
            if total_x > 1 then
                return { xmult = total_x, colour = G.C.UMAX.END }
            end
        end
    end,
})

UmaX.sync_registered_uma_jokers()
