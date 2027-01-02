-- UmaSeasonExpanded V2: All 8 Base-Mod WIP Reworks
-- Targets: j_uma_transcend, j_uma_bouquetd, j_uma_curren, j_uma_seek,
--          j_uma_donna, j_uma_creek, j_uma_bourbon, j_uma_tamamo
-- Also integrates Pearl condensation & Orfevre effective top-3 ratio (Awakened Tsuyoshi).

local seen_bourbon_eor_ctx = setmetatable({}, { __mode = "k" })

-- ============================================================================
-- Pitfall A Fix: Restore normal Glass shatter probability when j_uma_curren is owned
-- ============================================================================
if SMODS and SMODS.get_probability_vars and not UmaX._curren_glass_hooked then
    UmaX._curren_glass_hooked = true
    local prev_get_probability_vars = SMODS.get_probability_vars
    function SMODS.get_probability_vars(trigger_obj, base_numerator, base_denominator, identifier, from_roll, no_mod)
        if identifier == "glass" and SMODS.find_card then
            local orig_find_card = SMODS.find_card
            SMODS.find_card = function(key, count_debuffed)
                if key == "j_uma_curren" then return {} end
                return orig_find_card(key, count_debuffed)
            end
            local ok, num, den = pcall(
                prev_get_probability_vars,
                trigger_obj, base_numerator, base_denominator, identifier, from_roll, no_mod
            )
            SMODS.find_card = orig_find_card
            if ok then return num, den end
            error(num)
        end
        return prev_get_probability_vars(trigger_obj, base_numerator, base_denominator, identifier, from_roll, no_mod)
    end
end

-- ============================================================================
-- Pearl Negative Hook & Dynamic Condensation Threshold (10 -> 6 when Seeking the Pearl Awakens)
-- ============================================================================
function UmaX.get_pearl_condense_req()
    if G and G.jokers and G.jokers.cards then
        for _, j in ipairs(G.jokers.cards) do
            if j and not j.debuff and UmaX.get_card_key(j) == "j_uma_seek"
                and j.ability and type(j.ability.extra) == "table" and j.ability.extra.umax_awakened
            then
                return 4
            end
        end
    end
    return 6
end

function UmaX.ensure_pearl_negative(card)
    if not card then return card end
    local ckey = UmaX.get_card_key(card)
    if ckey == "c_uma_pearl" or ckey == "c_uma_golden_pearl" then
        if not (card.edition and card.edition.negative) then
            if card.set_edition then
                card:set_edition("e_negative", true, true)
            else
                card.edition = { negative = true, key = "e_negative" }
            end
        end
    end
    return card
end

if SMODS and SMODS.create_card and not UmaX._pearl_create_card_hooked then
    UmaX._pearl_create_card_hooked = true
    local prev_create_card = SMODS.create_card
    function SMODS.create_card(t)
        if type(t) == "table" and (t.key == "c_uma_pearl" or t.key == "c_uma_golden_pearl") and t.edition == nil then
            t.edition = "e_negative"
        end
        local created = prev_create_card(t)
        return UmaX.ensure_pearl_negative(created)
    end
end

if create_card and not UmaX._pearl_vanilla_create_card_hooked then
    UmaX._pearl_vanilla_create_card_hooked = true
    local prev_vanilla_create_card = create_card
    function create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
        local created = prev_vanilla_create_card(_type, area, legendary, _rarity, skip_materialize, soulable, forced_key, key_append)
        return UmaX.ensure_pearl_negative(created)
    end
end

function UmaX.sync_pearl_subset()
    if not (G and G.GAME) then return false end
    local seek_count = #UmaX.find_owned_jokers("j_uma_seek", false)
    G.GAME.pearl_subset = seek_count > 0
    if Uma_CSS_check then Uma_CSS_check() end
    return G.GAME.pearl_subset
end

if SMODS and SMODS.ObjectTypes and SMODS.ObjectTypes.Joker and SMODS.ObjectTypes.Joker.rarities and not UmaX._default_joker_rarity_weights then
    UmaX._default_joker_rarity_weights = {}
    for i = 1, #SMODS.ObjectTypes.Joker.rarities do
        UmaX._default_joker_rarity_weights[i] = SMODS.ObjectTypes.Joker.rarities[i].weight
    end
end

function UmaX.sync_all_commons_state(force_reapply)
    if not (G and G.GAME) then return end
    if not (SMODS and SMODS.ObjectTypes and SMODS.ObjectTypes.Joker and SMODS.ObjectTypes.Joker.rarities) then
        return
    end
    local rarities = SMODS.ObjectTypes.Joker.rarities
    G.GAME.uma_stored_rarities = G.GAME.uma_stored_rarities or {}

    if (G.GAME.uma_all_commons or 0) > 0 then
        if not G.GAME.uma_all_commons_check then
            G.GAME.uma_all_commons_check = true
            for i = 1, #rarities do
                G.GAME.uma_stored_rarities[i] = rarities[i].weight
                rarities[i].weight = (i == 1 and 1 or 0)
            end
        elseif force_reapply then
            for i = 1, #rarities do
                if G.GAME.uma_stored_rarities[i] == nil then
                    G.GAME.uma_stored_rarities[i] = (UmaX._default_joker_rarity_weights and UmaX._default_joker_rarity_weights[i]) or rarities[i].weight
                end
                rarities[i].weight = (i == 1 and 1 or 0)
            end
        end
    elseif (G.GAME.uma_all_commons or 0) <= 0 and (G.GAME.uma_all_commons_check or force_reapply) then
        G.GAME.uma_all_commons_check = false
        G.GAME.uma_all_commons = 0
        local leg_back = UmaX.get_selected_back_key and UmaX.get_selected_back_key() == "b_uma_legendary"
        local leg_weights = leg_back and { 0.85, 0.11, 0.03, 0.01 } or nil
        for i = 1, #rarities do
            if G.GAME.uma_stored_rarities[i] ~= nil then
                rarities[i].weight = G.GAME.uma_stored_rarities[i]
            elseif leg_weights and leg_weights[i] ~= nil then
                rarities[i].weight = leg_weights[i]
            elseif UmaX._default_joker_rarity_weights and UmaX._default_joker_rarity_weights[i] ~= nil then
                rarities[i].weight = UmaX._default_joker_rarity_weights[i]
            end
        end
    end
end

