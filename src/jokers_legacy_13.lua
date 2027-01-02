-- UmaSeasonExpanded V2: 13 Existing Expansion Jokers
-- 10 Retained Core Mechanics: nishino, laurel, falco, inari, amazon, suzuka, spe, mcqueen, grass, taishin
-- 3 Tag-Free Reworks: seiun (Seiun Sky), cafe (Manhattan Cafe), cb (Mr. C.B.)

local nishino_before_counts = setmetatable({}, { __mode = "k" })
local last_grass_consumed_stacks = 0

-- ============================================================================
-- 1. Nishino Flower (j_umax_nishino) -- R2 / $6
-- ============================================================================
SMODS.Joker({
    key = "nishino",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 6,
    atlas = "umax_jokers",
    pos = { x = 0, y = 0 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            xmult = 2.5,
            race = { r1 = 7, r2 = 1, r3 = 3, rt = 16 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS then
            if G.P_CENTERS.m_uma_turf then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_turf end
            if G.P_CENTERS.m_uma_blossom then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_blossom end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 2.5 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.is_turf_or_blossom(context.other_card) then
                return { chips = 25, mult = 4, colour = (G.C.UMA and G.C.UMA.TURF) or G.C.UMAX.TRACK }
            end
        end

        if context.joker_main and context.scoring_hand then
            local tb_n = 0
            for _, v in ipairs(context.scoring_hand) do
                if UmaX.is_turf_or_blossom(v) then tb_n = tb_n + 1 end
            end
            if #context.scoring_hand >= 5 and tb_n >= 5 then
                return { xmult = extra.xmult or 2.5, colour = (G.C.UMA and G.C.UMA.TURF) or G.C.UMAX.TRACK }
            elseif tb_n >= 3 then
                return { xmult = 1.6, colour = (G.C.UMA and G.C.UMA.TURF) or G.C.UMAX.TRACK }
            elseif tb_n == 0 then
                return { chips = 30, mult = 5, colour = (G.C.UMA and G.C.UMA.TURF) or G.C.UMAX.TRACK }
            end
        end

        if context.before and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            local init_cnt = 0
            for _, v in ipairs(context.scoring_hand) do
                if UmaX.is_turf_or_blossom(v) then init_cnt = init_cnt + 1 end
            end
            nishino_before_counts[card] = init_cnt
        end

        if context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            local tb_count = nishino_before_counts[card]
            nishino_before_counts[card] = nil
            if tb_count == nil then
                tb_count = 0
                for _, v in ipairs(context.scoring_hand) do
                    if UmaX.is_turf_or_blossom(v) then tb_count = tb_count + 1 end
                end
            end
            for i = 1, math.max(0, tb_count - 1) do
                if not UmaX.spread_one_in_hand(context.scoring_hand, "umax_nishino_" .. i) then break end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_nishino")

-- ============================================================================
-- 2. Sakura Laurel (j_umax_laurel) -- R3 / $8
-- ============================================================================
SMODS.Joker({
    key = "laurel",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 3,
    cost = 8,
    atlas = "umax_jokers",
    pos = { x = 1, y = 0 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            odds = 2,
            xmult = 1.5,
            chips = 45,
            race = { r1 = 9, r2 = 4, r3 = 3, rt = 22 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local num, den = UmaX.safe_prob_vars(card, 1, extra.odds or 2, "umax_laurel")
        if info_queue and G and G.P_CENTERS then
            if G.P_CENTERS.m_uma_blossom then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_blossom end
            if G.P_CENTERS.m_uma_turf then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_turf end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { num, den, extra.xmult or 1.4, extra.chips or 35 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and UmaX.count_deck_enhancement("m_uma_blossom") == 0 then
            return { chips = 35, mult = 6, colour = G.C.UMAX.PINK }
        end

        if context.individual and context.cardarea == G.play and context.other_card then
            if not context.other_card.debuff and UmaX.has_enhancement(context.other_card, "m_uma_blossom") then
                if not context.blueprint and not context.retrigger_joker
                    and SMODS.pseudorandom_probability(card, "umax_laurel", 1, extra.odds or 2)
                then
                    UmaX.bloom_random_hand_turf(card, "umax_laurel_score", context.scoring_hand)
                end
                return { chips = extra.chips or 35, xmult = extra.xmult or 1.4, colour = (G.C.UMA and G.C.UMA.BLOSSOM) or G.C.UMAX.PINK }
            end
        end

        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            local exclude = {}
            for _, rc in ipairs(context.removed) do
                if rc then exclude[rc] = true end
            end
            for _, rc in ipairs(context.removed) do
                if rc and UmaX.has_enhancement(rc, "m_uma_blossom") then
                    if SMODS.pseudorandom_probability(card, "umax_laurel_destroy", 1, extra.odds or 2) then
                        UmaX.bloom_random_hand_turf(card, "umax_laurel_destroy", nil, exclude)
                    end
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_laurel")

-- ============================================================================
-- 3. Smart Falcon (j_umax_falco) -- R3 / $8
-- ============================================================================
SMODS.Joker({
    key = "falco",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 3,
    cost = 8,
    atlas = "umax_jokers",
    pos = { x = 2, y = 0 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            min_dirt = 3,
            dollars = 1,
            race = { r1 = 23, r2 = 4, r3 = 1, rt = 34 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_dirt then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_dirt
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.min_dirt or 3, extra.dollars or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 45, mult = 7, colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.MULT }
        end

        if context.after and context.scoring_hand and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
            if UmaX.is_first_hand and UmaX.was_hand_first() and UmaX.count_deck_enhancement("m_uma_dirt") == 0 then
                local c1 = context.scoring_hand[1]
                if c1 and UmaX.is_unenhanced(c1) and c1.set_ability then
                    c1:set_ability("m_uma_dirt", nil, true)
                end
            end
        end

        if context.individual and context.cardarea == G.play and context.other_card and context.scoring_hand then
            if not context.other_card.debuff and UmaX.has_enhancement(context.other_card, "m_uma_dirt") then
                local dirt_count = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_dirt", true)
                if dirt_count >= (extra.min_dirt or 3) then
                    local cur_val = math.max(1, (G and G.GAME and G.GAME.uma_dirt_value) or 0)
                    return {
                        mult = cur_val,
                        dollars = extra.dollars or 1,
                        colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.MULT,
                    }
                else
                    return { chips = 25, mult = 3, colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.MULT }
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_falco")

-- ============================================================================
-- 4. Inari One (j_umax_inari) -- R2 / $6
-- ============================================================================
SMODS.Joker({
    key = "inari",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 6,
    atlas = "umax_jokers",
    pos = { x = 3, y = 0 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            chips_per_dirt = 8,
            race = { r1 = 12, r2 = 6, r3 = 3, rt = 25 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local per = extra.chips_per_dirt or 8
        local dirt_in_deck = UmaX.count_deck_enhancement("m_uma_dirt")
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_dirt then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_dirt
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { per, dirt_in_deck * per } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local total_chips = UmaX.count_deck_enhancement("m_uma_dirt") * (extra.chips_per_dirt or 8)
            if total_chips > 0 then
                return { chips = total_chips, colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.CHIPS }
            end
        end

        if context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            if UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_dirt", true) > 0 then
                for i = #context.scoring_hand, 1, -1 do
                    local target = context.scoring_hand[i]
                    if target and UmaX.is_unenhanced(target) then
                        target:set_ability("m_uma_dirt", nil, true)
                        if SMODS and SMODS.calculate_effect then
                            SMODS.calculate_effect({
                                message = UmaX.safe_localize("umax_mudded", "泥地化！", "Mudded!"),
                                colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.MULT,
                            }, target)
                        end
                        break
                    end
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_inari")

-- ============================================================================
-- 5. Hishi Amazon (j_umax_amazon) -- R2 / $7
-- ============================================================================
SMODS.Joker({
    key = "amazon",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 7,
    atlas = "umax_jokers",
    pos = { x = 4, y = 0 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            perma_chips = 30,
            min_mossy = 1,
            xmult = 1.4,
            race = { r1 = 10, r2 = 5, r3 = 1, rt = 20 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS then
            if G.P_CENTERS.m_uma_mossy then info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_mossy end
            if G.P_CENTERS.m_stone then info_queue[#info_queue + 1] = G.P_CENTERS.m_stone end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.perma_chips or 30, extra.min_mossy or 1, extra.xmult or 1.4 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 40, mult = 6, colour = G.C.UMAX.MOSSY }
        end

        if context.individual and context.cardarea == G.play and context.other_card then
            local other = context.other_card
            if not other.debuff and UmaX.has_enhancement(other, "m_uma_mossy") then
                local gain = extra.perma_chips or 30
                other.ability = other.ability or {}
                other.ability.perma_bonus = (other.ability.perma_bonus or 0) + gain
                local st = UmaX.ensure_state()
                if st then st.mossy_absorbed_chips = (st.mossy_absorbed_chips or 0) + gain end

                local mossy_count = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_mossy", true)
                if mossy_count >= (extra.min_mossy or 1) then
                    return {
                        xmult = extra.xmult or 1.4,
                        extra = { message = localize({ type = "variable", key = "a_chips", vars = { gain } }), colour = G.C.CHIPS },
                        colour = G.C.UMAX.MOSSY,
                    }
                else
                    return { message = localize({ type = "variable", key = "a_chips", vars = { gain } }), colour = G.C.CHIPS }
                end
            end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    if hc and UmaX.has_enhancement(hc, "m_stone") then
                        hc:set_ability("m_uma_mossy", nil, true)
                        UmaX.increment_spread(1)
                    end
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_amazon")

-- ============================================================================
-- 6. Silence Suzuka (j_umax_suzuka) -- R3 / $9
-- ============================================================================
SMODS.Joker({
    key = "suzuka",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 3,
    cost = 9,
    atlas = "umax_jokers",
    pos = { x = 0, y = 1 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            repetitions = 1,
            xmult = 1.15,
            xmult_gain = 0.11,
            race = { r1 = 9, r2 = 1, r3 = 0, rt = 16 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.repetitions or 1, extra.xmult_gain or 0.11, extra.xmult or 1.15 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.is_first_hand() and not UmaX.has_discarded_this_round() then
                return {
                    message = localize("k_again_ex"),
                    repetitions = extra.repetitions or 1,
                    card = context.blueprint_card or card,
                }
            end
        end

        if context.joker_main then
            return { xmult = extra.xmult or 1.15, colour = G.C.UMAX.CRIMSON }
        end

        if context.after and not context.blueprint and not context.retrigger_joker then
            local beat = UmaX.did_hand_beat_blind(context)
            UmaX.on_hand_after(context)
            if UmaX.was_hand_first() and beat then
                extra.xmult = (extra.xmult or 1.15) + (extra.xmult_gain or 0.11)
                return {
                    message = localize({ type = "variable", key = "a_xmult", vars = { extra.xmult } }),
                    colour = G.C.UMAX.CRIMSON,
                }
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_suzuka")

-- ============================================================================
-- 7. Seiun Sky (j_umax_seiun) -- REWORKED (Tag-Free!) R2 / $6
-- First hand: +25 Chips & +6 Mult per remaining discard; EOR: +$2 per remaining hand
-- ============================================================================
SMODS.Joker({
    key = "seiun",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 6,
    atlas = "umax_jokers",
    pos = { x = 1, y = 1 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            chips_per_discard = 25,
            mult_per_discard = 6,
            dollars_per_hand = 2,
            race = { r1 = 7, r2 = 2, r3 = 1, rt = 13 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local disc_left = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.discards_left) or 0
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                extra.chips_per_discard or 25,
                extra.mult_per_discard or 6,
                extra.dollars_per_hand or 2,
                disc_left,
            },
        }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and UmaX.is_first_hand() then
            local disc_left = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.discards_left) or 0
            if disc_left > 0 then
                return {
                    chips = disc_left * (extra.chips_per_discard or 25),
                    mult = disc_left * (extra.mult_per_discard or 6),
                    colour = G.C.UMAX.TEAL,
                }
            end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local hands_left = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left) or 0
            if hands_left > 0 then
                local payout = hands_left * (extra.dollars_per_hand or 2)
                UmaX.give_dollars(payout)
                return { message = "$" .. tostring(payout), colour = G.C.MONEY }
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_seiun")

-- ============================================================================
-- 8. Special Week (j_umax_spe) -- R3 / $8
-- ============================================================================
SMODS.Joker({
    key = "spe",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 3,
    cost = 8,
    atlas = "umax_jokers",
    pos = { x = 2, y = 1 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            chips = 0,
            mult = 0,
            chips_gain = 4,
            mult_gain = 1,
            last_primary_hand = nil,
            race = { r1 = 10, r2 = 4, r3 = 2, rt = 17 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 4, extra.mult_gain or 1, extra.chips or 0, extra.mult or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.before and not context.blueprint and not context.retrigger_joker then
            UmaX.on_hand_before(context)
            if context.scoring_name and UmaX.is_highest_level_hand(context.scoring_name) then
                extra.chips = (extra.chips or 0) + (extra.chips_gain or 4)
                extra.mult = (extra.mult or 0) + (extra.mult_gain or 1)
                extra.last_primary_hand = context.scoring_name
                return { message = localize("k_upgrade_ex"), colour = G.C.UMAX.PACE }
            end
        end

        if context.joker_main then
            local res = {}
            if (extra.chips or 0) > 0 then res.chips = extra.chips end
            if (extra.mult or 0) > 0 then res.mult = extra.mult end
            if next(res) then return res end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and UmaX.is_strictly_increasing_scores(st.round_hand_scores) then
                local target_hand = st.round_highest_hand_played
                    or extra.last_primary_hand
                    or UmaX.get_primary_poker_hand()
                    or st.round_last_hand_name
                local lvls = extra.umax_awakened and 2 or 1
                if target_hand and UmaX.level_up_hand(card, target_hand, lvls) then
                    return { message = localize("k_level_up_ex"), colour = G.C.UMAX.PACE }
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_spe")

-- ============================================================================
-- 9. Mejiro McQueen (j_umax_mcqueen) -- R2 / $7
-- ============================================================================
SMODS.Joker({
    key = "mcqueen",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 7,
    atlas = "umax_jokers",
    pos = { x = 3, y = 1 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            xmult = 1.4,
            moss_chips = 28,
            race = { r1 = 12, r2 = 6, r3 = 1, rt = 21 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.4, extra.moss_chips or 28 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and (UmaX.is_first_hand() or UmaX.is_last_hand()) then
            return { chips = 35, mult = 6, colour = G.C.UMAX.PACE }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.has_enhancement(context.other_card, "m_uma_mossy") then
                return { chips = extra.moss_chips or 28, colour = G.C.UMAX.MOSSY or G.C.CHIPS }
            end
        end

        if context.individual and context.cardarea == G.hand and not context.end_of_round then
            if (extra.umax_awakened or UmaX.is_mid_hand()) and context.other_card and not context.other_card.debuff then
                local dom_suit = UmaX.get_dominant_suit(context.scoring_hand)
                if dom_suit and UmaX.card_matches_suit(context.other_card, dom_suit) then
                    return { xmult = extra.xmult or 1.4, colour = G.C.UMAX.PACE }
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_mcqueen")

-- ============================================================================
-- 10. Grass Wonder (j_umax_grass) -- R2 / $6
-- ============================================================================
SMODS.Joker({
    key = "grass",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 6,
    atlas = "umax_jokers",
    pos = { x = 4, y = 1 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            chips_per_stack = 15,
            xmult_threshold = 5,
            xmult = 1.65,
            race = { r1 = 9, r2 = 1, r3 = 1, rt = 15 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                extra.chips_per_stack or 15,
                extra.xmult_threshold or 5,
                extra.xmult or 1.65,
                (st and st.slipstream_stacks) or 0,
            },
        }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if (context.setting_blind or context.before or context.after) and not context.blueprint and not context.retrigger_joker then
            last_grass_consumed_stacks = 0
        end

        if context.discard and not context.blueprint and not context.retrigger_joker then
            UmaX.add_slipstream(1)
            return {
                message = UmaX.safe_localize("umax_slipstream_gain", "+1 尾流", "+1 Slipstream"),
                colour = G.C.UMAX.TEAL,
                card = card,
            }
        end

        if context.joker_main then
            local st = UmaX.ensure_state()
            if not st then return end
            local stacks = st.slipstream_stacks or 0
            if context.blueprint or context.retrigger_joker then
                if last_grass_consumed_stacks > 0 then stacks = last_grass_consumed_stacks end
            else
                if stacks > 0 then
                    last_grass_consumed_stacks = stacks
                    st.slipstream_stacks = extra.umax_awakened and math.floor(stacks / 2) or 0
                    extra._last_consumed = stacks
                else
                    last_grass_consumed_stacks = 0
                    extra._last_consumed = 0
                end
            end
            if stacks > 0 then
                local res = { chips = stacks * (extra.chips_per_stack or 15), colour = G.C.UMAX.TEAL }
                if stacks >= (extra.xmult_threshold or 5) then
                    res.xmult = extra.xmult or 1.65
                end
                return res
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_grass")

-- ============================================================================
-- 11. Manhattan Cafe (j_umax_cafe) -- REWORKED (Tag-Free!) R2 / $7
-- Discard Spades/Clubs -> +2 permanent Mult.
-- If >=3 black cards discarded this round, from 2nd hand onward give X2.25 (+X0.25 per extra black discard).
-- ============================================================================
SMODS.Joker({
    key = "cafe",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 7,
    atlas = "umax_jokers",
    pos = { x = 0, y = 2 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            mult = 0,
            mult_gain = 1,
            min_black = 3,
            base_xmult = 1.6,
            extra_xmult = 0.15,
            race = { r1 = 6, r2 = 0, r3 = 1, rt = 12 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local b_disc = (st and st.round_black_discards) or 0
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                extra.mult_gain or 1,
                extra.min_black or 3,
                extra.base_xmult or 1.6,
                extra.extra_xmult or 0.15,
                extra.mult or 0,
                b_disc,
            },
        }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.discard and not context.blueprint and not context.retrigger_joker and context.other_card then
            if UmaX.card_matches_suit(context.other_card, "Spades")
                or UmaX.card_matches_suit(context.other_card, "Clubs")
            then
                local gain = extra.mult_gain or 1
                extra.mult = (extra.mult or 0) + gain
                return {
                    message = localize({ type = "variable", key = "a_mult", vars = { gain } }),
                    colour = G.C.UMAX.END,
                    card = card,
                }
            end
        end

        if context.joker_main then
            local st = UmaX.ensure_state()
            local b_disc = (st and st.round_black_discards) or 0
            local res = {}
            if (extra.mult or 0) > 0 then res.mult = extra.mult end
            local req = extra.min_black or 3
            if not UmaX.is_first_hand() and b_disc >= req then
                res.xmult = (extra.base_xmult or 1.6) + (b_disc - req) * (extra.extra_xmult or 0.15)
            end
            if next(res) then return res end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_cafe")

-- ============================================================================
-- 12. Narita Taishin (j_umax_taishin) -- R3 / $8
-- ============================================================================
function UmaX.is_taishin_active(card)
    local threshold = (card and card.ability and card.ability.extra and card.ability.extra.umax_awakened and 75)
        or (card and card.ability and card.ability.extra and card.ability.extra.threshold)
        or 50
    return UmaX.is_last_hand() and UmaX.is_under_blind_ratio(threshold / 100)
end

SMODS.Joker({
    key = "taishin",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 3,
    cost = 8,
    atlas = "umax_jokers",
    pos = { x = 1, y = 2 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            threshold = 50,
            repetitions = 1,
            race = { r1 = 4, r2 = 3, r3 = 2, rt = 15 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local thr = (extra.umax_awakened and 75) or extra.threshold or 50
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { thr, extra.repetitions or 1 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            if UmaX.is_taishin_active(card) then
                return { xmult = 1.6, colour = G.C.UMAX.END }
            end
            return { chips = 50, mult = 9, colour = G.C.UMAX.END }
        end

        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.is_taishin_active(card) then
                return {
                    message = localize("k_again_ex"),
                    repetitions = extra.repetitions or 1,
                    card = context.blueprint_card or card,
                }
            end
        end

        if context.retrigger_joker_check and not context.retrigger_joker and context.other_card then
            local oc = context.other_context
            local valid_ctx = oc and (
                oc.joker_main
                or (oc.individual and not oc.end_of_round)
                or (oc.repetition and not oc.end_of_round)
                or oc.other_joker
            )
            if valid_ctx and UmaX.is_taishin_active(card) then
                local host = context.blueprint_card or card
                local left_uma = UmaX.get_left_adjacent_uma(host)
                local right_uma = extra.umax_awakened and UmaX.get_right_adjacent_uma(host) or nil
                if (left_uma and left_uma == context.other_card) or (right_uma and right_uma == context.other_card) then
                    return {
                        message = localize("k_again_ex"),
                        repetitions = extra.repetitions or 1,
                        card = host,
                    }
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_taishin")

-- ============================================================================
-- 13. Mr. C.B. (j_umax_cb) -- REWORKED (Tag-Free!) R2 / $7
-- If 1st hand scored < 25% of Blind, on the LAST hand give X3.5 Mult
-- and retrigger the leftmost copyable Uma Joker 1 extra time.
-- ============================================================================
SMODS.Joker({
    key = "cb",
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    rarity = 2,
    cost = 7,
    atlas = "umax_jokers",
    pos = { x = 2, y = 2 },
    pools = { uma_jokers = true },
    config = {
        extra = {
            ratio_pct = 25,
            last_hand_xmult = 3.5,
            race = { r1 = 8, r2 = 3, r3 = 1, rt = 15 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local armed = st and st.round_first_hand_under_25
        local status_text = armed
            and UmaX.safe_localize("umax_cb_armed", "蓄势就绪", "Armed")
            or UmaX.safe_localize("umax_cb_idle", "未就绪", "Idle")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.ratio_pct or 25, extra.last_hand_xmult or 3.5, status_text } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local st = UmaX.ensure_state()
        local armed = st and st.round_first_hand_under_25

        if context.joker_main and armed and UmaX.is_last_hand() then
            return { xmult = extra.last_hand_xmult or 3.5, colour = G.C.UMAX.END }
        end

        if context.retrigger_joker_check and not context.retrigger_joker and context.other_card and armed and UmaX.is_last_hand() then
            local oc = context.other_context
            local valid_ctx = oc and (
                oc.joker_main
                or (oc.individual and not oc.end_of_round)
                or (oc.repetition and not oc.end_of_round)
                or oc.other_joker
            )
            if valid_ctx then
                local host = context.blueprint_card or card
                local target = UmaX.get_leftmost_copyable_uma(host)
                if target and target == context.other_card then
                    return {
                        message = localize("k_again_ex"),
                        repetitions = 1,
                        card = host,
                    }
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
})
UmaX.register_uma_joker("j_umax_cb")
