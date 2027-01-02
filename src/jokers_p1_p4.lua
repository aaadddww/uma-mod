-- UmaSeasonExpanded V2: 33 New Umamusume Jokers (Archetypes 1 to 4)
-- P1: Track Terrain (8: 5C/2U/1R)
-- P2: Face / Queen / Glass & Destruction (8: 5C/2U/1L)
-- P3: Hands / Discard / Score-Control Rhythm (8: 5C/2U/1L)
-- P4: Suit / Special Hand / Layout & Deck Puzzle (9: 5C/3U/1R)

local seen_acute_discard_ctx = setmetatable({}, { __mode = "k" })
local seen_tarumae_indiv_ctx = setmetatable({}, { __mode = "k" })
local seen_kitasan_before_ctx = setmetatable({}, { __mode = "k" })
local seen_kitasan_discard_ctx = setmetatable({}, { __mode = "k" })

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
-- ARCHETYPE 1: Track Terrain (8 Jokers: 5 Common / 2 Uncommon / 1 Rare)
-- ============================================================================

-- 1. Fuji Kiseki (j_umax_fuji) -- R1 / $4
reg_v2_joker({
    key = "fuji",
    rarity = 1,
    cost = 4,
    pos = p_pos(0),
    blueprint_compat = true,
    config = { extra = { chips = 65, fallback_chips = 30, race = { r1 = 4, r2 = 0, r3 = 0, rt = 4 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_turf then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_turf
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 65, extra.fallback_chips or 30 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and context.scoring_hand then
            if UmaX.is_first_hand() then
                for _, v in ipairs(context.scoring_hand) do
                    if UmaX.is_turf_or_blossom(v) then
                        return { chips = extra.chips or 65, mult = 6, colour = G.C.UMAX.TRACK }
                    end
                end
                return { chips = 50, mult = 5, colour = G.C.UMAX.TRACK }
            end
            return { chips = 30, mult = 4, colour = G.C.UMAX.TRACK }
        end

        if context.after and context.scoring_hand and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
            local any_enh = false
            for _, v in ipairs(context.scoring_hand) do
                if UmaX.is_enhanced(v) then any_enh = true; break end
            end
            if not any_enh then
                local leftmost = context.scoring_hand[1]
                if leftmost and leftmost.set_ability then
                    leftmost:set_ability("m_uma_turf", nil, true)
                    UmaX.increment_spread(1, context.scoring_hand)
                    return { message = UmaX.safe_localize("uma_spread", "铺草！", "Turf!"), colour = G.C.UMAX.TRACK }
                end
            end
        end
    end,
})

-- 2. Bamboo Memory (j_umax_bamboo) -- R1 / $4
reg_v2_joker({
    key = "bamboo",
    rarity = 1,
    cost = 4,
    pos = p_pos(1),
    blueprint_compat = true,
    config = { extra = { mult = 2, chips = 55, race = { r1 = 8, r2 = 6, r3 = 5, rt = 39 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.mult or 2, extra.chips or 55 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.has_enhancement(context.other_card, "m_uma_dirt") or UmaX.has_enhancement(context.other_card, "m_stone") then
                return { mult = extra.mult or 2 }
            end
        end

        if context.joker_main and context.scoring_hand then
            local has_dirt = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_dirt", true) > 0
            local has_stone = UmaX.count_enhancement_in_list(context.scoring_hand, "m_stone", true) > 0
            if has_dirt and has_stone then
                return { chips = extra.chips or 55 }
            elseif not has_dirt and not has_stone then
                return { chips = 30, mult = 5 }
            end
        end
    end,
})

-- 3. Hishi Akebono (j_umax_akebono) -- R1 / $5
reg_v2_joker({
    key = "akebono",
    rarity = 1,
    cost = 5,
    pos = p_pos(2),
    blueprint_compat = true,
    config = { extra = { chips = 0, chips_gain = 18, race = { r1 = 6, r2 = 4, r3 = 3, rt = 30 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 18, extra.chips or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.before and context.scoring_hand and #context.scoring_hand >= 3 and not context.blueprint and not context.retrigger_joker then
            local has_terrain = false
            for _, v in ipairs(context.scoring_hand) do
                if UmaX.is_terrain_enhanced(v) then has_terrain = true; break end
            end
            if has_terrain then
                extra.chips = (extra.chips or 0) + (extra.chips_gain or 18)
                return { message = localize({ type = "variable", key = "a_chips", vars = { extra.chips_gain or 18 } }), colour = G.C.CHIPS }
            end
        end

        if context.joker_main and (extra.chips or 0) > 0 then
            return { chips = extra.chips }
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.hand and G.hand.cards and UmaX.count_enhancement_in_list(G.hand.cards, "m_stone", false) > 0 then
                local st = UmaX.ensure_state()
                if st then st.next_round_hand_size_bonus = (st.next_round_hand_size_bonus or 0) + 1 end
                return { message = UmaX.safe_localize("umax_hand_size_up", "+1 手牌上限", "+1 Hand Size"), colour = G.C.UMAX.TRACK }
            end
        end
    end,
})

-- 4. Wonder Acute (j_umax_acute) -- R1 / $5
reg_v2_joker({
    key = "acute",
    rarity = 1,
    cost = 5,
    pos = p_pos(3),
    blueprint_compat = true,
    config = { extra = { h_mult = 4, race = { r1 = 13, r2 = 13, r3 = 9, rt = 48 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_uma_dirt then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_uma_dirt
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.h_mult or 8 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card then
            if not context.other_card.debuff and UmaX.has_enhancement(context.other_card, "m_uma_dirt") then
                if extra.umax_awakened then
                    if G and G.GAME then G.GAME.uma_dirt_value = (G.GAME.uma_dirt_value or 0) + 1 end
                    return { mult = extra.h_mult or 4, xmult = 1.10, colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.MULT }
                end
                return { mult = extra.h_mult or 4, colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.MULT }
            end
        end

        if context.discard and not context.blueprint and not context.retrigger_joker then
            if not seen_acute_discard_ctx[context] then
                seen_acute_discard_ctx[context] = true
                local st = UmaX.ensure_state()
                if st then
                    st.acute_discard_counter = (st.acute_discard_counter or 0) + 1
                    if st.acute_discard_counter >= 2 then
                        st.acute_discard_counter = st.acute_discard_counter - 2
                        st.acute_pending_dirt = (st.acute_pending_dirt or 0) + 1
                    end
                end
            end
        end

        if (context.hand_drawn or context.first_hand_drawn) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and (st.acute_pending_dirt or 0) > 0 then
                local list = (type(context.hand_drawn) == "table" and #context.hand_drawn > 0) and context.hand_drawn or (G and G.hand and G.hand.cards) or {}
                for _, c in ipairs(list) do
                    if st.acute_pending_dirt <= 0 then break end
                    if c and UmaX.is_unenhanced(c) and c.set_ability then
                        c:set_ability("m_uma_dirt", nil, true)
                        if type(c.juice_up) == "function" then pcall(c.juice_up, c, 0.3, 0.3) end
                        st.acute_pending_dirt = st.acute_pending_dirt - 1
                    end
                end
            end
        end
    end,
})

-- 5. Hokko Tarumae (j_umax_tarumae) -- R1 / $5
reg_v2_joker({
    key = "tarumae",
    rarity = 1,
    cost = 5,
    pos = p_pos(4),
    blueprint_compat = false,
    config = { extra = { req_triggers = 3, dollars = 4, race = { r1 = 17, r2 = 5, r3 = 6, rt = 39 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local cnt = (st and st.round_dirt_triggers) or 0
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.req_triggers or 3, extra.dollars or 4, cnt } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local dirt_n = UmaX.count_deck_enhancement("m_uma_dirt")
            return { chips = 40 + dirt_n * 10, mult = 6, colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.MONEY }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.blueprint and not context.retrigger_joker then
            if not context.other_card.debuff and UmaX.has_enhancement(context.other_card, "m_uma_dirt") then
                if not seen_tarumae_indiv_ctx[context] then
                    seen_tarumae_indiv_ctx[context] = true
                    local st = UmaX.ensure_state()
                    if st then
                        st.round_dirt_triggers = (st.round_dirt_triggers or 0) + 1
                        local suit = UmaX.get_card_primary_suit(context.other_card)
                        if suit then st.round_dirt_suits[suit] = true end
                    end
                end
            end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if not st then return end
            local chunks = math.floor((st.round_dirt_triggers or 0) / (extra.req_triggers or 3))
            local payout = chunks * (extra.dollars or 4)
            if payout > 0 then UmaX.give_dollars(payout) end

            local suit_count = 0
            for _ in pairs(st.round_dirt_suits or {}) do suit_count = suit_count + 1 end
            local spawned = false
            if suit_count >= 3 then
                spawned = UmaX.spawn_consumable("Tarot", nil, nil, "umax_tarumae") ~= nil
            end
            if payout > 0 or spawned then
                return { message = payout > 0 and ("$" .. tostring(payout)) or localize("k_plus_tarot"), colour = G.C.MONEY }
            end
        end
    end,
})

-- 6. Taiki Shuttle (j_umax_taiki) -- R2 / $7
reg_v2_joker({
    key = "taiki",
    rarity = 2,
    cost = 7,
    pos = p_pos(5),
    blueprint_compat = true,
    config = { extra = { race = { r1 = 11, r2 = 1, r3 = 1, rt = 13 } } },
    loc_vars = function(self, info_queue, card)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = {} }
    end,
    calculate = function(self, card, context)
        if not (card and context) then return end

        local function hand_has_both(sh)
            if type(sh) ~= "table" then return false end
            local has_t, has_d = false, false
            for _, v in ipairs(sh) do
                if UmaX.is_turf_or_blossom(v) then has_t = true end
                if v and not v.debuff and UmaX.has_enhancement(v, "m_uma_dirt") then has_d = true end
            end
            return has_t and has_d
        end

        if context.individual and context.cardarea == G.play and context.other_card and context.scoring_hand then
            if UmaX.is_turf_or_blossom(context.other_card) and hand_has_both(context.scoring_hand) then
                if G and G.GAME then
                    G.GAME.uma_dirt_value = (G.GAME.uma_dirt_value or 0) + 1
                    return { chips = 25, mult = G.GAME.uma_dirt_value + 4, colour = (G.C.UMA and G.C.UMA.DIRT) or G.C.MULT }
                end
            elseif UmaX.is_turf_or_blossom(context.other_card) or UmaX.has_enhancement(context.other_card, "m_uma_dirt") then
                return { chips = 20, mult = 3, colour = (G.C.UMA and G.C.UMA.TURF) or G.C.CHIPS }
            end
        elseif context.joker_main then
            return { chips = 35, mult = 5, colour = G.C.MULT }
        end

        if context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            if hand_has_both(context.scoring_hand) then
                local dirt_cnt = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_dirt", true)
                for i = 1, dirt_cnt do
                    if not UmaX.spread_one_in_hand(context.scoring_hand, "umax_taiki_" .. i) then break end
                end
            end
        end
    end,
})

-- 7. Biko Pegasus (j_umax_biko) -- R2 / $6
reg_v2_joker({
    key = "biko",
    rarity = 2,
    cost = 6,
    pos = p_pos(6),
    blueprint_compat = false,
    config = { extra = { perma_chips = 5, total_triggers = 0, total_chips_given = 0, race = { r1 = 4, r2 = 5, r3 = 3, rt = 27 } } },
    add_to_deck = function(self, card, from_debuff)
        if UmaX.get_global_sb_count then
            UmaX._biko_synced_sb = UmaX.get_global_sb_count()
        end
    end,
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.perma_chips or 5, extra.total_triggers or 0, extra.total_chips_given or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end

        if context.joker_main and UmaX.count_deck_enhancement("m_uma_turf") == 0 and UmaX.count_deck_enhancement("m_uma_blossom") == 0 then
            return { chips = 42, mult = 7, colour = G.C.UMAX.TRACK }
        end

        if context.before and not context.blueprint and not context.retrigger_joker then
            if type(context.scoring_hand) == "table" then
                UmaX._active_scoring_hand = context.scoring_hand
            end
            if UmaX._biko_synced_sb == nil and UmaX.get_global_sb_count then
                UmaX._biko_synced_sb = UmaX.get_global_sb_count()
            end
        end

        if context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            UmaX._active_scoring_hand = context.scoring_hand
            local has_tb = false
            for _, v in ipairs(context.scoring_hand) do
                if UmaX.is_turf_or_blossom(v) then has_tb = true; break end
            end
            local is_straight = (context.poker_hands and next(context.poker_hands["Straight"] or {}) ~= nil)
                or context.scoring_name == "Straight"
                or context.scoring_name == "Straight Flush"
                or context.scoring_name == "Royal Flush"
            if is_straight and has_tb then
                UmaX.spread_one_in_hand(context.scoring_hand, "umax_biko_straight")
            end
            -- Catch any base-mod spread/bloom that occurred before Biko ran (idempotent via UmaX._biko_synced_sb)
            UmaX.sync_biko_from_global_counts(context.scoring_hand)
        end
    end,
})

-- 8. El Condor Pasa (j_umax_condor) -- R3 / $8
reg_v2_joker({
    key = "condor",
    rarity = 3,
    cost = 8,
    pos = p_pos(7),
    blueprint_compat = true,
    config = { extra = { xmult_per = 0.25, race = { r1 = 8, r2 = 3, r3 = 0, rt = 11 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local tb = UmaX.count_deck_enhancement("m_uma_turf") + UmaX.count_deck_enhancement("m_uma_blossom")
        local dm = UmaX.count_deck_enhancement("m_uma_dirt") + UmaX.count_deck_enhancement("m_uma_mossy")
        local lesser = math.min(tb, dm)
        local cur_x = 1 + lesser * (extra.xmult_per or 0.25)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult_per or 0.25, cur_x, tb, dm } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and context.scoring_hand then
            local has_turf = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_turf", true) > 0
            local has_blos = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_blossom", true) > 0
            local has_dirt = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_dirt", true) > 0
            local has_moss = UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_mossy", true) > 0
            local matched = (has_turf and has_dirt) or (has_blos and has_moss)
            if extra.umax_awakened then
                matched = (has_turf or has_blos) and (has_dirt or has_moss)
            end
            if matched then
                local tb = UmaX.count_deck_enhancement("m_uma_turf") + UmaX.count_deck_enhancement("m_uma_blossom")
                local dm = UmaX.count_deck_enhancement("m_uma_dirt") + UmaX.count_deck_enhancement("m_uma_mossy")
                local lesser = math.min(tb, dm)
                if lesser > 0 then
                    return { xmult = 1 + lesser * (extra.xmult_per or 0.25), colour = G.C.UMAX.GOLD_PEARL }
                end
            end
        end

        if extra.umax_awakened and context.after and not context.blueprint and not context.retrigger_joker then
            local tb = UmaX.count_deck_enhancement("m_uma_turf") + UmaX.count_deck_enhancement("m_uma_blossom")
            local dm = UmaX.count_deck_enhancement("m_uma_dirt") + UmaX.count_deck_enhancement("m_uma_mossy")
            local target_enh = (tb <= dm) and "m_uma_turf" or "m_uma_dirt"
            local areas = { context.scoring_hand, G and G.hand and G.hand.cards }
            for _, list in ipairs(areas) do
                if type(list) == "table" then
                    for _, c in ipairs(list) do
                        if c and UmaX.is_unenhanced(c) and c.set_ability then
                            c:set_ability(target_enh, nil, true)
                            if target_enh == "m_uma_turf" then UmaX.increment_spread(1, context.scoring_hand) end
                            return { message = UmaX.safe_localize("umax_condor_balance", "双场平衡！", "Balanced!"), colour = G.C.UMAX.TRACK }
                        end
                    end
                end
            end
        end
    end,
})

-- ============================================================================
-- ARCHETYPE 2: Face / Queen / Glass & Destruction (8 Jokers: 5C / 2U / 1L)
-- ============================================================================

-- 9. Kawakami Princess (j_umax_kawakami) -- R1 / $4
reg_v2_joker({
    key = "kawakami",
    rarity = 1,
    cost = 4,
    pos = p_pos(8),
    blueprint_compat = true,
    config = { extra = { mult = 10, absorbed_mult = 0, odds = 6, race = { r1 = 5, r2 = 2, r3 = 1, rt = 17 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local num, den = UmaX.safe_prob_vars(card, 1, extra.odds or 6, "umax_kawakami")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { (extra.mult or 10) + (extra.absorbed_mult or 0), num, den } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and context.scoring_hand then
            local has_face = false
            for _, v in ipairs(context.scoring_hand) do
                if v and not v.debuff and v.is_face and v:is_face() then has_face = true; break end
            end
            if has_face then
                return { mult = (extra.mult or 10) + (extra.absorbed_mult or 0), colour = G.C.MULT }
            end
        end

        if context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            local faces = 0
            local targets = {}
            for _, v in ipairs(context.scoring_hand) do
                if v and not v.debuff and not v.removed and not v.shattered and not v.destroyed and not v.getting_sliced then
                    if v.is_face and v:is_face() then
                        faces = faces + 1
                    elseif UmaX.is_unenhanced(v) and UmaX.is_number_card(v) then
                        targets[#targets + 1] = v
                    end
                end
            end
            if faces > 0 and #targets > 0 then
                local smashed = {}
                for i = 1, faces do
                    if #targets == 0 then break end
                    if SMODS.pseudorandom_probability(card, "umax_kawakami", 1, extra.odds or 6) then
                        local idx = extra.umax_awakened and #targets or ((#targets > 1 and pseudorandom) and pseudorandom("umax_kawakami_t", 1, #targets) or 1)
                        local victim = table.remove(targets, idx)
                        if victim then
                            smashed[#smashed + 1] = victim
                            if extra.umax_awakened then
                                local rid = UmaX.get_card_rank_id(victim) or 0
                                extra.absorbed_mult = (extra.absorbed_mult or 0) + rid
                            end
                        end
                    end
                end
                if #smashed > 0 then
                    extra.umax_smash_count = (extra.umax_smash_count or 0) + #smashed
                    UmaX.destroy_playing_cards(smashed)
                    return { message = UmaX.safe_localize("umax_princess_punch", "一拳碎牌！", "Smashed!"), colour = G.C.UMAX.PINK }
                end
            end
        end
    end,
})

-- 10. King Halo (j_umax_kinghalo) -- R1 / $5
reg_v2_joker({
    key = "kinghalo",
    rarity = 1,
    cost = 5,
    pos = p_pos(9),
    blueprint_compat = true,
    config = { extra = { k_chips = 45, face_mult = 8, race = { r1 = 6, r2 = 4, r3 = 3, rt = 27 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.k_chips or 45, extra.face_mult or 8 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        local function hand_has_queen()
            if not (G and G.hand and G.hand.cards) then return false end
            for _, c in ipairs(G.hand.cards) do
                if c and not c.debuff and UmaX.get_card_rank_id(c) == 12 then return true end
            end
            return false
        end
        local function scoring_has_king(sh)
            if type(sh) ~= "table" then return false end
            for _, c in ipairs(sh) do
                if c and not c.debuff and UmaX.get_card_rank_id(c) == 13 then return true end
            end
            return false
        end

        if context.setting_blind and not context.blueprint then
            extra._round_first_k_spawned = false
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local id = UmaX.get_card_rank_id(context.other_card)
            local is_face = context.other_card.is_face and context.other_card:is_face()
            local has_q = hand_has_queen()
            local res = {}
            if id == 13 then
                res.chips = (extra.k_chips or 45) + 10
                res.mult = 6
                if extra.umax_awakened and not extra._round_first_k_spawned and not context.blueprint and not context.retrigger_joker then
                    extra._round_first_k_spawned = true
                    UmaX.create_playing_card_in_deck("H", "Q", "c_base", G and G.deck)
                end
            elseif is_face then
                res.chips = 25
                res.mult = 4
            end
            if is_face and has_q then
                res.mult = (res.mult or 0) + (extra.face_mult or 8)
            end
            if next(res) then return res end
        end

        -- Awakened: scoring K and held Q retrigger each other 1 time
        if extra.umax_awakened and context.repetition and context.other_card and not context.other_card.debuff then
            local id = UmaX.get_card_rank_id(context.other_card)
            if context.cardarea == G.play and id == 13 and hand_has_queen() then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
            if context.cardarea == G.hand and not context.end_of_round and id == 12 and scoring_has_king(context.scoring_hand) then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        end
    end,
})

-- 11. Aston Machan (j_umax_machan) -- R1 / $5
reg_v2_joker({
    key = "machan",
    rarity = 1,
    cost = 5,
    pos = p_pos(10),
    blueprint_compat = true,
    config = {
        extra = {
            chips = 0,
            mult = 0,
            chips_gain = 12,
            mult_gain = 3,
            xmult = 1,
            destroyed_ranks = {},
            distinct_count = 0,
            race = { r1 = 5, r2 = 2, r3 = 0, rt = 11 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                extra.chips_gain or 12,
                extra.mult_gain or 3,
                extra.chips or 0,
                extra.mult or 0,
                extra.distinct_count or 0,
            },
        }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if type(extra.destroyed_ranks) ~= "table" then extra.destroyed_ranks = {} end

        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            local gained = false
            for _, rc in ipairs(context.removed) do
                local rid = UmaX.get_card_rank_id(rc)
                if rid then
                    local rkey = "r" .. tostring(rid)
                    if not extra.destroyed_ranks[rkey] then
                        extra.destroyed_ranks[rkey] = true
                        extra.distinct_count = (extra.distinct_count or 0) + 1
                        extra.chips = (extra.chips or 0) + (extra.chips_gain or 12)
                        extra.mult = (extra.mult or 0) + (extra.mult_gain or 3)
                        gained = true
                    end
                end
                if extra.umax_awakened then
                    extra.xmult = (extra.xmult or 1) + 0.15
                    gained = true
                end
            end
            if gained then
                return { message = localize("k_upgrade_ex"), colour = G.C.UMAX.PINK }
            end
        end

        -- Awakened: if a scored card is the last copy of its rank in the deck, X2 Mult
        if extra.umax_awakened and context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local rid = UmaX.get_card_rank_id(context.other_card)
            if rid and G and G.playing_cards then
                local copies = 0
                for _, pc in ipairs(G.playing_cards) do
                    if pc and UmaX.get_card_rank_id(pc) == rid then copies = copies + 1 end
                end
                if copies == 1 then
                    return { xmult = 2, colour = G.C.UMAX.AWAKE }
                end
            end
        end

        if context.joker_main then
            local res = {}
            if (extra.chips or 0) > 0 then res.chips = extra.chips end
            if (extra.mult or 0) > 0 then res.mult = extra.mult end
            if extra.umax_awakened and (extra.xmult or 1) > 1 then res.xmult = extra.xmult end
            if next(res) then return res end
        end
    end,
})

-- 12. Biwa Hayahide (j_umax_biwa) -- R1 / $5
reg_v2_joker({
    key = "biwa",
    rarity = 1,
    cost = 5,
    pos = p_pos(11),
    blueprint_compat = true,
    config = { extra = { chips = 25, mult = 5, race = { r1 = 10, r2 = 5, r3 = 0, rt = 16 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 25, extra.mult or 5 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        local function is_balanced_hand()
            if not (G and G.hand and G.hand.cards) then return false end
            local faces, nums = 0, 0
            for _, c in ipairs(G.hand.cards) do
                if c and not c.debuff then
                    if c.is_face and c:is_face() then faces = faces + 1
                    elseif UmaX.is_number_card(c) then nums = nums + 1 end
                end
            end
            return faces > 0 and faces == nums
        end

        if context.before and not context.blueprint and not context.retrigger_joker then
            extra._balanced = is_balanced_hand()
            if extra._balanced then
                if G and G.FUNCS and G.FUNCS.draw_from_deck_to_hand then
                    G.FUNCS.draw_from_deck_to_hand(1)
                elseif G and G.deck and G.deck.cards and #G.deck.cards > 0 and G.hand then
                    local drawn = table.remove(G.deck.cards, 1)
                    if drawn then G.hand:emplace(drawn) end
                end
            end
        end

        if context.joker_main then
            local mult_factor = (extra._balanced or is_balanced_hand()) and 2 or 1
            return {
                chips = (extra.chips or 25) * mult_factor,
                mult = (extra.mult or 5) * mult_factor,
            }
        end
    end,
})

-- 13. Sweep Tosho (j_umax_sweep) -- R1 / $5
reg_v2_joker({
    key = "sweep",
    rarity = 1,
    cost = 5,
    pos = p_pos(12),
    blueprint_compat = true,
    config = { extra = { odds = 3, dollars = 2, race = { r1 = 8, r2 = 4, r3 = 1, rt = 24 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local num, den = UmaX.safe_prob_vars(card, 1, extra.odds or 3, "umax_sweep")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { num, den, extra.dollars or 2 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            return { chips = 30, mult = 5, colour = G.C.UMAX.END }
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.has_enhancement(context.other_card, "m_glass")
                and SMODS.pseudorandom_probability(card, "umax_sweep_glass", 1, extra.odds or 3)
            then
                if UmaX.spawn_consumable("Tarot", nil, nil, "umax_sweep") then
                    return { message = localize("k_plus_tarot"), colour = G.C.UMAX.END }
                end
            end
        end

        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            local spawned = false
            for _ = 1, #context.removed do
                if SMODS.pseudorandom_probability(card, "umax_sweep_dest", 1, extra.odds or 3) then
                    if UmaX.spawn_consumable("Tarot", nil, nil, "umax_sweep_d") then spawned = true end
                end
            end
            if spawned then return { message = localize("k_plus_tarot"), colour = G.C.UMAX.END } end
        end

        if context.using_consumeable and context.consumeable and not context.blueprint and not context.retrigger_joker then
            local set_name = context.consumeable.ability and context.consumeable.ability.set
            if set_name == "Tarot" and G and G.hand and G.hand.highlighted then
                for _, hc in ipairs(G.hand.highlighted) do
                    if hc and hc.is_face and hc:is_face() then
                        UmaX.give_dollars(extra.dollars or 2)
                        return { message = "$" .. tostring(extra.dollars or 2), colour = G.C.MONEY }
                    end
                end
            end
        end
    end,
})

-- 14. Fine Motion (j_umax_fine) -- R2 / $7
reg_v2_joker({
    key = "fine",
    rarity = 2,
    cost = 7,
    pos = p_pos(13),
    blueprint_compat = true,
    config = { extra = { dollars_per = 3, xmult = 1.45, race = { r1 = 8, r2 = 2, r3 = 0, rt = 15 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local armed = st and st.fine_low_cash_armed
        local state_txt = armed and UmaX.loc_text("已激活", "Active") or UmaX.loc_text("未激活", "Inactive")
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.dollars_per or 3, extra.xmult or 1.45, state_txt } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local st = UmaX.ensure_state()
            if not (st and st.fine_low_cash_armed) then
                return { chips = 30, mult = 5, colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local st = UmaX.ensure_state()
            local id = UmaX.get_card_rank_id(context.other_card)
            if id == 12 or id == 13 then
                if st and st.fine_low_cash_armed then
                    return { chips = 20, mult = 3, xmult = extra.xmult or 1.45, colour = G.C.UMAX.GOLD_PEARL }
                end
                return { chips = 20, mult = 3, colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local qk = 0
            if G and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    local id = UmaX.get_card_rank_id(hc)
                    if id == 12 or id == 13 then qk = qk + 1 end
                end
            end
            local st = UmaX.ensure_state()
            if st then st.fine_low_cash_armed = false end
            if qk > 0 then
                local pay = qk * (extra.dollars_per or 3)
                UmaX.give_dollars(pay)
                return { message = "$" .. tostring(pay), colour = G.C.MONEY }
            end
        end
    end,
})

-- 15. Sirius Symboli (j_umax_sirius) -- R2 / $7
reg_v2_joker({
    key = "sirius",
    rarity = 2,
    cost = 7,
    pos = p_pos(14),
    blueprint_compat = true,
    config = { extra = { xmult = 1.75, race = { r1 = 4, r2 = 4, r3 = 1, rt = 26 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.75 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        local hand_list = context.full_hand or context.scoring_hand
        if context.joker_main and hand_list and #hand_list == 3 then
            return { xmult = extra.xmult or 1.75, colour = G.C.UMAX.CRIMSON }
        end

        if context.after and hand_list and #hand_list == 3 and not context.blueprint and not context.retrigger_joker then
            local c1, c2, c3 = hand_list[1], hand_list[2], hand_list[3]
            if c1 and c2 and c3 and not c3.removed and not c3.shattered and not c3.destroyed and not c3.getting_sliced then
                local val = (c3.get_chip_bonus and c3:get_chip_bonus()) or (c3.base and c3.base.nominal) or 0
                local half = math.floor(val / 2)
                if half > 0 then
                    c1.ability = c1.ability or {}
                    c2.ability = c2.ability or {}
                    c1.ability.perma_bonus = (c1.ability.perma_bonus or 0) + half
                    c2.ability.perma_bonus = (c2.ability.perma_bonus or 0) + half
                    if type(c1.juice_up) == "function" then pcall(c1.juice_up, c1, 0.3, 0.3) end
                    if type(c2.juice_up) == "function" then pcall(c2.juice_up, c2, 0.3, 0.3) end
                end
                UmaX.destroy_playing_cards({ c3 })
                return { message = UmaX.safe_localize("umax_sirius_sacrifice", "星蚀献祭！", "Sacrificed!"), colour = G.C.UMAX.CRIMSON }
            end
        end
    end,
})

-- 16. Mejiro Ramonu (j_umax_ramonu) -- LEGENDARY R4 / $20
-- Glass shatter converts to UNENHANCED Queen of Hearts (returns to G.hand, no infinite shatter loop!)
-- Still notifies shatter listeners (Curren Chan / Red Desire / Sweep Tosho). All Q score X1.5.
local ramonu_pending_unprotect = setmetatable({}, { __mode = "k" })

function UmaX.flush_ramonu_protection()
    for c in pairs(ramonu_pending_unprotect) do
        if type(c) == "table" then
            c._umax_ramonu_protected = nil
        end
        ramonu_pending_unprotect[c] = nil
    end
end

function UmaX.try_ramonu_transform(target_card)
    if not target_card or UmaX._ramonu_reentry then return false end
    if not UmaX.has_owned_joker("j_umax_ramonu", false) then return false end
    if not (target_card.glass_trigger or target_card.shattered or UmaX.has_enhancement(target_card, "m_glass")) then
        return false
    end
    UmaX._ramonu_reentry = true
    local ok, err = pcall(function()
        -- Mark protected BEFORE firing remove_playing_cards so Bloodline V3 does not double-clone!
        target_card._umax_ramonu_protected = true
        ramonu_pending_unprotect[target_card] = true
        -- 1. Fire shatter listeners (Curren Chan, Red Desire, Sweep Tosho, Aston Machan) BEFORE stripping glass_trigger
        target_card.glass_trigger = true
        if SMODS and SMODS.calculate_context then
            SMODS.calculate_context({ remove_playing_cards = true, removed = { target_card } })
        end
        -- 2. Transform into UNENHANCED Queen of Hearts (strictly c_base, preventing infinite glass shatter!)
        -- Protect against Steamodded's subsequent SMODS.destroy_cards(cards_destroyed) pass in evaluate_play!
        target_card.glass_trigger = nil
        target_card.shattered = nil
        target_card.destroyed = nil
        target_card.getting_sliced = nil
        target_card.removed = nil
        if target_card.set_ability then
            target_card:set_ability("c_base", nil, true)
        end
        if target_card.set_base and G and G.P_CARDS and G.P_CARDS.H_Q then
            target_card:set_base(G.P_CARDS.H_Q)
        elseif target_card.base then
            target_card.base.id = 12
            target_card.base.value = "Queen"
            target_card.base.suit = "Hearts"
            target_card.base.nominal = 10
        end
        -- 3. Ensure card stays in G.playing_cards and returns immediately to G.hand
        if G and G.playing_cards then
            local in_deck = false
            for _, pc in ipairs(G.playing_cards) do
                if pc == target_card then in_deck = true; break end
            end
            if not in_deck then table.insert(G.playing_cards, target_card) end
        end
        if target_card.area and target_card.area ~= G.hand and target_card.area.remove_card then
            target_card.area:remove_card(target_card)
        end
        if G and G.hand and target_card.area ~= G.hand then
            G.hand:emplace(target_card)
        end
        if G and G.E_MANAGER and Event then
            G.E_MANAGER:add_event(Event({
                func = function()
                    target_card._umax_ramonu_protected = nil
                    ramonu_pending_unprotect[target_card] = nil
                    return true
                end,
            }))
        end
    end)
    UmaX._ramonu_reentry = false
    if not ok then error(err) end
    return true
end

if SMODS and SMODS.destroy_cards and not UmaX._ramonu_destroy_hooked then
    UmaX._ramonu_destroy_hooked = true
    local prev_destroy_cards = SMODS.destroy_cards
    function SMODS.destroy_cards(cards, ...)
        if not UmaX._ramonu_reentry and cards ~= nil then
            local is_single_card = (type(cards) == "table")
                and (cards.config ~= nil or cards.ability ~= nil or cards.base ~= nil or type(cards.remove) == "function")
            if not is_single_card and (type(cards) ~= "table" or #cards == 0) then
                return
            end
            local list = is_single_card and { cards } or cards
            local remaining = {}
            local ramonus = UmaX.find_owned_jokers and UmaX.find_owned_jokers("j_umax_ramonu", false) or {}
            local has_ramonu = #ramonus > 0
            for _, c in ipairs(list) do
                if c and c._umax_ramonu_protected then
                    -- Already saved & transformed during context.destroy_card; skip dissolution!
                    c._umax_ramonu_protected = nil
                    ramonu_pending_unprotect[c] = nil
                elseif c and has_ramonu and (c.glass_trigger or c.shattered) and UmaX.has_enhancement(c, "m_glass") then
                    if UmaX.try_ramonu_transform(c) and ramonus[1] and SMODS and SMODS.calculate_effect then
                        pcall(SMODS.calculate_effect, {
                            message = UmaX.safe_localize("umax_ramonu_rebirth", "红桃Q重生！", "Heart Q Rebirth!"),
                            colour = G.C.UMAX.PINK,
                        }, ramonus[1])
                    end
                    c._umax_ramonu_protected = nil
                    ramonu_pending_unprotect[c] = nil
                else
                    remaining[#remaining + 1] = c
                end
            end
            if #remaining == 0 then return end
            return prev_destroy_cards(remaining, ...)
        end
        return prev_destroy_cards(cards, ...)
    end
end

reg_v2_joker({
    key = "ramonu",
    rarity = 4,
    cost = 20,
    pos = p_pos(15),
    blueprint_compat = true,
    config = { extra = { xmult = 1.75, race = { r1 = 9, r2 = 0, r3 = 0, rt = 12 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_glass then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.75 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.get_card_rank_id(context.other_card) == 12 then
                return { chips = 30, xmult = extra.xmult or 1.75, colour = G.C.UMAX.PINK }
            elseif UmaX.card_matches_suit(context.other_card, "Hearts") then
                return { chips = 30, colour = G.C.UMAX.PINK }
            end
        end

        if context.destroy_card and (context.destroy_card.glass_trigger or context.destroy_card.shattered) and UmaX.has_enhancement(context.destroy_card, "m_glass")
            and not context.blueprint and not context.retrigger_joker
        then
            if UmaX.try_ramonu_transform(context.destroy_card) then
                return {
                    remove = false,
                    message = UmaX.safe_localize("umax_ramonu_rebirth", "红桃Q重生！", "Heart Q Rebirth!"),
                    colour = G.C.UMAX.PINK,
                }
            end
        end
    end,
})

-- ============================================================================
-- ARCHETYPE 3: Hands / Discard / Score-Control Rhythm (8 Jokers: 5C / 2U / 1L)
-- ============================================================================

-- 17. Ines Fujin (j_umax_ines) -- R1 / $4
reg_v2_joker({
    key = "ines",
    rarity = 1,
    cost = 4,
    pos = p_pos(16),
    blueprint_compat = true,
    config = { extra = { chips = 45, mult = 6, dollars = 4, race = { r1 = 4, r2 = 3, r3 = 0, rt = 8 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 45, extra.mult or 6, extra.umax_awakened and 6 or (extra.dollars or 4) } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and extra.umax_awakened and not context.blueprint and not context.retrigger_joker then
            if G and G.hand and G.hand.change_size then
                local st = UmaX.ensure_state()
                G.hand:change_size(1)
                if st then st.applied_round_hand_size_bonus = (st.applied_round_hand_size_bonus or 0) + 1 end
            end
        end

        if context.joker_main then
            if UmaX.is_first_hand() then
                return { chips = extra.chips or 45, mult = extra.mult or 6 }
            elseif extra.umax_awakened then
                local st = UmaX.ensure_state()
                local played = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_played) or 0
                if st and st.round_ines_second_hand_boost and played == 1 then
                    return { xmult = 2.5, colour = G.C.UMAX.AWAKE }
                end
            end
        end

        if context.after and UmaX.was_hand_first() and not context.blueprint and not context.retrigger_joker then
            local _, projected, _, _ = UmaX.evaluate_hand_outcome(context)
            local bchips = (G and G.GAME and G.GAME.blind and G.GAME.blind.chips) or 0
            if bchips > 0 and projected >= bchips * 0.5 and projected < bchips then
                local pay = extra.umax_awakened and 6 or (extra.dollars or 4)
                UmaX.give_dollars(pay)
                local st = UmaX.ensure_state()
                if extra.umax_awakened and st then st.round_ines_second_hand_boost = true end
                extra.umax_ines_hits = (extra.umax_ines_hits or 0) + 1
                return { message = "$" .. tostring(pay), colour = G.C.MONEY }
            end
        end
    end,
})

-- 18. Katsuragi Ace (j_umax_katsuragi) -- R1 / $4
reg_v2_joker({
    key = "katsuragi",
    rarity = 1,
    cost = 4,
    pos = p_pos(17),
    blueprint_compat = true,
    config = { extra = { chips_per = 15, mult_per = 3, race = { r1 = 10, r2 = 4, r3 = 1, rt = 22 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_per or 15, extra.mult_per or 3 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            if UmaX.is_first_hand() then
                local hl = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left) or 0
                if hl > 0 then
                    local c = hl * (extra.chips_per or 15)
                    local m = hl * (extra.mult_per or 3)
                    if UmaX.has_discarded_this_round() then
                        c = math.floor(c / 2)
                        m = math.floor(m / 2)
                    end
                    return { chips = c, mult = m }
                end
            end
            return { chips = 30, mult = 5 }
        end
    end,
})

-- 19. Winning Ticket (j_umax_ticket) -- R1 / $4
reg_v2_joker({
    key = "ticket",
    rarity = 1,
    cost = 4,
    pos = p_pos(18),
    blueprint_compat = true,
    config = { extra = { round_mult = 0, mult_per = 3, zero_chips = 40, perma_chips = 0, race = { r1 = 6, r2 = 3, r3 = 3, rt = 14 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.mult_per or 3, extra.zero_chips or 40, extra.round_mult or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint then
            extra.round_mult = 0
        end

        if context.pre_discard and not context.blueprint and not context.retrigger_joker then
            extra.round_mult = (extra.round_mult or 0) + (extra.mult_per or 3)
            if extra.umax_awakened then
                extra.perma_chips = (extra.perma_chips or 0) + 4
            end
            return { message = localize({ type = "variable", key = "a_mult", vars = { extra.mult_per or 3 } }), colour = G.C.MULT }
        end

        if context.joker_main then
            local res = {}
            local d_left = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.discards_left) or 0
            local c = (extra.perma_chips or 0) + (d_left == 0 and (extra.zero_chips or 40) or 0)
            if c > 0 then res.chips = c end
            if (extra.round_mult or 0) > 0 then res.mult = extra.round_mult end
            if extra.umax_awakened and d_left == 0 then res.xmult = 1.5 end
            if next(res) then return res end
        end
    end,
})

-- 20. Ikuno Dictus (j_umax_ikuno) -- R1 / $5
reg_v2_joker({
    key = "ikuno",
    rarity = 1,
    cost = 5,
    pos = p_pos(19),
    blueprint_compat = true,
    config = { extra = { chips = 0, chips_gain = 15, dollars = 3, race = { r1 = 9, r2 = 8, r3 = 8, rt = 51 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 15, extra.dollars or 3, extra.chips or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and (extra.chips or 0) > 0 then
            return { chips = extra.chips }
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local used = UmaX.get_round_hands_used()
            local left = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left) or 0
            if used >= 2 and left >= 1 then
                extra.chips = (extra.chips or 0) + (extra.chips_gain or 15)
                UmaX.give_dollars(extra.dollars or 3)
                return { message = localize("k_upgrade_ex"), colour = G.C.CHIPS }
            end
        end
    end,
})

-- 21. Mejiro Ryan (j_umax_ryan) -- R1 / $5
reg_v2_joker({
    key = "ryan",
    rarity = 1,
    cost = 5,
    pos = p_pos(20),
    blueprint_compat = true,
    config = { extra = { mult = 0, mult_gain = 1, boost_pct = 15, race = { r1 = 7, r2 = 3, r3 = 4, rt = 19 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.mult_gain or 1, extra.boost_pct or 15, extra.mult or 0 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and (extra.mult or 0) > 0 then
            local played = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_played) or 0
            local eff_mult = math.floor((extra.mult or 0) * (1 + 0.15 * played) + 0.5)
            return { mult = eff_mult }
        end

        if context.after and context.scoring_hand and #context.scoring_hand >= 4 and not context.blueprint and not context.retrigger_joker then
            if UmaX.did_hand_fail_blind(context) then
                extra.mult = (extra.mult or 0) + (extra.mult_gain or 1)
                return { message = localize({ type = "variable", key = "a_mult", vars = { extra.mult_gain or 1 } }), colour = G.C.MULT }
            end
        end
    end,
})

-- 22. Admire Vega (j_umax_ayabe) -- R2 / $7
reg_v2_joker({
    key = "ayabe",
    rarity = 2,
    cost = 7,
    pos = p_pos(21),
    blueprint_compat = true,
    config = { extra = { xmult = 1.75, last_xmult = 3, race = { r1 = 4, r2 = 1, r3 = 0, rt = 8 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local last_n = (st and st.round_last_play_count) and tostring(st.round_last_play_count) or "-"
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.75, extra.last_xmult or 3, last_n } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main and not UmaX.is_first_hand() then
            local st = UmaX.ensure_state()
            local cur_n = (context.full_hand and #context.full_hand) or (context.scoring_hand and #context.scoring_hand) or 0
            if st and st.round_last_play_count and cur_n == st.round_last_play_count then
                local xm = UmaX.is_last_hand() and (extra.last_xmult or 3) or (extra.xmult or 1.75)
                return { xmult = xm, colour = G.C.UMAX.END }
            end
        end
    end,
})

-- 23. Rice Shower (j_umax_rice) -- R2 / $7
reg_v2_joker({
    key = "rice",
    rarity = 2,
    cost = 7,
    pos = p_pos(22),
    blueprint_compat = true,
    config = { extra = { reduce_pct = 15, xmult = 1.2, race = { r1 = 6, r2 = 4, r3 = 3, rt = 25 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local pct = extra.umax_awakened and 25 or (extra.reduce_pct or 15)
        local xm = extra.umax_awakened and 1.3 or (extra.xmult or 1.2)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { pct, xm } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local st = UmaX.ensure_state()

        local function apply_blind_cut()
            if extra._cut_applied_this_blind then return end
            if not (G and G.GAME and G.GAME.blind and (G.GAME.blind.chips or 0) > 0) then return end
            extra._cut_applied_this_blind = true
            local pct = extra.umax_awakened and 0.25 or ((extra.reduce_pct or 15) / 100)
            G.GAME.blind.chips = math.max(1, math.floor(G.GAME.blind.chips * (1 - pct)))
            if number_format then G.GAME.blind.chip_text = number_format(G.GAME.blind.chips) end
        end

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra._cut_applied_this_blind = false
            if st and st.rice_self_debuff_next and not extra.umax_awakened then
                st.rice_self_debuff_next = false
                if SMODS and SMODS.debuff_card then SMODS.debuff_card(card, true, "umax_rice_penalty") end
                return { message = localize("k_debuffed"), colour = G.C.RED }
            else
                if SMODS and SMODS.debuff_card then SMODS.debuff_card(card, false, "umax_rice_penalty") end
            end
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                apply_blind_cut()
            end
        end

        if context.before and UmaX.is_last_hand() and not context.blueprint and not context.retrigger_joker then
            apply_blind_cut()
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            if is_boss or UmaX.is_last_hand() then
                local xm = extra.umax_awakened and 1.3 or (extra.xmult or 1.2)
                return { xmult = xm, colour = G.C.UMAX.END }
            end
        end

        if context.after and not context.blueprint and not context.retrigger_joker then
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            if not is_boss and UmaX.was_hand_first() and UmaX.did_hand_beat_blind(context) and not extra.umax_awakened then
                if st then st.rice_self_debuff_next = true end
            end
        end
    end,
})

-- 24. Kitasan Black (j_umax_kitasan) -- LEGENDARY R4 / $20
-- Cross-round 3-beat Festival Rhythm: every Play or Discard advances beat (1->2->3).
-- On 3rd beat: Play -> retrigger all scoring cards + X2 Mult; Discard -> random consumable + $5.
reg_v2_joker({
    key = "kitasan",
    rarity = 4,
    cost = 20,
    pos = p_pos(23),
    blueprint_compat = true,
    config = { extra = { base_xmult = 1.25, xmult = 2.5, dollars = 6, race = { r1 = 12, r2 = 2, r3 = 4, rt = 20 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local beat = (st and st.kitasan_beat) or 0
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.base_xmult or 1.25, extra.xmult or 2.5, extra.dollars or 6, beat } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local st = UmaX.ensure_state()
        if not st then return end

        if context.before and not context.blueprint and not context.retrigger_joker then
            if not seen_kitasan_before_ctx[context] then
                seen_kitasan_before_ctx[context] = true
                st.kitasan_beat = (st.kitasan_beat or 0) + 1
                if st.kitasan_beat >= 3 then
                    st.kitasan_beat = 0
                    st._kitasan_climax_play = true
                else
                    st._kitasan_climax_play = false
                end
            end
            extra._climax_play = st._kitasan_climax_play and true or false
        end

        if context.pre_discard and not context.blueprint and not context.retrigger_joker then
            if not seen_kitasan_discard_ctx[context] then
                seen_kitasan_discard_ctx[context] = true
                st.kitasan_beat = (st.kitasan_beat or 0) + 1
                if st.kitasan_beat >= 3 then
                    st.kitasan_beat = 0
                    st._kitasan_climax_discard = true
                else
                    st._kitasan_climax_discard = false
                end
            end
            if st._kitasan_climax_discard then
                UmaX.give_dollars(extra.dollars or 6)
                local sets = { "Tarot", "Planet" }
                local pick = pseudorandom and pseudorandom("umax_kitasan_cons", 1, 2) or 1
                UmaX.spawn_consumable(sets[pick], nil, nil, "umax_kitasan")
                return { message = UmaX.safe_localize("umax_festival_climax", "祭典高潮！", "Festival Climax!"), colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if extra._climax_play then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        end

        if context.joker_main then
            if extra._climax_play then
                return { xmult = extra.xmult or 2.5, colour = G.C.UMAX.GOLD_PEARL }
            else
                return { xmult = extra.base_xmult or 1.25, colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if context.after and not context.blueprint and not context.retrigger_joker then
            extra._climax_play = false
        end
    end,
})

-- ============================================================================
-- ARCHETYPE 4: Suit / Special Hand / Layout & Deck Puzzle (9 Jokers: 5C/3U/1R)
-- ============================================================================

-- 25. Air Shakur (j_umax_shakur) -- R1 / $4
reg_v2_joker({
    key = "shakur",
    rarity = 1,
    cost = 4,
    pos = p_pos(24),
    blueprint_compat = true,
    config = { extra = { chips = 65, mult = 10, race = { r1 = 4, r2 = 5, r3 = 2, rt = 20 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 65, extra.mult or 10 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main and context.scoring_hand and #context.scoring_hand >= 3 then
            local alternating = true
            local prev_suit = nil
            for _, c in ipairs(context.scoring_hand) do
                local s = UmaX.get_card_primary_suit(c)
                if not s or (prev_suit and s == prev_suit) then
                    alternating = false
                    break
                end
                prev_suit = s
            end
            if alternating then
                return { chips = extra.chips or 65, mult = extra.mult or 10 }
            end
        end
    end,
})

-- 26. Hishi Miracle (j_umax_miracle) -- R1 / $4
UmaX.register_prob_listener("hishi_miracle_lucky", function(hit, trigger_obj, seed, identifier)
    if hit then return end
    local id_str = tostring(identifier or seed or "")
    local is_lucky = (string.find(id_str, "lucky", 1, true) ~= nil)
        or (trigger_obj and UmaX.has_enhancement(trigger_obj, "m_lucky"))
    if not is_lucky then return end
    local miracles = UmaX.find_owned_jokers("j_umax_miracle", false)
    if #miracles == 0 then return end
    local st = UmaX.ensure_state()
    if st then st.round_lucky_misses = (st.round_lucky_misses or 0) + 1 end
    for _, m in ipairs(miracles) do
        local ex = m.ability and m.ability.extra
        UmaX.give_dollars((ex and ex.miss_dollars) or 3)
        if ex and ex.umax_awakened and st then
            st.round_miracle_xmult_bonus = (st.round_miracle_xmult_bonus or 0) + 1
        end
    end
end)

reg_v2_joker({
    key = "miracle",
    rarity = 1,
    cost = 4,
    pos = p_pos(25),
    blueprint_compat = true,
    config = { extra = { mult = 15, miss_dollars = 3, race = { r1 = 6, r2 = 3, r3 = 3, rt = 16 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.mult or 15, extra.miss_dollars or 3 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local st = UmaX.ensure_state()

        if context.joker_main and context.scoring_hand then
            local has_lucky = UmaX.count_enhancement_in_list(context.scoring_hand, "m_lucky", true) > 0
            local is_two_pair = context.scoring_name == "Two Pair" or context.scoring_name == "uma_perfect_pair"
            if has_lucky or is_two_pair then
                return { mult = extra.mult or 15, xmult = 1.25 }
            end
        end

        if context.after and extra._miracle_used_this_hand and not context.blueprint and not context.retrigger_joker then
            extra._miracle_used_this_hand = false
            if st then st.round_miracle_first_used = true end
        end

        if extra.umax_awakened and context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if st and (st.round_miracle_xmult_bonus or 0) > 0 then
                return { xmult = 1.25 ^ st.round_miracle_xmult_bonus, colour = G.C.UMAX.AWAKE }
            end
        end
    end,
})

-- 27. Mejiro Palmer (j_umax_palmer) -- R1 / $5
reg_v2_joker({
    key = "palmer",
    rarity = 1,
    cost = 5,
    pos = p_pos(26),
    blueprint_compat = true,
    config = { extra = { chips = 18, race = { r1 = 9, r2 = 4, r3 = 3, rt = 38 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 18 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint then
            extra._flush_suit = nil
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.card_matches_suit(context.other_card, "Hearts") or UmaX.card_matches_suit(context.other_card, "Diamonds") then
                return { chips = 25, mult = 4 }
            end
        end
        if context.joker_main and context.scoring_name == "Flush" and context.scoring_hand and #context.scoring_hand >= 4 then
            if UmaX.card_matches_suit(context.scoring_hand[1], "Hearts") or UmaX.card_matches_suit(context.scoring_hand[1], "Diamonds") then
                return { xmult = 1.6, colour = G.C.UMAX.PINK }
            end
        end

        if context.before and context.scoring_hand and #context.scoring_hand >= 4 and not context.blueprint and not context.retrigger_joker then
            local is_flush = (context.scoring_name == "Flush" or context.scoring_name == "Straight Flush" or context.scoring_name == "Flush House" or context.scoring_name == "Flush Five")
            if is_flush then
                local first_suit = UmaX.get_card_primary_suit(context.scoring_hand[1])
                local pure = first_suit ~= nil
                if pure then
                    for _, c in ipairs(context.scoring_hand) do
                        if UmaX.get_card_primary_suit(c) ~= first_suit then pure = false; break end
                    end
                end
                if pure then extra._flush_suit = first_suit end
            end
        end

        if UmaX.is_end_of_round_main(context) and extra._flush_suit and not context.blueprint and not context.retrigger_joker then
            local target_suit = extra._flush_suit
            extra._flush_suit = nil
            local suit_char = string.sub(target_suit, 1, 1)
            local pool = (G and G.discard and G.discard.cards and #G.discard.cards > 0) and G.discard.cards or (G and G.playing_cards) or {}
            for _, c in ipairs(pool) do
                if c and UmaX.get_card_primary_suit(c) and UmaX.get_card_primary_suit(c) ~= target_suit then
                    if c.base then
                        local rchar = c.base.value == "10" and "T" or string.sub(tostring(c.base.value), 1, 1)
                        local pcard = G and G.P_CARDS and G.P_CARDS[suit_char .. "_" .. rchar]
                        if pcard and c.set_base then c:set_base(pcard)
                        else c.base.suit = target_suit end
                        return { message = UmaX.safe_localize("umax_suit_purify", "同色纯化！", "Purified!"), colour = G.C.UMAX.PINK }
                    end
                end
            end
        end
    end,
})

-- 28. Cheval Grand (j_umax_cheval) -- R1 / $5
reg_v2_joker({
    key = "cheval",
    rarity = 1,
    cost = 5,
    pos = p_pos(27),
    blueprint_compat = true,
    config = { extra = { mult = 6, chips = 20, race = { r1 = 8, r2 = 7, r3 = 7, rt = 33 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.mult or 6, extra.chips or 20 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        if context.joker_main and type(context.scoring_hand) == "table" then
            local has_sp = false
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.card_matches_suit(c, "Spades") then has_sp = true; break end
            end
            if not has_sp then return { chips = 25, mult = 4, colour = G.C.SPADES } end
        end

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.card_matches_suit(context.other_card, "Spades") then
                local st = UmaX.ensure_state()
                local res = { mult = extra.mult or 6 }
                if st and st.round_warm_discarded then
                    res.chips = extra.chips or 20
                end
                return res
            end
        end
    end,
})

-- 29. Verxina (j_umax_verxina) -- R1 / $5
reg_v2_joker({
    key = "verxina",
    rarity = 1,
    cost = 5,
    pos = p_pos(28),
    blueprint_compat = true,
    config = { extra = { chips = 60, mult = 10, race = { r1 = 5, r2 = 5, r3 = 1, rt = 21 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips or 60, extra.mult or 10 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main and context.scoring_name then
            local rank, tied_1_2 = UmaX.get_hand_play_rank(context.scoring_name)
            if extra.umax_awakened then
                if rank == 1 or rank == 2 then
                    local res = { chips = math.floor((extra.chips or 60) * 1.5), mult = math.floor((extra.mult or 10) * 1.5) }
                    if tied_1_2 then res.xmult = 1.40 end
                    return res
                end
            else
                if rank == 2 then
                    return { chips = extra.chips or 60, mult = extra.mult or 10 }
                end
            end
        end
    end,
})

-- 30. Mejiro Bright (j_umax_bright) -- R2 / $6
reg_v2_joker({
    key = "bright",
    rarity = 2,
    cost = 6,
    pos = p_pos(29),
    blueprint_compat = true,
    config = { extra = { chips = 40, chips_gain = 10, race = { r1 = 8, r2 = 5, r3 = 2, rt = 25 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.chips_gain or 10, extra.chips or 40 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint then
            extra._grew_this_hand = nil
        end

        if context.before and not context.blueprint and not context.retrigger_joker then
            local played = (context.full_hand and #context.full_hand) or (context.scoring_hand and #context.scoring_hand) or 0
            if played >= 1 and played <= 2 then
                local gain = extra.chips_gain or 10
                extra.chips = (extra.chips or 40) + gain
                extra._grew_this_hand = true
                return { message = localize({ type = "variable", key = "a_chips", vars = { gain } }), colour = G.C.CHIPS }
            else
                extra._grew_this_hand = nil
            end
        end

        if context.joker_main then
            local played = (context.full_hand and #context.full_hand) or (context.scoring_hand and #context.scoring_hand) or 0
            local bonus = extra.chips or 40
            if played >= 1 and played <= 2 then
                if not extra._grew_this_hand and not context.blueprint and not context.retrigger_joker then
                    extra.chips = (extra.chips or 40) + (extra.chips_gain or 10)
                    extra._grew_this_hand = true
                    bonus = extra.chips
                end
                if G and G.hand and G.hand.cards and #G.hand.cards > 0 then
                    local left = G.hand.cards[1]
                    local right = G.hand.cards[#G.hand.cards]
                    local lval = (left and left.get_chip_bonus and left:get_chip_bonus()) or (left and left.base and left.base.nominal) or 0
                    local rval = (right and right ~= left) and ((right.get_chip_bonus and right:get_chip_bonus()) or (right.base and right.base.nominal) or 0) or 0
                    bonus = bonus + (lval + rval) * 2
                end
            end
            if bonus > 0 then return { chips = bonus } end
        end

        if context.after and not context.blueprint and not context.retrigger_joker then
            extra._grew_this_hand = nil
        end
    end,
})

-- 31. Satono Diamond (j_umax_diamond) -- R2 / $7
reg_v2_joker({
    key = "diamond",
    rarity = 2,
    cost = 7,
    pos = p_pos(30),
    blueprint_compat = true,
    config = { extra = { xmult = 1.4, race = { r1 = 8, r2 = 1, r3 = 4, rt = 18 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local xm = extra.umax_awakened and 1.55 or (extra.xmult or 1.4)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { xm } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local oc = context.other_card
            local has_mod = UmaX.is_enhanced(oc) or oc.edition ~= nil or oc.seal ~= nil or (oc.ability and oc.ability.uma_wealth ~= nil)
            if UmaX.card_matches_suit(oc, "Diamonds") then
                if has_mod then
                    return { chips = 25, mult = 4, xmult = extra.umax_awakened and 1.65 or 1.5, colour = G.C.UMAX.GOLD_PEARL }
                end
                return { chips = 25, mult = 4, colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if context.joker_main then
            local d = math.max(0, (G and G.GAME and tonumber(G.GAME.dollars)) or 0)
            local steps = math.floor(d / 10)
            if steps > 0 then
                return { xmult = math.min(1.8, 1 + steps * 0.1), colour = G.C.UMAX.GOLD_PEARL }
            end
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local dollars = (G and G.GAME and G.GAME.dollars) or 0
            if dollars >= 10 or (dollars > 0 and dollars % 10 == 0) then
                local pick = (pseudorandom and pseudorandom("umax_diamond_t", 1, 2) == 1) and "c_star" or "c_magician"
                UmaX.spawn_consumable("Tarot", pick, nil, "umax_diamond")
                if extra.umax_awakened then
                    UmaX.spawn_consumable("Tarot", nil, "e_negative", "umax_diamond_neg")
                end
                return { message = localize("k_plus_tarot"), colour = G.C.UMAX.GOLD_PEARL }
            end
        end
    end,
})

-- 32. Mejiro Ardan (j_umax_ardan) -- R2 / $7
reg_v2_joker({
    key = "ardan",
    rarity = 2,
    cost = 7,
    pos = p_pos(31),
    blueprint_compat = true,
    config = { extra = { xmult = 1.35, chips = 25, odds = 8, race = { r1 = 4, r2 = 3, r3 = 2, rt = 14 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local num, den = UmaX.safe_prob_vars(card, 1, extra.odds or 8, "umax_ardan")
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_glass then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.xmult or 1.35, num, den, extra.chips or 25 } }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.card_matches_suit(context.other_card, "Hearts") then
                return { chips = extra.chips or 25, xmult = extra.xmult or 1.35, colour = G.C.UMAX.PINK }
            elseif UmaX.has_enhancement(context.other_card, "m_glass") then
                return { chips = extra.chips or 25, colour = G.C.CHIPS }
            end
        end

        if context.after and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.card_matches_suit(c, "Hearts") and not UmaX.has_enhancement(c, "m_glass") then
                    if SMODS.pseudorandom_probability(card, "umax_ardan", 1, extra.odds or 8) then
                        c:set_ability("m_glass", nil, true)
                        if type(c.juice_up) == "function" then pcall(c.juice_up, c, 0.3, 0.3) end
                    end
                end
            end
        end
    end,
})

-- 33. Dream Journey (j_umax_dream) -- R3 / $8
reg_v2_joker({
    key = "dream",
    rarity = 3,
    cost = 8,
    pos = p_pos(32),
    blueprint_compat = true,
    config = { extra = { max_deck = 36, race = { r1 = 9, r2 = 4, r3 = 5, rt = 31 } } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local deck_n = (G and G.playing_cards and #G.playing_cards) or 52
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = { extra.max_deck or 36, deck_n } }
    end,
    calculate = function(self, card, context)
        if not (card and context) then return end
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if context.scoring_name and UmaX.is_hidden_poker_hand(context.scoring_name) then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        end
    end,
})