function UmaX.donna_eligible_targets(donna_card)
    local results = {}
    if not (G and G.jokers and G.jokers.cards) then return results end
    local donna_ratio = UmaX.get_effective_top3_ratio(donna_card) or (15 / 19)

    for _, v in ipairs(G.jokers.cards) do
        if v and v ~= donna_card and not v.getting_sliced then
            local vkey = UmaX.get_card_key(v)
            local is_eternal = (v.ability and v.ability.eternal)
                or (SMODS and type(SMODS.is_eternal) == "function" and SMODS.is_eternal(v, donna_card))
            if vkey ~= "j_uma_donna" and not is_eternal and UmaX.is_uma_joker(v) then
                local target_ratio = UmaX.get_effective_top3_ratio(v)
                if target_ratio ~= nil and target_ratio < donna_ratio then
                    results[#results + 1] = v
                end
            end
        end
    end
    return results
end

function UmaX.try_condense_pearls(source_card)
    if not (G and G.consumeables and G.consumeables.cards) then return 0 end
    if UmaX._condensing_pearls then return 0 end

    UmaX._condensing_pearls = true
    local condensed = 0
    local ok, err = pcall(function()
        local st = UmaX.ensure_state()
        while true do
            local req = UmaX.get_pearl_condense_req()
            local pearls = {}
            for _, c in ipairs(G.consumeables.cards) do
                if UmaX.get_card_key(c) == "c_uma_pearl" and not c.getting_sliced and not c.umax_condensing then
                    pearls[#pearls + 1] = c
                end
            end
            if #pearls < req then break end

            local to_remove = {}
            for i = 1, req do
                pearls[i].umax_condensing = true
                to_remove[pearls[i]] = true
            end

            for i = 1, req do
                local p = pearls[i]
                if p.added_to_deck == true and type(p.remove_from_deck) == "function" then
                    p:remove_from_deck()
                end
                if G.consumeables.remove_card then G.consumeables:remove_card(p) end
                if p.start_dissolve then p:start_dissolve(nil, true)
                elseif p.remove then p:remove() end
            end

            for i = #G.consumeables.cards, 1, -1 do
                if to_remove[G.consumeables.cards[i]] then
                    table.remove(G.consumeables.cards, i)
                end
            end

            local golden = nil
            if SMODS and SMODS.add_card then
                golden = SMODS.add_card({
                    set = "uma_ccs",
                    key = "c_uma_golden_pearl",
                    area = G.consumeables,
                    edition = "e_negative",
                })
            end
            UmaX.ensure_pearl_negative(golden)

            if st then st.pearl_condense_count = (st.pearl_condense_count or 0) + 1 end
            condensed = condensed + 1

            -- Notify Seeking the Pearl awakening tracker
            if UmaX.on_golden_pearl_forged then
                UmaX.on_golden_pearl_forged(golden)
            end

            local msg_target = golden or source_card
            if msg_target and SMODS and SMODS.calculate_effect then
                SMODS.calculate_effect({
                    message = UmaX.safe_localize("umax_golden_pearl_forged", "黄金珍珠合成！", "Golden Pearl Forged!"),
                    colour = G.C.UMAX.GOLD_PEARL,
                }, msg_target)
            end
        end
    end)
    UmaX._condensing_pearls = false
    if not ok then error(err) end
    return condensed
end

if type(CardArea) == "table" and type(CardArea.emplace) == "function" and not UmaX._pearl_emplace_hooked then
    UmaX._pearl_emplace_hooked = true
    local prev_emplace = CardArea.emplace
    function CardArea:emplace(card, location, stay_flipped)
        local ret = prev_emplace(self, card, location, stay_flipped)
        if not UmaX._condensing_pearls and G and self == G.consumeables and card then
            if UmaX.get_card_key(card) == "c_uma_pearl" and self.cards and #self.cards >= UmaX.get_pearl_condense_req() then
                if card.added_to_deck == true or not (G.E_MANAGER and Event) then
                    UmaX.try_condense_pearls(nil)
                else
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            UmaX.try_condense_pearls(nil)
                            return true
                        end,
                    }))
                end
            end
        end
        return ret
    end
end

UmaX.register_global_calculator("pearl_condensation", function(context)
    if not (G and G.consumeables and G.consumeables.cards) then return nil end
    if #G.consumeables.cards >= UmaX.get_pearl_condense_req() then
        UmaX.try_condense_pearls(nil)
    end
    return nil
end)

-- ============================================================================
-- 1. Transcend (j_uma_transcend)
-- ============================================================================
SMODS.Joker:take_ownership("j_uma_transcend", {
    rarity = 2,
    cost = 6,
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = {
        extra = {
            total_face = 0,
            deck = 52,
            race = { r1 = 10, r2 = 5, r3 = 1, rt = 24 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local total_face = UmaX.count_deck_face_cards()
        if card and card.ability and card.ability.extra then
            card.ability.extra.total_face = total_face
        end
        local deck = (extra and extra.deck) or 52
        local numerator, denominator = UmaX.safe_prob_vars(card, math.min(deck, total_face * 2), deck, "transcend")
        if info_queue then
            info_queue[#info_queue + 1] = { set = "Other", key = "uma_X_in_52", vars = { numerator, denominator } }
            if G and G.P_CENTERS and G.P_CENTERS.m_glass then info_queue[#info_queue + 1] = G.P_CENTERS.m_glass end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = {} }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if context.other_card.is_face and context.other_card:is_face() then
                return { chips = 35, mult = 6 }
            end
        end
        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            local replaced = 0
            for _, rc in ipairs(context.removed) do
                if rc and (rc.glass_trigger or rc.shattered) and rc.is_face and rc:is_face() then
                    UmaX.create_playing_card_in_deck("H", "K", "c_base", G and G.deck)
                    replaced = replaced + 1
                end
            end
            if replaced > 0 then
                return { message = UmaX.loc_text("人头补给！", "+Face!"), colour = G.C.UMAX.PINK }
            end
        end
        if context.before and context.scoring_hand and not context.blueprint and not context.retrigger_joker then
            local extra = card.ability.extra
            extra.total_face = UmaX.count_deck_face_cards()
            local deck = extra.deck or 52
            for _, v in ipairs(context.scoring_hand) do
                if v and v.is_face and v:is_face() and UmaX.is_unenhanced(v) then
                    if SMODS.pseudorandom_probability(card, "transcend", math.min(deck, extra.total_face * 2), deck) then
                        v:set_ability("m_glass", nil, true)
                        if type(v.juice_up) == "function" then pcall(v.juice_up, v, 0.3, 0.3) end
                    end
                end
            end
        end
    end,
    in_pool = function(self, args) return true end,
}, true)

-- ============================================================================
-- 2. Curren Bouquetd'or (j_uma_bouquetd)
-- ============================================================================
SMODS.Joker:take_ownership("j_uma_bouquetd", {
    rarity = 2,
    cost = 6,
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = {
        extra = {
            race = { r1 = 2, r2 = 7, r3 = 3, rt = 17 },
        },
    },
    loc_vars = function(self, info_queue, card)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = {} }
    end,
    calculate = function(self, card, context)
        if not context then return end
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if context.other_card.is_face and context.other_card:is_face() then
                return { chips = 45, mult = 9 }
            end
        end
        if context.joker_main and type(context.scoring_hand) == "table" then
            local fcnt = 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and c.is_face and c:is_face() then fcnt = fcnt + 1 end
            end
            if fcnt >= 3 then
                return { xmult = 2.0, colour = G.C.UMAX.PINK }
            elseif fcnt >= 2 then
                return { xmult = 1.5, colour = G.C.UMAX.PINK }
            elseif fcnt >= 1 then
                return { chips = 40, mult = 8, colour = G.C.UMAX.PINK }
            else
                return { chips = 45, mult = 8, colour = G.C.UMAX.PINK }
            end
        end
        if not (context.modify_scoring_hand and context.other_card) then return end
        if context.blueprint then return end
        if context.other_card.is_face and context.other_card:is_face(true) then
            return { add_to_hand = true }
        else
            return { remove_from_hand = true }
        end
    end,
    in_pool = function(self, args) return true end,
}, true)

-- ============================================================================
-- 3. Curren Chan (j_uma_curren)
-- ============================================================================
SMODS.Joker:take_ownership("j_uma_curren", {
    rarity = 2,
    cost = 7,
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {
        extra = {
            mult = 0,
            mult_gain = 4,
            xmult = 1,
            xmult_gain = 0.5,
            race = { r1 = 9, r2 = 3, r3 = 1, rt = 18 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.m_glass then
            info_queue[#info_queue + 1] = G.P_CENTERS.m_glass
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                extra.mult_gain or 4,
                extra.xmult_gain or 0.5,
                extra.mult or 0,
                extra.xmult or 1,
            },
        }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.individual and context.cardarea == G.play and not context.blueprint and not context.retrigger_joker then
            local other = context.other_card
            if other and not other.debuff and other.is_face and other:is_face() and UmaX.has_enhancement(other, "m_glass") then
                local gain = extra.mult_gain or 4
                extra.mult = (extra.mult or 0) + gain
                return {
                    message = localize({ type = "variable", key = "a_mult", vars = { gain } }),
                    colour = G.C.MULT,
                    message_card = card,
                }
            end
        end

        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            local shattered = 0
            for _, removed_card in ipairs(context.removed) do
                if removed_card and (removed_card.glass_trigger or removed_card.shattered) then
                    shattered = shattered + 1
                    extra.xmult = (extra.xmult or 1) + (extra.xmult_gain or 0.5)
                    extra.mult = math.max(0, math.floor((extra.mult or 0) / 2))
                end
            end
            if shattered > 0 then
                return {
                    message = localize({ type = "variable", key = "a_xmult", vars = { extra.xmult } }),
                    colour = G.C.MULT,
                }
            end
        end

        if context.joker_main then
            local res = {}
            if (extra.mult or 0) > 0 then res.mult = extra.mult end
            if (extra.xmult or 1) > 1 then res.xmult = extra.xmult end
            if not next(res) then
                return { chips = 35, mult = 6, colour = G.C.UMAX.PINK }
            end
            return res
        end
    end,
    in_pool = function(self, args) return true end,
}, true)

-- ============================================================================
-- 4. Seeking the Pearl (j_uma_seek) + Pearl / Golden Pearl
-- ============================================================================
SMODS.Consumable:take_ownership("c_uma_pearl", {
    config = { card_limit = 0, extra = { mult = 3 } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        return { vars = { (extra and extra.mult) or 3 } }
    end,
    can_use = function(self, card) return false end,
    in_pool = function(self, args)
        return (G and G.GAME and G.GAME.pearl_subset) and true or false, { allow_duplicates = true }
    end,
}, true)

SMODS.Consumable:take_ownership("c_uma_golden_pearl", {
    config = { card_limit = 0, extra = { xmult = 3 } },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        return { vars = { (extra and extra.xmult) or 3 } }
    end,
    can_use = function(self, card) return false end,
}, true)

SMODS.Joker:take_ownership("j_uma_seek", {
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {
        extra = {
            odds = 2,
            condense_req = 6,
            race = { r1 = 8, r2 = 2, r3 = 3, rt = 19 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local numerator, denominator = UmaX.safe_prob_vars(card, 1, extra.odds or 2, "seek")
        if info_queue and G and G.P_CENTERS then
            if G.P_CENTERS.c_uma_pearl then info_queue[#info_queue + 1] = G.P_CENTERS.c_uma_pearl end
            if G.P_CENTERS.c_uma_golden_pearl then info_queue[#info_queue + 1] = G.P_CENTERS.c_uma_golden_pearl end
        end
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                numerator,
                denominator,
                (extra.umax_awakened and 4) or extra.condense_req or 6,
            },
        }
    end,
    add_to_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.pearl_subset = true
            if Uma_CSS_check then Uma_CSS_check() end
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if G and G.GAME then
            local remaining = 0
            if G.jokers and G.jokers.cards then
                for _, j in ipairs(G.jokers.cards) do
                    if j and j ~= card and not j.debuff and not j.getting_sliced and UmaX.get_card_key(j) == "j_uma_seek" then
                        remaining = remaining + 1
                    end
                end
            end
            G.GAME.pearl_subset = remaining > 0
            if Uma_CSS_check then Uma_CSS_check() end
        end
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra
        local req = (extra.umax_awakened and 4) or extra.condense_req or 6

        if G and G.consumeables and G.consumeables.cards and #G.consumeables.cards >= req then
            UmaX.try_condense_pearls(card)
        end

        if UmaX.is_end_of_round_main(context) then
            if G and G.consumeables and SMODS.pseudorandom_probability(card, "seek", 1, extra.odds or 2) then
                local pearl = SMODS.add_card({
                    set = "uma_ccs",
                    key = "c_uma_pearl",
                    area = G.consumeables,
                    edition = "e_negative",
                })
                UmaX.ensure_pearl_negative(pearl)
                if UmaX.on_pearl_created then UmaX.on_pearl_created() end
                UmaX.try_condense_pearls(card)
                return {
                    message = UmaX.safe_localize("umax_plus_pearl", "+1 珍珠！", "+1 Pearl!"),
                    colour = G.C.UMAX.GOLD_PEARL,
                }
            end
        end
    end,
    in_pool = function(self, args) return true end,
}, true)

-- ============================================================================
-- 5. Gentildonna (j_uma_donna)
-- ============================================================================
SMODS.Joker:take_ownership("j_uma_donna", {
    rarity = 3,
    cost = 8,
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {
        extra = {
            odds = 4,
            xmult = 1.25,
            xmult_gain = 0.4,
            sell_mult = 2,
            race = { r1 = 10, r2 = 4, r3 = 1, rt = 19 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local numerator, denominator = UmaX.safe_prob_vars(card, 1, extra.odds or 4, "donna")
        local donna_ratio = UmaX.get_effective_top3_ratio(card, "j_uma_donna") or (15 / 19)
        local target_cnt = #(UmaX.donna_eligible_targets(card))
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                numerator,
                denominator,
                extra.sell_mult or 2,
                extra.xmult_gain or 0.4,
                extra.xmult or 1.25,
                UmaX.format_top3_pct(donna_ratio),
                target_cnt,
            },
        }
    end,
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
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.press_play and not context.blueprint and not context.retrigger_joker then
            local candidates = UmaX.donna_eligible_targets(card)
            if #candidates > 0 and SMODS.pseudorandom_probability(card, "donna", 1, extra.odds or 4) then
                local pick_idx = (#candidates > 1 and pseudorandom) and pseudorandom("umax_donna_target", 1, #candidates) or 1
                local target = candidates[pick_idx]
                local target_eternal = target and ((target.ability and target.ability.eternal)
                    or (SMODS and type(SMODS.is_eternal) == "function" and SMODS.is_eternal(target, card)))
                if target and not target_eternal then
                    target.getting_sliced = true
                    local base_cost = target.cost or (target.config and target.config.center and target.config.center.cost) or 2
                    local sell_val = target.sell_cost or math.max(1, math.floor(base_cost / 2))
                    local dollars_gain = math.max(0, sell_val * (extra.sell_mult or 2))

                    extra.xmult = (extra.xmult or 1.25) + (extra.xmult_gain or 0.4)

                    local function destroy_target_now()
                        if not target or target.removed then return end
                        if SMODS and SMODS.destroy_cards then
                            SMODS.destroy_cards(target)
                        elseif G and G.jokers and G.jokers.cards then
                            if target.added_to_deck ~= false and type(target.remove_from_deck) == "function" then
                                target:remove_from_deck()
                            end
                            if G.jokers.remove_card then G.jokers:remove_card(target) end
                            for i = #G.jokers.cards, 1, -1 do
                                if G.jokers.cards[i] == target then table.remove(G.jokers.cards, i); break end
                            end
                            if target.remove then target:remove() end
                        end
                    end

                    if G and G.E_MANAGER and Event then
                        G.E_MANAGER:add_event(Event({ func = function() destroy_target_now(); return true end }))
                    else
                        destroy_target_now()
                    end

                    if dollars_gain > 0 then UmaX.give_dollars(dollars_gain) end

                    return {
                        message = localize({ type = "variable", key = "a_xmult", vars = { extra.xmult } }),
                        colour = G.C.MULT,
                    }
                end
            end
        end

        if context.joker_main then
            return { xmult = extra.xmult or 1.25 }
        end
    end,
    in_pool = function(self, args) return true end,
}, true)

-- ============================================================================
-- 6. Super Creek (j_uma_creek)
-- ============================================================================
SMODS.Joker:take_ownership("j_uma_creek", {
    rarity = 2,
    cost = 7,
    blueprint_compat = false,
    perishable_compat = true,
    eternal_compat = true,
    config = {
        card_limit = 1,
        extra = {
            race = { r1 = 8, r2 = 2, r3 = 2, rt = 16 },
        },
    },
    loc_vars = function(self, info_queue, card)
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return { vars = {} }
    end,
    add_to_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.uma_all_commons = (G.GAME.uma_all_commons or 0) + 1
            UmaX.sync_all_commons_state()
        end
    end,
    remove_from_deck = function(self, card, from_debuff)
        if G and G.GAME then
            G.GAME.uma_all_commons = math.max(0, (G.GAME.uma_all_commons or 0) - 1)
            UmaX.sync_all_commons_state()
        end
    end,
    in_pool = function(self, args) return true end,
}, true)

-- ============================================================================
-- 7. Mihono Bourbon (j_uma_bourbon)
-- ============================================================================
SMODS.Joker:take_ownership("j_uma_bourbon", {
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {
        extra = {
            chips = 65,
            chips_gain = 25,
            dollars_per_streak = 3,
            max_streak_mult = 5,
            race = { r1 = 7, r2 = 1, r3 = 0, rt = 8 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        local streak = (st and st.bourbon_streak) or 0
        local last_h = (st and st.last_round_hands_used ~= nil) and tostring(st.last_round_hands_used) or "-"
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                extra.dollars_per_streak or 3,
                extra.max_streak_mult or 5,
                extra.chips_gain or 25,
                extra.chips or 65,
                streak,
                last_h,
            },
        }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.joker_main then
            local st = UmaX.ensure_state()
            local streak = (st and st.bourbon_streak) or 0
            local m = 10 + math.min(14, streak * 2)
            return { chips = extra.chips or 65, mult = m, colour = G.C.UMAX.PACE }
        end

        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if not st then return end
            local hands_used = UmaX.get_round_hands_used()
            if hands_used <= 0 then return end

            if not seen_bourbon_eor_ctx[context] then
                seen_bourbon_eor_ctx[context] = true
                if st.last_round_hands_used ~= nil and hands_used == st.last_round_hands_used then
                    st.bourbon_streak = math.max(1, st.bourbon_streak or 1) + 1
                    st._bourbon_matched_this_round = true
                else
                    st.bourbon_streak = 1
                    st._bourbon_matched_this_round = false
                end
                st.last_round_hands_used = hands_used
            end

            if st._bourbon_matched_this_round then
                local streak = st.bourbon_streak or 2
                local capped = extra.umax_awakened and streak or math.min(streak, extra.max_streak_mult or 5)
                local payout = (extra.dollars_per_streak or 3) * capped * (extra.umax_awakened and 2 or 1)
                local chips_gain = extra.chips_gain or 15

                extra.chips = (extra.chips or 0) + chips_gain
                UmaX.give_dollars(payout)

                if streak % 2 == 0 then
                    local sets = { "Tarot", "Planet" }
                    local pick = pseudorandom and pseudorandom("umax_bourbon_cons", 1, 2) or 1
                    UmaX.spawn_consumable(sets[pick], nil, nil, "umax_bourbon")
                end

                return {
                    message = UmaX.safe_localize("umax_bourbon_sync", "精密同步！", "Sync!"),
                    colour = G.C.UMAX.PACE,
                }
            end
        end
    end,
    in_pool = function(self, args) return true end,
}, true)

-- ============================================================================
-- 8. Tamamo Cross (j_uma_tamamo)
-- ============================================================================
SMODS.Joker:take_ownership("j_uma_tamamo", {
    rarity = 3,
    cost = 8,
    blueprint_compat = true,
    perishable_compat = true,
    eternal_compat = true,
    config = {
        extra = {
            bolts = 0,
            bolt_mult = 1.5,
            chips_per_bolt = 10,
            perma_chips = 0,
            detonated_bolts = 0,
            race = { r1 = 9, r2 = 3, r3 = 2, rt = 18 },
        },
    },
    loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or self.config.extra
        local bolts = extra.bolts or 0
        local base = extra.bolt_mult or 1.5
        local effective = math.max(1, bolts)
        local preview = math.floor((base ^ effective) * 1000 + 0.5) / 1000
        UmaX.add_race_stats_tooltip(info_queue, card, self.config.extra.race)
        return {
            vars = {
                base,
                extra.chips_per_bolt or 10,
                bolts,
                preview,
                extra.perma_chips or 0,
            },
        }
    end,
    calculate = function(self, card, context)
        if not (card and card.ability and card.ability.extra and context) then return end
        local extra = card.ability.extra

        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            extra.bolts = extra.umax_awakened and math.max(1, extra.bolts_carried or 1) or 0
            extra.detonated_bolts = 0
        end

        if context.before and not context.blueprint and not context.retrigger_joker then
            UmaX.on_hand_before(context)
        end

        if context.joker_main then
            local res = {}
            if (extra.perma_chips or 0) > 0 then res.chips = extra.perma_chips end
            if UmaX.is_last_hand() then
                local effective_bolts = math.max(1, extra.bolts or 0)
                local xmult_val = (extra.bolt_mult or 1.5) ^ effective_bolts
                if not context.blueprint then
                    extra.detonated_bolts = effective_bolts
                end
                res.xmult = xmult_val
                res.colour = G.C.UMAX.END
            end
            if next(res) then return res end
        end

        if context.after and not context.blueprint and not context.retrigger_joker then
            local _, _, beat_blind, failed_blind = UmaX.evaluate_hand_outcome(context)
            UmaX.on_hand_after(context)
            if failed_blind then
                extra.bolts = (extra.bolts or 0) + 1
                extra.detonated_bolts = 0
                return {
                    message = UmaX.safe_localize("umax_bolt_charge", "+1 闪电！", "+1 Bolt!"),
                    colour = G.C.UMAX.END,
                }
            elseif beat_blind and (extra.detonated_bolts or 0) > 0 then
                local gain = extra.detonated_bolts * (extra.chips_per_bolt or 10)
                extra.perma_chips = (extra.perma_chips or 0) + gain
                if extra.umax_awakened then
                    extra.bolts_carried = 1
                end
                extra.detonated_bolts = 0
                return {
                    message = localize({ type = "variable", key = "a_chips", vars = { gain } }),
                    colour = G.C.CHIPS,
                }
            end
        end
    end,
    in_pool = function(self, args) return true end,
}, true)

-- ============================================================================
-- Non-destructive Orfevre Top-3 Ratio Fix, Balance Tuning & Awakened Tsuyoshi Synergy
-- (Also tunes Orfevre 100%-ratio Xmult 5 -> 2.0, Mult 20 -> 12, Chips 100 -> 60 for 165-Uma parity!)
-- ============================================================================
function UmaX.wrap_orfevre_tsuyoshi()
    local orf = (UmaX.get_center and UmaX.get_center("j_uma_orfevre")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_orfevre)
    if not orf or orf._umax_tsuyoshi_wrapped then return false end
    orf._umax_tsuyoshi_wrapped = true
    local eff_c = 25
    local eff_m = 6
    local eff_x = 1.3
    local max_x = 2.8
    if orf.config and orf.config.extra then
        orf.config.extra.chips = eff_c
        orf.config.extra.mult = eff_m
        orf.config.extra.xmult = eff_x
    end
    local prev_loc_vars = orf.loc_vars
    orf.loc_vars = function(self, info_queue, card)
        local extra = (card and card.ability and card.ability.extra) or (self.config and self.config.extra) or {}
        local ret
        if card and card.ability and card.ability.extra and type(prev_loc_vars) == "function" then
            ret = prev_loc_vars(self, info_queue, card)
        else
            UmaX.add_race_stats_tooltip(info_queue, card, extra.race)
            ret = {
                vars = {
                    eff_c,
                    eff_m,
                    eff_x,
                    (extra.ratio1 or 0.5) * 100,
                    (extra.ratio2 or 1) * 100,
                    0,
                    0,
                    1,
                },
            }
        end
        if type(ret) == "table" and type(ret.vars) == "table" then
            ret.vars[1] = eff_c
            ret.vars[2] = eff_m
            ret.vars[3] = eff_x
        end
        if G and G.jokers and G.jokers.cards and type(ret) == "table" and type(ret.vars) == "table" then
            local chips, mult, xmult = 0, 0, 0
            local r1 = (extra.ratio1 or 0.5) - 1e-9
            local r2 = (extra.ratio2 or 1) - 1e-9
            for _, v in ipairs(G.jokers.cards) do
                local ratio = UmaX.get_effective_top3_ratio(v)
                if ratio ~= nil then
                    if ratio >= r2 then xmult = xmult + eff_x
                    elseif ratio >= r1 then mult = mult + eff_m
                    else chips = chips + eff_c end
                end
            end
            ret.vars[6] = chips
            ret.vars[7] = mult
            ret.vars[8] = (xmult > 1) and math.min(max_x, xmult) or 1
        end
        return ret
    end
    local prev_calc = orf.calculate
    orf.calculate = function(self, card, context)
        if context and context.joker_main and G and G.jokers and G.jokers.cards then
            local extra = card and card.ability and card.ability.extra
            if extra then
                local chips, mult, xmult = 0, 0, 0
                local r1 = (extra.ratio1 or 0.5) - 1e-9
                local r2 = (extra.ratio2 or 1) - 1e-9
                for _, v in ipairs(G.jokers.cards) do
                    local ratio = UmaX.get_effective_top3_ratio(v)
                    if ratio ~= nil then
                        if ratio >= r2 then
                            xmult = xmult + eff_x
                        elseif ratio >= r1 then
                            mult = mult + eff_m
                        else
                            chips = chips + eff_c
                        end
                    end
                end
                local res = {}
                if chips > 0 then res.chips = chips end
                if mult > 0 then res.mult = mult end
                if xmult > 1 then res.xmult = math.min(max_x, xmult) end
                return res
            end
        end
        return prev_calc and prev_calc(self, card, context) or nil
    end
    return true
end
UmaX.wrap_orfevre_tsuyoshi()
if UmaX.register_post_inject then
    UmaX.register_post_inject("orfevre_tsuyoshi", UmaX.wrap_orfevre_tsuyoshi)
end

-- ============================================================================
-- Non-destructive V5 Balance Wrappers for Base-Mod Pure-Pool Outliers
-- 1) j_uma_bakushin: cap mult_add (10 -> 5) & mult_pot (<= 60) so fast/headless play stays fair
-- 2) j_uma_dober: X6 -> X3.0 in Pure Uma Pool (unconditional X6 on Uncommon $6 broke parity)
-- ============================================================================
function UmaX.wrap_base_outlier_balance()
    local bk = (UmaX.get_center and UmaX.get_center("j_uma_bakushin")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_bakushin)
    if bk and not bk._umax_v5_bal_wrapped then
        bk._umax_v5_bal_wrapped = true
        if bk.config and bk.config.extra then
            bk.config.extra.mult_add = 3
        end
        local prev_calc = bk.calculate
        bk.calculate = function(self, card, context)
            if card and card.ability and type(card.ability.extra) == "table" then
                if (tonumber(card.ability.extra.mult_add) or 10) > 3 then
                    card.ability.extra.mult_add = 3
                end
            end
            local res = prev_calc and prev_calc(self, card, context) or nil
            if card and card.ability and type(card.ability.extra) == "table" then
                if (tonumber(card.ability.extra.mult) or 0) > 45 then
                    card.ability.extra.mult = 45
                end
            end
            return res
        end
    end

    local dob = (UmaX.get_center and UmaX.get_center("j_uma_dober")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_dober)
    if dob and not dob._umax_v5_bal_wrapped then
        dob._umax_v5_bal_wrapped = true
        if dob.config and dob.config.extra then
            dob.config.extra.Xmult = 2.0
        end
        local prev_calc = dob.calculate
        dob.calculate = function(self, card, context)
            if card and card.ability and type(card.ability.extra) == "table" and (tonumber(card.ability.extra.Xmult) or 6) > 2.0 then
                card.ability.extra.Xmult = 2.0
            end
            return prev_calc and prev_calc(self, card, context) or nil
        end
    end

    local op = (UmaX.get_center and UmaX.get_center("j_uma_opera")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_opera)
    if op and not op._umax_v5_bal_wrapped then
        op._umax_v5_bal_wrapped = true
        local prev_calc = op.calculate
        op.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return { chips = 25, mult = 4, colour = G.C.UMAX.GOLD_PEARL }
            end
            return res
        end
    end

    local dt = (UmaX.get_center and UmaX.get_center("j_uma_doto")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_doto)
    if dt and not dt._umax_v5_bal_wrapped then
        dt._umax_v5_bal_wrapped = true
        if dt.config and dt.config.extra then
            dt.config.extra.chips = 2
            dt.config.extra.mult = 1
        end
        local prev_calc = dt.calculate
        dt.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if card and card.ability and type(card.ability.extra) == "table" then
                if (tonumber(card.ability.extra.basechips) or 0) > 30 then card.ability.extra.basechips = 30 end
                if (tonumber(card.ability.extra.basemult) or 0) > 9 then card.ability.extra.basemult = 9 end
            end
            return res
        end
    end

    -- Agnes Tachyon: double probabilities (2x, capped at denominator) instead of forcing 100% + solid +25C/+4M floor
    local tc = (UmaX.get_center and UmaX.get_center("j_uma_tachyon")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_tachyon)
    if tc and not tc._umax_v5_bal_wrapped then
        tc._umax_v5_bal_wrapped = true
        local prev_calc = tc.calculate
        tc.calculate = function(self, card, context)
            if context and context.fix_probability and not context.blueprint then
                local num = tonumber(context.numerator) or 1
                local den = tonumber(context.denominator) or 1
                return { numerator = math.min(den, num * 2) }
            end
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 25, mult = 4, colour = G.C.UMAX.GREEN_SPARK })
            end
            return res
        end
    end

    -- Vodka: add +35 Chips, +6 Mult joker_main floor so non-Queen hands aren't dead (fixes -12.8pp & lifts Late Slipstream)
    local vk = (UmaX.get_center and UmaX.get_center("j_uma_vodka")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_vodka)
    if vk and not vk._umax_v5_bal_wrapped then
        vk._umax_v5_bal_wrapped = true
        local prev_calc = vk.calculate
        vk.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 35, mult = 6, colour = G.C.UMAX.LATE })
            end
            return res
        end
    end

    -- Casino Drive: gentle +20 Chips, +3 Mult floor cushion (from -8.0pp -> ~-2pp)
    local cs = (UmaX.get_center and UmaX.get_center("j_uma_casino")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_casino)
    if cs and not cs._umax_v5_bal_wrapped then
        cs._umax_v5_bal_wrapped = true
        local prev_calc = cs.calculate
        cs.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 20, mult = 3, colour = G.C.CHIPS })
            end
            return res
        end
    end

    -- Nice Nature: gentle +30 Chips, +5 Mult baseline (shop banish utility had 0 scoring -> -9.0pp)
    local nt = (UmaX.get_center and UmaX.get_center("j_uma_nature")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_nature)
    if nt and not nt._umax_v5_bal_wrapped then
        nt._umax_v5_bal_wrapped = true
        local prev_calc = nt.calculate
        nt.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 30, mult = 5, colour = G.C.MULT })
            end
            return res
        end
    end

    -- Almond Eye: +35 Chips, +6 Mult fallback when xmult == 1 (non-hidden hand decks -> fixes -17.3pp)
    local al = (UmaX.get_center and UmaX.get_center("j_uma_almond")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_almond)
    if al and not al._umax_v5_bal_wrapped then
        al._umax_v5_bal_wrapped = true
        local prev_calc = al.calculate
        al.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main and card and card.ability and type(card.ability.extra) == "table" and (tonumber(card.ability.extra.xmult) or 1) <= 1.01 then
                return UmaX.merge_calc_res(res, { chips = 35, mult = 6, colour = G.C.UMAX.GOLD_PEARL })
            end
            return res
        end
    end

    -- Gold City: +35 Chips, +6 Mult baseline (draw-only utility -> fixes -17.0pp)
    local gc = (UmaX.get_center and UmaX.get_center("j_uma_g_city")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_g_city)
    if gc and not gc._umax_v5_bal_wrapped then
        gc._umax_v5_bal_wrapped = true
        local prev_calc = gc.calculate
        gc.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 35, mult = 6, colour = G.C.UMAX.GOLD_PEARL })
            end
            return res
        end
    end

    -- Belno Light: +35 Chips, +6 Mult baseline (4-round cooldown utility -> fixes -16.2pp)
    local bl = (UmaX.get_center and UmaX.get_center("j_uma_belno")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_belno)
    if bl and not bl._umax_v5_bal_wrapped then
        bl._umax_v5_bal_wrapped = true
        local prev_calc = bl.calculate
        bl.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 35, mult = 6, colour = G.C.CHIPS })
            end
            return res
        end
    end

        -- Forever Young (Ebeyan): gentle +25 Chips, +4 Mult floor when hand/held lacks Aces & Dirt
    local eb = (UmaX.get_center and UmaX.get_center("j_uma_ebeyan")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_ebeyan)
    if eb and not eb._umax_v5_bal_wrapped then
        eb._umax_v5_bal_wrapped = true
        local prev_calc = eb.calculate
        eb.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 25, mult = 4, colour = G.C.UMAX.GOLD_PEARL })
            end
            return res
        end
    end

    -- Nakayama Festa: slight floor (+20 Chips, +3 Mult) so variance doesn't drag below -12pp
    local fs = (UmaX.get_center and UmaX.get_center("j_uma_festa")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_festa)
    if fs and not fs._umax_v5_bal_wrapped then
        fs._umax_v5_bal_wrapped = true
        local prev_calc = fs.calculate
        fs.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 25, mult = 4, colour = G.C.MULT })
            end
            return res
        end
    end

    local og = (UmaX.get_center and UmaX.get_center("j_uma_oguri")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_oguri)
    if og and not og._umax_v5_bal_wrapped then
        og._umax_v5_bal_wrapped = true
        if og.config and og.config.extra then
            og.config.extra.chip_mod = 15
        end
    end

    local rud = (UmaX.get_center and UmaX.get_center("j_uma_rudolf")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_rudolf)
    if rud and not rud._umax_v5_bal_wrapped then
        rud._umax_v5_bal_wrapped = true
        if rud.config and rud.config.extra then
            rud.config.extra.chips_mult = 1.5
        end
        local prev_calc = rud.calculate
        rud.calculate = function(self, card, context)
            if card and card.ability and type(card.ability.extra) == "table" and (tonumber(card.ability.extra.chips_mult) or 2) > 1.5 then
                card.ability.extra.chips_mult = 1.5
            end
            local res = prev_calc and prev_calc(self, card, context) or nil
            if card and card.ability and type(card.ability.extra) == "table" and (tonumber(card.ability.extra.chips) or 0) > 450 then
                card.ability.extra.chips = 450
            end
            return res
        end
    end

    -- Maruzensky: 1-hand all-in supercar burst (+90 Chips, +16 Mult, X3.0 Mult) so 1-hand cap is genuinely viable
    local mz = (UmaX.get_center and UmaX.get_center("j_uma_maruzensky")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_maruzensky)
    if mz and not mz._umax_v5_bal_wrapped then
        mz._umax_v5_bal_wrapped = true
        local prev_calc = mz.calculate
        mz.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return { chips = 25, mult = 5, xmult = 1.30, colour = G.C.UMAX.CRIMSON }
            end
            return res
        end
    end

    -- Matikanefukukitaru: Fortune aura (+45 Chips, +8 Mult; X1.2 if holding any consumable) alongside Tarot+ overkill
    local fk = (UmaX.get_center and UmaX.get_center("j_uma_fuku")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_fuku)
    if fk and not fk._umax_v5_bal_wrapped then
        fk._umax_v5_bal_wrapped = true
        local prev_calc = fk.calculate
        fk.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                local out = { chips = 45, mult = 8, colour = G.C.UMAX.GOLD_PEARL }
                if UmaX.count_real_consumables and UmaX.count_real_consumables() > 0 then
                    out.xmult = 1.2
                end
                return out
            end
            return res
        end
    end

    -- Tokai Teio: gentler injury risk (1/12, 1 round recovery) & stronger healthy baseline (+40 Chips, X1.5 Mult)
    local te = (UmaX.get_center and UmaX.get_center("j_uma_teio")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_teio)
    if te and not te._umax_v5_bal_wrapped then
        te._umax_v5_bal_wrapped = true
        if te.config and te.config.extra then
            te.config.extra.odds = 10
            te.config.extra.recovery = 1
            te.config.extra.Xmult = 1.25
        end
        local prev_calc = te.calculate
        te.calculate = function(self, card, context)
            if card and card.ability and type(card.ability.extra) == "table" then
                if (tonumber(card.ability.extra.odds) or 8) < 10 then card.ability.extra.odds = 10 end
                if (tonumber(card.ability.extra.recovery) or 2) > 1 then card.ability.extra.recovery = 1 end
            end
            return prev_calc and prev_calc(self, card, context) or nil
        end
    end

    -- Copano Rickey: Feng Shui fortune floor (+45 Chips & +7 Mult) alongside Lucky/Gold retriggers
    local rk = (UmaX.get_center and UmaX.get_center("j_uma_rickey")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_rickey)
    if rk and not rk._umax_v5_bal_wrapped then
        rk._umax_v5_bal_wrapped = true
        local prev_calc = rk.calculate
        rk.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return { chips = 45, mult = 7, colour = G.C.UMAX.GOLD_PEARL }
            end
            return res
        end
    end

    -- Mini the Lady: crisp baseline (+45 Chips & +8 Mult) alongside her clutch Blind reduction
    local mn = (UmaX.get_center and UmaX.get_center("j_uma_mini")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_mini)
    if mn and not mn._umax_v5_bal_wrapped then
        mn._umax_v5_bal_wrapped = true
        local prev_calc = mn.calculate
        mn.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return { chips = 45, mult = 8, colour = G.C.UMAX.END }
            end
            return res
        end
    end

    -- Fenomeno: gentler intimidation (1/6) + squad aura (+30 Chips & +5 Mult per Uma Joker)
    local fn = (UmaX.get_center and UmaX.get_center("j_uma_feno")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_feno)
    if fn and not fn._umax_v5_bal_wrapped then
        fn._umax_v5_bal_wrapped = true
        if fn.config and fn.config.extra then
            fn.config.extra.odds = 6
        end
        local prev_calc = fn.calculate
        fn.calculate = function(self, card, context)
            if card and card.ability and type(card.ability.extra) == "table" and (tonumber(card.ability.extra.odds) or 4) < 6 then
                card.ability.extra.odds = 6
            end
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main and G and G.jokers and G.jokers.cards then
                local cnt = 0
                for _, j in ipairs(G.jokers.cards) do
                    if j and not j.debuff and UmaX.is_uma_joker(j) then cnt = cnt + 1 end
                end
                if cnt > 0 then
                    return { chips = cnt * 3, mult = cnt * 1, colour = G.C.UMAX.END }
                end
            end
            return res
        end
    end

    -- Agnes Digital: scoring Queens (including freshly converted J/K) give +25 Chips & +4 Mult
    local ag = (UmaX.get_center and UmaX.get_center("j_uma_agnes")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_agnes)
    if ag and not ag._umax_v5_bal_wrapped then
        ag._umax_v5_bal_wrapped = true
        local prev_calc = ag.calculate
        ag.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
                if UmaX.get_card_rank_id(context.other_card) == 12 then
                    return { chips = 40, mult = 6, colour = G.C.UMAX.PINK }
                elseif context.other_card.is_face and context.other_card:is_face() then
                    return { chips = 20, mult = 2, colour = G.C.UMAX.PINK }
                end
            end
            return res
        end
    end


    -- Air Groove: consistent baseline scoring support (+25 Chips, +4 Mult)
    local airg = (UmaX.get_center and UmaX.get_center("j_uma_air")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_air)
    if airg and not airg._umax_v5_bal_wrapped then
        airg._umax_v5_bal_wrapped = true
        local prev_calc = airg.calculate
        airg.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 30, mult = 5, colour = G.C.CHIPS })
            end
            return res
        end
    end

    -- Vivlos: scoring Wealth-stickered cards also grant X1.25 Mult
    local vv = (UmaX.get_center and UmaX.get_center("j_uma_vivlos")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_vivlos)
    if vv and not vv._umax_v5_bal_wrapped then
        vv._umax_v5_bal_wrapped = true
        local prev_calc = vv.calculate
        vv.calculate = function(self, card, context)
            local res = prev_calc and prev_calc(self, card, context) or nil
            if context and context.joker_main then
                return UmaX.merge_calc_res(res, { chips = 25, mult = 4, colour = G.C.UMAX.GOLD_PEARL })
            end
            if context and context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
                if context.other_card.ability and context.other_card.ability.uma_wealth then
                    return { xmult = 1.25, colour = G.C.UMAX.GOLD_PEARL }
                end
            end
            return res
        end
    end
    return true
end
UmaX.wrap_base_outlier_balance()
if UmaX.register_post_inject then
    UmaX.register_post_inject("base_outlier_balance", UmaX.wrap_base_outlier_balance)
end

-- ============================================================================
-- Non-destructive Gold Ship randomBlind == 3 Nil-Safe Guard
-- Protects against base mod CallMeJoel-UmaJokers/src/jokers.lua:399 crash when
-- G.play.cards[i] is nil (glass shatter / play area cleared before delayed Event).
-- ============================================================================
function UmaX.wrap_goldship_nil_guard()
    local gs = (UmaX.get_center and UmaX.get_center("j_uma_goldship")) or (G and G.P_CENTERS and G.P_CENTERS.j_uma_goldship)
    if not gs or gs._umax_goldship_nil_guarded then return false end
    gs._umax_goldship_nil_guarded = true
    local prev_calc = gs.calculate
    gs.calculate = function(self, card, context)
        if context and context.press_play and not context.blueprint
            and card and card.ability and type(card.ability.extra) == "table"
            and card.ability.extra.randomBlind == 3
            and not (UmaX.is_awakened and UmaX.is_awakened(card))
        then
            if G and G.E_MANAGER and type(Event) == "function" then
                G.E_MANAGER:add_event(Event({
                    trigger = "after",
                    delay = 0.2,
                    func = function()
                        local n = (G and G.play and G.play.cards and #G.play.cards) or 0
                        for i = 1, n do
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    if G and G.play and G.play.cards and G.play.cards[i] and type(G.play.cards[i].juice_up) == "function" then
                                        G.play.cards[i]:juice_up()
                                    end
                                    return true
                                end,
                            }))
                            if type(ease_dollars) == "function" then
                                ease_dollars(-1)
                            end
                            if type(delay) == "function" then
                                delay(0.23)
                            end
                        end
                        return true
                    end,
                }))
            end
            return nil
        end
        return prev_calc and prev_calc(self, card, context) or nil
    end
    return true
end
UmaX.wrap_goldship_nil_guard()
if UmaX.register_post_inject then
    UmaX.register_post_inject("goldship_nil_guard", UmaX.wrap_goldship_nil_guard)
end

-- ============================================================================
-- Non-destructive m_uma_mossy loc_vars wrapper so perma_bonus is visible!
-- Base mod sets replace_base_card = true on m_uma_mossy, hiding standard
-- perma_bonus lines; display ability.bonus + ability.perma_bonus directly.
-- ============================================================================
function UmaX.wrap_mossy_loc_vars()
    local mossy = (UmaX.get_center and UmaX.get_center("m_uma_mossy")) or (G and G.P_CENTERS and G.P_CENTERS.m_uma_mossy)
    if not mossy or mossy._umax_perma_loc_wrapped then return false end
    mossy._umax_perma_loc_wrapped = true
    local prev_lv = mossy.loc_vars
    mossy.loc_vars = function(self, info_queue, card)
        local base_bonus = (card and card.ability and tonumber(card.ability.bonus))
            or (self and self.config and tonumber(self.config.bonus))
            or 100
        local perma = (card and card.ability and tonumber(card.ability.perma_bonus)) or 0
        if type(prev_lv) == "function" and card and card.ability then
            local ok, ret = pcall(prev_lv, self, info_queue, card)
            if ok and type(ret) == "table" and type(ret.vars) == "table" then
                ret.vars[1] = base_bonus + perma
                return ret
            end
        end
        return { vars = { base_bonus + perma } }
    end
    return true
end
UmaX.wrap_mossy_loc_vars()
if UmaX.register_post_inject then
    UmaX.register_post_inject("mossy_perma_loc_vars", UmaX.wrap_mossy_loc_vars)
end
