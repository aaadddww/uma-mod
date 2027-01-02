-- UmaSeasonExpanded V3 Module 2: Stamina/Rainbow Training Engine, 4 Star-Scaling Spark Seals,
-- 6 Training Consumables, and 2 Training Booster Packs

local green_spark_retriggers = setmetatable({}, { __mode = "k" })
local green_spark_consumed = setmetatable({}, { __mode = "k" })
local white_spark_discarded_round = setmetatable({}, { __mode = "k" })
local white_spark_destroyed_seen = setmetatable({}, { __mode = "k" })
local seen_training_eor = setmetatable({}, { __mode = "k" })

local function clear_weak_table(tbl)
    for k in pairs(tbl) do tbl[k] = nil end
end

-- ============================================================================
-- 1. Atlases & ConsumableType
-- ============================================================================
SMODS.Atlas({
    key = "umax_seals",
    prefix_config = { key = false },
    path = "umax_seals.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "umax_boosters",
    prefix_config = { key = false },
    path = "umax_boosters.png",
    px = 71,
    py = 95,
})

SMODS.ConsumableType({
    key = "umax_training",
    primary_colour = G.C.UMAX.TRAIN,
    secondary_colour = G.C.UMAX.TRAIN_LIGHT,
    collection_rows = { 3, 3 },
    shop_rate = 0.9,
    default = "c_umax_train_speed",
})

-- ============================================================================
-- 2. Star-Scaling Spark Seal Helpers (1* -> 2* -> 3*)
-- ============================================================================
UmaX.SPARK_SEALS = {
    "umax_blue_spark",
    "umax_red_spark",
    "umax_green_spark",
    "umax_white_spark",
}

local SPARK_SEAL_SET = {
    umax_blue_spark = true,
    umax_red_spark = true,
    umax_green_spark = true,
    umax_white_spark = true,
}

function UmaX.is_spark_seal(seal_key)
    return type(seal_key) == "string" and SPARK_SEAL_SET[seal_key] == true
end

function UmaX.get_spark_star(card)
    if not (card and card.ability) then return 1 end
    local s = math.floor(tonumber(card.ability.umax_spark_star) or 1)
    if s < 1 then return 1 end
    if s > 3 then return 3 end
    return s
end

function UmaX.spark_star_str(star)
    local s = math.max(1, math.min(3, math.floor(tonumber(star) or 1)))
    if s == 3 then return UmaX.loc_text("★★★", "***")
    elseif s == 2 then return UmaX.loc_text("★★", "**")
    else return UmaX.loc_text("★", "*") end
end

function UmaX.set_spark_seal(card, seal_key, star)
    if not (card and seal_key) then return false end
    if type(card.set_seal) == "function" then
        local ok = pcall(card.set_seal, card, seal_key, nil, true)
        if not ok or card.seal ~= seal_key then
            card.seal = seal_key
        end
    else
        card.seal = seal_key
    end
    card.ability = card.ability or {}
    card.ability.umax_spark_star = math.max(1, math.min(3, math.floor(tonumber(star) or 1)))
    return true
end

function UmaX.random_spark_seal(seed_tag)
    local idx = 1
    if type(pseudorandom) == "function" then
        idx = pseudorandom(seed_tag or "umax_rand_spark", 1, #UmaX.SPARK_SEALS)
    end
    return UmaX.SPARK_SEALS[idx] or "umax_blue_spark"
end

local function get_card_edition_key(card)
    if not (card and card.edition) then return nil end
    if type(card.edition) == "string" then return card.edition end
    if type(card.edition) == "table" then
        if type(card.edition.key) == "string" then return card.edition.key end
        if card.edition.foil then return "e_foil" end
        if card.edition.holo then return "e_holo" end
        if card.edition.polychrome then return "e_polychrome" end
        if card.edition.negative then return "e_negative" end
    end
    return nil
end

local function apply_edition_safe(card, ed_key)
    if not (card and ed_key) then return false end
    if type(card.set_edition) == "function" then
        local ok = pcall(card.set_edition, card, ed_key, true, true)
        if ok and card.edition then return true end
    end
    card.edition = {
        key = ed_key,
        foil = (ed_key == "e_foil"),
        holo = (ed_key == "e_holo"),
        polychrome = (ed_key == "e_polychrome"),
        negative = (ed_key == "e_negative"),
    }
    return true
end

local function apply_enh_safe(card, enh_key)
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

local function raise_card_rank_safe(card)
    if not card or not card.base then return false end
    local id = card.get_id and card:get_id() or card.base.id
    if type(id) ~= "number" or id < 2 or id > 14 then return false end
    local next_id = (id == 14) and 2 or (id + 1)
    local rank_codes = {
        [2] = "2", [3] = "3", [4] = "4", [5] = "5", [6] = "6", [7] = "7", [8] = "8",
        [9] = "9", [10] = "T", [11] = "J", [12] = "Q", [13] = "K", [14] = "A",
    }
    local suit_codes = { Spades = "S", Hearts = "H", Clubs = "C", Diamonds = "D" }
    local sc = suit_codes[card.base.suit or "Hearts"] or "H"
    local rc = rank_codes[next_id] or "A"
    local p_card = G and G.P_CARDS and G.P_CARDS[sc .. "_" .. rc]
    if p_card and type(card.set_base) == "function" then
        pcall(card.set_base, card, p_card)
        return true
    end
    local rank_names = {
        [2] = "2", [3] = "3", [4] = "4", [5] = "5", [6] = "6", [7] = "7", [8] = "8",
        [9] = "9", [10] = "10", [11] = "Jack", [12] = "Queen", [13] = "King", [14] = "Ace",
    }
    card.base.id = next_id
    card.base.value = rank_names[next_id] or tostring(next_id)
    card.base.nominal = (next_id <= 10) and next_id or (next_id == 14 and 11 or 10)
    return true
end

local function ensure_seal_registry(key, obj)
    if G and G.P_SEALS and not G.P_SEALS[key] and obj then
        G.P_SEALS[key] = obj
    end
end

local function is_seal_play_scoring(card, context)
    if not (card and context) then return false end
    if context.main_scoring and context.cardarea == G.play then return true end
    if context.individual and context.cardarea == G.play and context.other_card == card then return true end
    return false
end

local function is_seal_hand_scoring(card, context)
    if not (card and context) then return false end
    if context.main_scoring and context.cardarea == G.hand and not context.end_of_round then return true end
    if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card == card then return true end
    return false
end

-- White Spark Inheritance Helper (Discard & Destroy)
function UmaX.inherit_white_spark(card, reason, exclude_map)
    if not card or card.seal ~= "umax_white_spark" then return nil end
    if card._umax_ramonu_protected or UmaX._ramonu_reentry or card._umax_bloodline_breeding then return nil end

    if reason == "discard" then
        if white_spark_discarded_round[card] then return nil end
        white_spark_discarded_round[card] = true
    elseif reason == "destroy" then
        if white_spark_destroyed_seen[card] then return nil end
        white_spark_destroyed_seen[card] = true
    end

    local star = UmaX.get_spark_star(card)
    local enh_key = UmaX.get_card_enhancement_key(card)
    local ed_key = get_card_edition_key(card)
    local perma = (card.ability and tonumber(card.ability.perma_bonus)) or 0

    local pool = {}
    if G and G.hand and G.hand.cards then
        for _, hc in ipairs(G.hand.cards) do
            if hc and hc ~= card and not (exclude_map and exclude_map[hc]) and not hc.removed then
                pool[#pool + 1] = hc
            end
        end
    end
    if #pool == 0 and reason == "destroy" and G and G.deck and G.deck.cards then
        for _, dc in ipairs(G.deck.cards) do
            if dc and dc ~= card and not (exclude_map and exclude_map[dc]) and not dc.removed then
                pool[#pool + 1] = dc
            end
        end
    end
    if #pool == 0 then return nil end

    local function pick_target(candidates, seed)
        if #candidates == 0 then return nil end
        local idx = 1
        if #candidates > 1 and type(pseudorandom) == "function" then
            idx = pseudorandom(seed, 1, #candidates)
        end
        return candidates[idx] or candidates[1]
    end

    local inherited_target = nil
    -- Transfer enhancement if source has one
    if enh_key then
        local no_enh = {}
        for _, c in ipairs(pool) do
            if UmaX.is_unenhanced(c) then no_enh[#no_enh + 1] = c end
        end
        local t = pick_target(no_enh, "umax_wspark_enh")
        if t then
            apply_enh_safe(t, enh_key)
            inherited_target = inherited_target or t
        end
    end

    -- Transfer edition if source has one
    if ed_key then
        local no_ed = {}
        for _, c in ipairs(pool) do
            if not get_card_edition_key(c) then no_ed[#no_ed + 1] = c end
        end
        local t = pick_target(no_ed, "umax_wspark_ed")
        if t then
            apply_edition_safe(t, ed_key)
            inherited_target = inherited_target or t
        end
    end

    local fallback_target = inherited_target or pick_target(pool, "umax_wspark_fb")
    if not fallback_target then return nil end

    -- 2* & 3*: also pass half of perma_bonus (on non-Bloodline destroy, or on any discard; on Bloodline destroy Bloodline handles full 100% perma_bonus!)
    local is_bloodline_destroy = (reason == "destroy" and UmaX.get_selected_back_key() == "b_umax_spark_bloodline")
    if star >= 2 and perma > 0 and not is_bloodline_destroy then
        local half = math.floor(perma / 2)
        if half > 0 then
            fallback_target.ability = fallback_target.ability or {}
            fallback_target.ability.perma_bonus = (tonumber(fallback_target.ability.perma_bonus) or 0) + half
        end
    end

    -- 3* on destroy: upgrade target's spark star +1* (or attach 1* white spark if none)
    if reason == "destroy" and star >= 3 then
        if UmaX.is_spark_seal(fallback_target.seal) then
            local cur_s = UmaX.get_spark_star(fallback_target)
            fallback_target.ability = fallback_target.ability or {}
            fallback_target.ability.umax_spark_star = math.min(3, cur_s + 1)
        elseif not fallback_target.seal then
            UmaX.set_spark_seal(fallback_target, "umax_white_spark", 1)
        end
    end

    return fallback_target
end

-- ============================================================================
-- 3. 4 Reworked V2-Aligned Factor Seals (SMODS.Seal)
-- ============================================================================

-- 3.1 Blue Spark Seal (umax_blue_spark): +4 / +8 / +15 perma chips when scoring
local blue_seal_obj = SMODS.Seal({
    key = "umax_blue_spark",
    prefix_config = { key = false },
    atlas = "umax_seals",
    pos = { x = 0, y = 0 },
    badge_colour = G.C.UMAX.BLUE_SPARK,
    config = {},
    loc_vars = function(self, info_queue, card)
        local star = UmaX.get_spark_star(card)
        local vals = { 4, 8, 15 }
        return { vars = { UmaX.spark_star_str(star), vals[star] or 4 } }
    end,
    calculate = function(self, card, context)
        if not (card and not card.debuff and context) then return end
        if is_seal_play_scoring(card, context) then
            local star = UmaX.get_spark_star(card)
            local gain = (star == 3 and 15) or (star == 2 and 8) or 4
            card.ability = card.ability or {}
            card.ability.perma_bonus = (tonumber(card.ability.perma_bonus) or 0) + gain
            return {
                message = localize({ type = "variable", key = "a_chips", vars = { gain } }),
                colour = G.C.UMAX.BLUE_SPARK,
            }
        end
    end,
})
ensure_seal_registry("umax_blue_spark", blue_seal_obj)

-- 3.2 Red Spark Seal (umax_red_spark): 1* +4 Mult | 2* +4 Mult & X1.15 | 3* +6 Mult & X1.30 & 1/3 copy enh to right plain card
local red_seal_obj = SMODS.Seal({
    key = "umax_red_spark",
    prefix_config = { key = false },
    atlas = "umax_seals",
    pos = { x = 1, y = 0 },
    badge_colour = G.C.UMAX.RED_SPARK,
    config = {},
    loc_vars = function(self, info_queue, card)
        local star = UmaX.get_spark_star(card)
        local num, den = UmaX.safe_prob_vars(card, 1, 3, "umax_red_spark_spread")
        local eff_txt = (star == 3 and "+6&X1.3") or (star == 2 and "+4&X1.15") or "+4"
        return { vars = { UmaX.spark_star_str(star), eff_txt, num, den } }
    end,
    calculate = function(self, card, context)
        if not (card and not card.debuff and context) then return end
        if is_seal_play_scoring(card, context) then
            local star = UmaX.get_spark_star(card)
            if star == 1 then
                return { mult = 4, colour = G.C.UMAX.RED_SPARK }
            elseif star == 2 then
                return { mult = 4, xmult = 1.15, colour = G.C.UMAX.RED_SPARK }
            else
                -- 3*: +6 Mult & X1.30 + 1/3 chance to copy enhancement to right-adjacent unenhanced scoring card
                local enh = UmaX.get_card_enhancement_key(card)
                if enh and type(context.scoring_hand) == "table"
                    and SMODS and SMODS.pseudorandom_probability
                    and SMODS.pseudorandom_probability(card, "umax_red_spark_spread", 1, 3, "umax_red_spark_spread")
                then
                    for i = 1, #context.scoring_hand - 1 do
                        if context.scoring_hand[i] == card then
                            local right = context.scoring_hand[i + 1]
                            if right and UmaX.is_unenhanced(right) then
                                apply_enh_safe(right, enh)
                                if type(right.juice_up) == "function" then pcall(right.juice_up, right, 0.3, 0.3) end
                            end
                            break
                        end
                    end
                end
                return { mult = 6, xmult = 1.30, colour = G.C.UMAX.RED_SPARK }
            end
        end
    end,
})
ensure_seal_registry("umax_red_spark", red_seal_obj)

-- 3.3 Green Spark Seal (umax_green_spark): 1/4 | 1/3 | 1/2 chance to retrigger leftmost copyable Uma once
local green_seal_obj = SMODS.Seal({
    key = "umax_green_spark",
    prefix_config = { key = false },
    atlas = "umax_seals",
    pos = { x = 2, y = 0 },
    badge_colour = G.C.UMAX.GREEN_SPARK,
    config = {},
    loc_vars = function(self, info_queue, card)
        local star = UmaX.get_spark_star(card)
        local odds = (star == 3 and 2) or (star == 2 and 3) or 4
        local num, den = UmaX.safe_prob_vars(card, 1, odds, "umax_green_spark")
        return { vars = { UmaX.spark_star_str(star), num, den } }
    end,
    calculate = function(self, card, context)
        if not (card and not card.debuff and context) then return end
        if is_seal_play_scoring(card, context) then
            local star = UmaX.get_spark_star(card)
            local odds = (star == 3 and 2) or (star == 2 and 3) or 4
            if SMODS and SMODS.pseudorandom_probability
                and SMODS.pseudorandom_probability(card, "umax_green_spark", 1, odds, "umax_green_spark")
            then
                local target_uma = UmaX.get_leftmost_copyable_uma()
                if target_uma then
                    green_spark_retriggers[target_uma] = (green_spark_retriggers[target_uma] or 0) + 1
                    return {
                        message = UmaX.safe_localize("umax_green_spark_retrigger", "固有连携！+1触发", "Unique Link! +1 Trigger"),
                        colour = G.C.UMAX.GREEN_SPARK,
                    }
                end
            end
        end
    end,
})
ensure_seal_registry("umax_green_spark", green_seal_obj)

-- 3.4 White Spark Seal (umax_white_spark): Held +15/+30/+50 Chips; Discard/Destroy inheritance
local white_seal_obj = SMODS.Seal({
    key = "umax_white_spark",
    prefix_config = { key = false },
    atlas = "umax_seals",
    pos = { x = 3, y = 0 },
    badge_colour = G.C.UMAX.WHITE_SPARK,
    config = {},
    loc_vars = function(self, info_queue, card)
        local star = UmaX.get_spark_star(card)
        local held_chips = (star == 3 and 50) or (star == 2 and 30) or 15
        return { vars = { UmaX.spark_star_str(star), held_chips } }
    end,
    calculate = function(self, card, context)
        if not (card and context) then return end
        if not card.debuff and is_seal_hand_scoring(card, context) then
            local star = UmaX.get_spark_star(card)
            local held_chips = (star == 3 and 50) or (star == 2 and 30) or 15
            return { chips = held_chips, colour = G.C.UMAX.WHITE_SPARK }
        end

        if context.discard and (context.other_card == nil or context.other_card == card) then
            local exclude = {}
            if type(context.full_hand) == "table" then
                for _, c in ipairs(context.full_hand) do
                    if c then exclude[c] = true end
                end
            end
            UmaX.inherit_white_spark(card, "discard", exclude)
            return nil
        end

        -- Note: Real Steamodded dispatches context.destroy_card on EVERY card in G.play/G.hand
        -- merely to query whether it should be destroyed; actual destruction is handled by
        -- context.remove_playing_cards in v3_training_engine (below) so living cards never fake-inherit.
    end,
})
ensure_seal_registry("umax_white_spark", white_seal_obj)

-- ============================================================================
-- 4. Tracen Stamina & Rainbow Training Engine (Deck 2: b_umax_tracen_season)
-- ============================================================================
function UmaX.is_tracen_deck()
    return UmaX.get_selected_back_key() == "b_umax_tracen_season"
end

function UmaX.find_leftmost_unawakened_uma()
    if not (G and G.jokers and G.jokers.cards) then return nil end
    for _, j in ipairs(G.jokers.cards) do
        if j and not j.debuff and not j.getting_sliced
            and UmaX.get_awakening_def and UmaX.get_awakening_def(j)
            and not UmaX.is_awakened(j)
        then
            return j
        end
    end
    return nil
end

function UmaX.heal_overtrain_injuries()
    if not (G and G.jokers and G.jokers.cards) then return 0 end
    local healed = 0
    for _, j in ipairs(G.jokers.cards) do
        if j and j.ability and j.ability.umax_overtrain_injured then
            j.ability.umax_overtrain_injured = nil
            if type(j.ability.debuff_sources) == "table" then
                j.ability.debuff_sources.umax_overtrain_injury = nil
            end
            if type(j._debuff_sources) == "table" then
                j._debuff_sources.umax_overtrain_injury = nil
            end
            if SMODS and type(SMODS.debuff_card) == "function" then
                pcall(SMODS.debuff_card, j, false, "umax_overtrain_injury")
            else
                local has_other = (type(j.ability.debuff_sources) == "table" and next(j.ability.debuff_sources) ~= nil)
                    or (type(j._debuff_sources) == "table" and next(j._debuff_sources) ~= nil)
                if not has_other then
                    j.debuff = false
                end
            end
            healed = healed + 1
        end
    end
    return healed
end

function UmaX.recover_stamina(reason)
    local st = UmaX.ensure_state()
    if not st then return false end
    st.stamina_state = "fresh"
    UmaX.heal_overtrain_injuries()
    return true
end

function UmaX.get_stamina_display_text()
    local st = UmaX.ensure_state()
    if not UmaX.is_tracen_deck() then
        return UmaX.loc_text("通用模式", "Standard")
    end
    if st and st.stamina_state == "tired" then
        return UmaX.safe_localize("umax_stamina_tired", "疲惫(彩圈赌训)", "Tired (Rainbow Gamble)")
    end
    return UmaX.safe_localize("umax_stamina_fresh", "充沛(稳健成功)", "Fresh (Guaranteed)")
end

local function buff_random_hand_card_chips(amount, seed_tag)
    if not (G and G.hand and G.hand.cards and #G.hand.cards > 0) then return nil end
    local idx = 1
    if #G.hand.cards > 1 and type(pseudorandom) == "function" then
        idx = pseudorandom(seed_tag or "umax_train_fallback", 1, #G.hand.cards)
    end
    local t = G.hand.cards[idx] or G.hand.cards[1]
    if t then
        t.ability = t.ability or {}
        t.ability.perma_bonus = (tonumber(t.ability.perma_bonus) or 0) + (amount or 15)
    end
    return t
end

-- Find leftmost owned non-debuffed Uma Joker (prefers unawakened Uma first; falls back to leftmost Uma
-- so awakened Aces STILL receive permanent training stat growth!)
function UmaX.find_training_target_uma()
    local unawake = UmaX.find_leftmost_unawakened_uma and UmaX.find_leftmost_unawakened_uma() or nil
    if unawake then return unawake end
    if not (G and G.jokers and G.jokers.cards) then return nil end
    for _, j in ipairs(G.jokers.cards) do
        if j and not j.debuff and not j.getting_sliced and UmaX.is_uma_joker(j) then
            return j
        end
    end
    return nil
end

-- Apply tangible permanent raising stats to the trained Uma (works before AND after Awakening!)
function UmaX.apply_tracen_uma_growth(uma_card, train_kind, mult_factor)
    if not (uma_card and uma_card.ability) then return false end
    if type(uma_card.ability.extra) ~= "table" then uma_card.ability.extra = {} end
    local ex = uma_card.ability.extra
    local f = math.max(1, tonumber(mult_factor) or 1)
    local kind = train_kind or "speed"
    local msg = nil
    local col = G.C.UMAX.TRAIN

    if kind == "speed" then
        local add_c = 4 * f
        ex.umax_train_chips = (tonumber(ex.umax_train_chips) or 0) + add_c
        msg = UmaX.loc_text("育成 +" .. tostring(add_c) .. "筹！", "Train +" .. tostring(add_c) .. " Chips!")
        col = G.C.CHIPS or G.C.UMAX.BLUE_SPARK
    elseif kind == "stamina" then
        local add_m = 1 * f
        ex.umax_train_mult = (tonumber(ex.umax_train_mult) or 0) + add_m
        msg = UmaX.loc_text("育成 +" .. tostring(add_m) .. "倍！", "Train +" .. tostring(add_m) .. " Mult!")
        col = G.C.MULT or G.C.UMAX.RED_SPARK
    elseif kind == "power" then
        local add_c = 4 * f
        local add_m = 1 * f
        ex.umax_train_chips = (tonumber(ex.umax_train_chips) or 0) + add_c
        ex.umax_train_mult = (tonumber(ex.umax_train_mult) or 0) + add_m
        msg = UmaX.loc_text("育成 +" .. tostring(add_c) .. "筹+" .. tostring(add_m) .. "倍！", "Train +" .. tostring(add_c) .. "/+" .. tostring(add_m) .. "!")
        col = G.C.UMAX.GOLD_PEARL
    elseif kind == "wit" then
        local max_tx = 0.20
        local cur_tx = tonumber(ex.umax_train_xmult) or 0
        local add_x = 0.02 * f
        local next_tx = math.min(max_tx, math.floor((cur_tx + add_x) * 100 + 0.5) / 100)
        local gained_x = math.floor((next_tx - cur_tx) * 100 + 0.5) / 100
        ex.umax_train_xmult = next_tx
        if gained_x > 0 then
            msg = UmaX.loc_text(string.format("育成 +X%.2f！", gained_x), string.format("Train +X%.2f!", gained_x))
        else
            msg = UmaX.loc_text("智训已达上限(X1.5)", "Wit Cap (X1.5)")
        end
        col = G.C.UMAX.GREEN_SPARK
    end

    if type(uma_card.juice_up) == "function" then pcall(uma_card.juice_up, uma_card, 0.5, 0.5) end
    if msg and SMODS and SMODS.calculate_effect then
        pcall(SMODS.calculate_effect, { message = msg, colour = col }, uma_card)
    end
    return true
end

function UmaX.trigger_tracen_training(source_card, train_kind)
    if not UmaX.is_tracen_deck() then return "inactive" end
    local st = UmaX.ensure_state()
    if not st then return "inactive" end

    local function apply_success(prog_gain, stat_mult, bonus_dollars, is_rainbow)
        local target_awake = UmaX.find_leftmost_unawakened_uma and UmaX.find_leftmost_unawakened_uma() or nil
        local target_stat = target_awake or UmaX.find_training_target_uma()
        -- Pace awakening acceleration: Ante 1 trains stats only; Ante 2+ allows max +1 Fresh and +1 Rainbow awakening boost per Ante!
        local cur_ante = (G and G.GAME and G.GAME.round_resets and tonumber(G.GAME.round_resets.ante)) or 1
        local eff_prog = 0
        if prog_gain > 0 and cur_ante >= 2 then
            if is_rainbow then
                if st.ante_tracen_rainbow_awake ~= cur_ante then
                    st.ante_tracen_rainbow_awake = cur_ante
                    eff_prog = 1
                end
            else
                if st.ante_tracen_fresh_awake ~= cur_ante then
                    st.ante_tracen_fresh_awake = cur_ante
                    eff_prog = 1
                end
            end
        end
        if target_awake and eff_prog > 0 then
            UmaX.advance_awakening(target_awake, eff_prog)
        end
        if target_stat then
            UmaX.apply_tracen_uma_growth(target_stat, train_kind, stat_mult)
        else
            buff_random_hand_card_chips(20 * stat_mult, "umax_train_fallback")
        end
        if bonus_dollars and bonus_dollars > 0 then
            UmaX.give_dollars(bonus_dollars)
        end
    end

    -- Guaranteed Rainbow Crit primed by Recreation while Fresh
    if st.next_train_guaranteed_rainbow then
        st.next_train_guaranteed_rainbow = false
        st.round_rainbow_crits = (tonumber(st.round_rainbow_crits) or 0) + 1
        apply_success(1, 1, 0, true)
        st.stamina_state = "tired"
        return "rainbow_guaranteed"
    end

    if st.stamina_state ~= "tired" then
        -- Fresh: 100% steady +1 awakening progress (Ante 2+, 1/ante) + 1x raising stat growth, becomes Tired
        apply_success(1, 1, 0, false)
        st.stamina_state = "tired"
        return "fresh_success"
    end

    -- Tired: Rainbow Training Gamble (1/3 base odds -> 2/3 with Agnes Tachyon / Chrono Genesis; max 2 Rainbow crits/round)
    local success = false
    if SMODS and SMODS.pseudorandom_probability then
        success = SMODS.pseudorandom_probability(source_card, "umax_rainbow_train", 1, 5, "umax_rainbow_train")
    else
        success = (pseudorandom and pseudorandom("umax_rainbow_train") < (1 / 5)) or false
    end

    if success then
        local crits = tonumber(st.round_rainbow_crits) or 0
        if crits < 1 then
            st.round_rainbow_crits = crits + 1
            apply_success(1, 1, 0, true)
            return "rainbow_success"
        else
            apply_success(0, 1, 0, false)
            return "rainbow_capped"
        end
    else
        -- Overtrain Injury: debuff 1 random non-debuffed Uma joker until EOR (notifies Teio/Messiah/Kris S!)
        if G and G.jokers and G.jokers.cards then
            local candidates = {}
            for _, j in ipairs(G.jokers.cards) do
                if j and not j.debuff and not j.getting_sliced and UmaX.is_uma_joker(j) then
                    candidates[#candidates + 1] = j
                end
            end
            if #candidates > 0 then
                local idx = 1
                if #candidates > 1 and type(pseudorandom) == "function" then
                    idx = pseudorandom("umax_overtrain_target", 1, #candidates)
                end
                local victim = candidates[idx] or candidates[1]
                if victim then
                    victim.ability = victim.ability or {}
                    victim.ability.umax_overtrain_injured = true
                    if SMODS and type(SMODS.debuff_card) == "function" then
                        SMODS.debuff_card(victim, true, "umax_overtrain_injury")
                    else
                        victim.debuff = true
                    end
                    -- If Awakened Tokai Teio absorbed the debuff, victim is not actually debuffed
                    if not victim.debuff then
                        victim.ability.umax_overtrain_injured = nil
                    end
                end
            end
        end
        return "overtrain_fail"
    end
end

-- Attach compact permanent Training Stats tooltip to any Uma Joker that received Tracen training growth
function UmaX.apply_training_stats_tooltips()
    local function wrap_table(tbl)
        if type(tbl) ~= "table" then return end
        for k, center in pairs(tbl) do
            if type(k) == "string" and center and center.set == "Joker"
                and not center._umax_v31_train_tooltip_wrapped
                and UmaX.is_uma_joker_key and UmaX.is_uma_joker_key(k)
            then
                center._umax_v31_train_tooltip_wrapped = true
                local orig_lv = center.loc_vars
                center.loc_vars = function(self, info_queue, card)
                    local ret = orig_lv and orig_lv(self, info_queue, card) or { vars = {} }
                    if info_queue and card and card.ability and type(card.ability.extra) == "table" then
                        local ex = card.ability.extra
                        local tc = tonumber(ex.umax_train_chips) or 0
                        local tm = tonumber(ex.umax_train_mult) or 0
                        local tx = tonumber(ex.umax_train_xmult) or 0
                        if tc > 0 or tm > 0 or tx > 0 then
                            info_queue[#info_queue + 1] = {
                                set = "Other",
                                key = "umax_training_stats",
                                vars = { tc, tm, string.format("%.1f", 1 + tx) },
                            }
                        end
                    end
                    return ret
                end
            end
        end
    end
    wrap_table(G and G.P_CENTERS)
    wrap_table(SMODS and SMODS.Centers)
end
UmaX.apply_training_stats_tooltips()
if UmaX.register_post_inject then
    UmaX.register_post_inject("uma_train_stats_tooltip", UmaX.apply_training_stats_tooltips)
end

-- Awakening Milestone Callback (Deck 2 ONLY, idempotent via st.training_milestones_claimed)
function UmaX.on_uma_awakened(card)
    if not UmaX.is_tracen_deck() then return end
    local st = UmaX.ensure_state()
    if not st then return end
    st.training_milestones_claimed = st.training_milestones_claimed or {}
    local cnt = tonumber(st.awakened_count) or 0

    -- Milestone 1 (1 awakened): permanent +1 consumable slot
    if cnt >= 1 and not st.training_milestones_claimed.m1 then
        st.training_milestones_claimed.m1 = true
        if G and G.consumeables then
            UmaX.change_area_limit(G.consumeables, 1)
        end
    end

    -- Milestone 2 (2 awakened): permanent +1 joker slot (reclaims 5th slot!)
    if cnt >= 2 and not st.training_milestones_claimed.m2 then
        st.training_milestones_claimed.m2 = true
        if G and G.jokers then
            UmaX.change_area_limit(G.jokers, 1)
        end
    end

    -- Milestone 3 (3+ awakened): activate Tracen Ace Aura (each awakened Uma gives X1.25 on joker_main)
    if cnt >= 3 and not st.training_milestones_claimed.m3 then
        st.training_milestones_claimed.m3 = true
    end
end

-- ============================================================================
-- 5. Global Calculator for Seals & Tracen Training Engine
-- ============================================================================
UmaX.register_global_calculator("v3_training_engine", function(context)
    if not context then return nil end

    if context.setting_blind then
        clear_weak_table(white_spark_discarded_round)
        clear_weak_table(green_spark_retriggers)
        clear_weak_table(green_spark_consumed)
        local st_r = UmaX.ensure_state()
        if st_r then
            st_r.round_rainbow_crits = 0
            st_r.round_tracen_fresh_awake = false
            st_r.round_tracen_rainbow_awake = false
        end
    end

    if context.before then
        clear_weak_table(green_spark_retriggers)
        clear_weak_table(green_spark_consumed)
    end

    if context.after then
        clear_weak_table(green_spark_retriggers)
        clear_weak_table(green_spark_consumed)
    end

    -- Green Spark Seal joker retrigger bridge
    if context.retrigger_joker_check and not context.retrigger_joker and context.other_card then
        local oc = context.other_context
        local target = context.other_card
        local reps = green_spark_retriggers[target] or 0
        if reps > 0 and oc and oc.joker_main and not green_spark_consumed[target] then
            green_spark_consumed[target] = true
            return {
                message = localize("k_again_ex"),
                repetitions = reps,
                card = target,
            }
        end
    end

    -- White Spark Seal destroy broadcast fallback
    if context.remove_playing_cards and type(context.removed) == "table" then
        local exclude = {}
        for _, rc in ipairs(context.removed) do
            if rc then exclude[rc] = true end
        end
        for _, rc in ipairs(context.removed) do
            if rc and rc.seal == "umax_white_spark" then
                UmaX.inherit_white_spark(rc, "destroy", exclude)
            end
        end
    end

    -- Keep Jokers cured by Recreation protected from Boss Blind re-debuff until end of round
    if context.debuff_card and context.debuff_card.ability and context.debuff_card.ability.umax_recreation_cured_round then
        return { prevent_debuff = true }
    end

    -- Tracen Deck: Skip Blind restores Fresh stamina & cures Overtrain Injury
    if context.skip_blind and UmaX.is_tracen_deck() then
        UmaX.recover_stamina("skip_blind")
    end

    -- Tracen Deck: Permanent Trained Uma Raising Stats + Milestone 3 Ace Aura on mod main_scoring
    if UmaX.is_mod_main_scoring(context) then
        local head, tail = nil, nil
        local function append_node(node)
            if not head then
                head = node
                tail = node
            else
                tail.extra = node
                tail = node
            end
        end

        -- 1. Individual permanent raising stats on each trained Uma Joker
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                if j and not j.debuff and not j.getting_sliced and UmaX.is_uma_joker(j)
                    and j.ability and type(j.ability.extra) == "table"
                then
                    local ex = j.ability.extra
                    local tc = tonumber(ex.umax_train_chips) or 0
                    local tm = tonumber(ex.umax_train_mult) or 0
                    local tx = tonumber(ex.umax_train_xmult) or 0
                    if tc > 0 or tm > 0 or tx > 0 then
                        local n = { message_card = j, colour = G.C.UMAX.TRAIN }
                        if tc > 0 then n.chips = tc end
                        if tm > 0 then n.mult = tm end
                        if tx > 0 then n.xmult = 1 + tx end
                        append_node(n)
                    end
                end
            end
        end

        -- 2. Tracen Deck Milestone 3: Ace Aura (each awakened Uma grants X1.10, capped at 3 Umas)
        if UmaX.is_tracen_deck() then
            local st = UmaX.ensure_state()
            if st and ((st.awakened_count or 0) >= 3 or (st.training_milestones_claimed and st.training_milestones_claimed.m3)) then
                local awake_on_board = 0
                if G and G.jokers and G.jokers.cards then
                    for _, j in ipairs(G.jokers.cards) do
                        if j and not j.debuff and UmaX.is_uma_joker(j) and UmaX.is_awakened(j) then
                            awake_on_board = awake_on_board + 1
                        end
                    end
                end
                if awake_on_board > 0 then
                    append_node({
                        xmult = 1.10 ^ math.min(3, awake_on_board),
                        message = UmaX.safe_localize("umax_tracen_ace_aura", "特雷森王牌光环！", "Tracen Ace Aura!"),
                        colour = G.C.UMAX.AWAKE,
                    })
                end
            end
        end

        if head then return head end
    end

    -- Non-Tracen / switched-away deck safety: heal lingering overtrain injuries if no longer on Tracen deck
    -- Guard against context.debuff_card so we never re-enter SMODS.debuff_card inside SMODS.recalc_debuff!
    if not context.debuff_card and not UmaX.is_tracen_deck() and G and G.jokers and G.jokers.cards then
        UmaX.heal_overtrain_injuries()
    end

    -- End of Round: heal overtrain injuries & clear Recreation round shields; Boss win restores stamina to Fresh
    if UmaX.is_end_of_round_main(context) and not seen_training_eor[context] then
        seen_training_eor[context] = true
        local st_e = UmaX.ensure_state()
        if st_e then st_e.round_rainbow_crits = 0 end
        UmaX.heal_overtrain_injuries()
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                if j and j.ability and j.ability.umax_recreation_cured_round then
                    j.ability.umax_recreation_cured_round = nil
                end
            end
        end
        if UmaX.is_tracen_deck() and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            UmaX.recover_stamina("boss_defeated")
        end
    end

    return nil
end)

-- ============================================================================
-- 6. 6 Training Consumables (set = "umax_training", umax_consumables y = 1)
-- ============================================================================
local function can_use_train_highlighted(card, default_max)
    if not (G and G.hand and G.hand.highlighted) then return false end
    local max_h = (card and card.ability and card.ability.max_highlighted) or default_max or 1
    local cnt = #G.hand.highlighted
    return cnt >= 1 and cnt <= max_h
end

local function finish_train_hand()
    if G and G.hand and type(G.hand.unhighlight_all) == "function" then
        G.hand:unhighlight_all()
    end
end

local function queue_seal_info(info_queue, seal_key)
    if not (info_queue and G and G.P_SEALS and G.P_SEALS[seal_key]) then return end
    local seal_obj = G.P_SEALS[seal_key]
    local vars = {}
    if type(seal_obj.loc_vars) == "function" then
        local ok, res = pcall(seal_obj.loc_vars, seal_obj, {}, nil)
        if ok and type(res) == "table" and type(res.vars) == "table" then
            vars = res.vars
        end
    end
    info_queue[#info_queue + 1] = { key = seal_key .. "_seal", set = "Other", vars = vars }
end

-- 1. Speed Training (c_umax_train_speed, $3): 1* Blue Spark + +8 perma chips (+ Tracen Training)
SMODS.Consumable({
    key = "train_speed",
    set = "umax_training",
    cost = 3,
    atlas = "umax_consumables",
    pos = { x = 0, y = 1 },
    config = { max_highlighted = 1, extra = { perma_chips = 8 } },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 1
        local chips = (card and card.ability and card.ability.extra and card.ability.extra.perma_chips) or self.config.extra.perma_chips or 8
        queue_seal_info(info_queue, "umax_blue_spark")
        return { vars = { max_h, chips, UmaX.get_stamina_display_text() } }
    end,
    can_use = function(self, card)
        return can_use_train_highlighted(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted) then return end
        local chips = (card and card.ability and card.ability.extra and card.ability.extra.perma_chips) or self.config.extra.perma_chips or 8
        for _, target in ipairs(G.hand.highlighted) do
            if target then
                UmaX.set_spark_seal(target, "umax_blue_spark", 1)
                target.ability = target.ability or {}
                target.ability.perma_bonus = (tonumber(target.ability.perma_bonus) or 0) + chips
                if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
            end
        end
        UmaX.trigger_tracen_training(card, "speed")
        finish_train_hand()
    end,
})

-- 2. Stamina Training (c_umax_train_stamina, $3): 1* Red Spark + +1 discard if in blind (+ Tracen Training)
SMODS.Consumable({
    key = "train_stamina",
    set = "umax_training",
    cost = 3,
    atlas = "umax_consumables",
    pos = { x = 1, y = 1 },
    config = { max_highlighted = 1, extra = { extra_discards = 1 } },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 1
        local disc = (card and card.ability and card.ability.extra and card.ability.extra.extra_discards) or self.config.extra.extra_discards or 1
        queue_seal_info(info_queue, "umax_red_spark")
        return { vars = { max_h, disc, UmaX.get_stamina_display_text() } }
    end,
    can_use = function(self, card)
        return can_use_train_highlighted(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted) then return end
        local disc = (card and card.ability and card.ability.extra and card.ability.extra.extra_discards) or self.config.extra.extra_discards or 1
        for _, target in ipairs(G.hand.highlighted) do
            if target then
                UmaX.set_spark_seal(target, "umax_red_spark", 1)
                if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
            end
        end
        if UmaX.is_in_active_blind() then
            if type(ease_discard) == "function" then
                ease_discard(disc)
            elseif G and G.GAME and G.GAME.current_round then
                G.GAME.current_round.discards_left = (G.GAME.current_round.discards_left or 0) + disc
            end
        end
        UmaX.trigger_tracen_training(card, "stamina")
        finish_train_hand()
    end,
})

-- 3. Power Training (c_umax_train_power, $3): 1* White Spark + Rank +1 (K->A) (+ Tracen Training)
SMODS.Consumable({
    key = "train_power",
    set = "umax_training",
    cost = 3,
    atlas = "umax_consumables",
    pos = { x = 2, y = 1 },
    config = { max_highlighted = 1, extra = { rank_up = 1 } },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 1
        local rup = (card and card.ability and card.ability.extra and card.ability.extra.rank_up) or self.config.extra.rank_up or 1
        queue_seal_info(info_queue, "umax_white_spark")
        return { vars = { max_h, rup, UmaX.get_stamina_display_text() } }
    end,
    can_use = function(self, card)
        return can_use_train_highlighted(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted) then return end
        for _, target in ipairs(G.hand.highlighted) do
            if target then
                UmaX.set_spark_seal(target, "umax_white_spark", 1)
                raise_card_rank_safe(target)
                if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
            end
        end
        UmaX.trigger_tracen_training(card, "power")
        finish_train_hand()
    end,
})

-- 4. Wit Training (c_umax_train_wit, $4): 1* Green Spark (+ Tracen Training)
SMODS.Consumable({
    key = "train_wit",
    set = "umax_training",
    cost = 4,
    atlas = "umax_consumables",
    pos = { x = 3, y = 1 },
    config = { max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 1
        queue_seal_info(info_queue, "umax_green_spark")
        return { vars = { max_h, UmaX.get_stamina_display_text() } }
    end,
    can_use = function(self, card)
        return can_use_train_highlighted(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted) then return end
        for _, target in ipairs(G.hand.highlighted) do
            if target then
                UmaX.set_spark_seal(target, "umax_green_spark", 1)
                if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
            end
        end
        UmaX.trigger_tracen_training(card, "wit")
        finish_train_hand()
    end,
})

-- 5. Recreation (c_umax_recreation, $4)
SMODS.Consumable({
    key = "recreation",
    set = "umax_training",
    cost = 4,
    atlas = "umax_consumables",
    pos = { x = 4, y = 1 },
    config = { extra = { fresh_dollars = 6, cure_dollars = 5, clean_dollars = 7 } },
    loc_vars = function(self, info_queue, card)
        local ex = (card and card.ability and card.ability.extra) or self.config.extra
        return { vars = { ex.fresh_dollars or 6, ex.cure_dollars or 5, ex.clean_dollars or 7, UmaX.get_stamina_display_text() } }
    end,
    can_use = function(self, card)
        return true
    end,
    use = function(self, card, area, copier)
        local ex = (card and card.ability and card.ability.extra) or self.config.extra
        local st = UmaX.ensure_state()
        if UmaX.is_tracen_deck() and st then
            if st.stamina_state ~= "tired" then
                UmaX.heal_overtrain_injuries()
                UmaX.give_dollars(ex.fresh_dollars or 6)
                st.next_train_guaranteed_rainbow = true
            else
                UmaX.recover_stamina("recreation")
            end
        else
            local debuffed = {}
            if G and G.jokers and G.jokers.cards then
                for _, j in ipairs(G.jokers.cards) do
                    if j and j.debuff then debuffed[#debuffed + 1] = j end
                end
            end
            if #debuffed > 0 then
                local idx = 1
                if #debuffed > 1 and type(pseudorandom) == "function" then
                    idx = pseudorandom("umax_recreation_cure", 1, #debuffed)
                end
                local target = debuffed[idx] or debuffed[1]
                if target then
                    target.ability = target.ability or {}
                    target.ability.debuff_sources = {}
                    target.ability.umax_overtrain_injured = nil
                    target.ability.umax_recreation_cured_round = true
                    if UmaX.get_card_key(target) == "j_uma_teio" and type(target.ability.extra) == "table" and (tonumber(target.ability.extra.hospital) or 0) > 0 then
                        target.ability.extra.hospital = 0
                    end
                    target._debuff_sources = nil
                    target.debuff = false
                    if SMODS and type(SMODS.recalc_debuff) == "function" then
                        pcall(SMODS.recalc_debuff, target)
                    end
                    target.debuff = false
                end
                UmaX.give_dollars(ex.cure_dollars or 5)
            else
                UmaX.give_dollars(ex.clean_dollars or 7)
            end
        end
    end,
})

-- 6. Three Goddesses' Blessing (c_umax_goddess_bless, $6, rare low weight)
SMODS.Consumable({
    key = "goddess_bless",
    set = "umax_training",
    cost = 6,
    weight = 0.35,
    atlas = "umax_consumables",
    pos = { x = 5, y = 1 },
    config = { max_highlighted = 1 },
    loc_vars = function(self, info_queue, card)
        local max_h = (card and card.ability and card.ability.max_highlighted) or self.config.max_highlighted or 1
        return { vars = { max_h } }
    end,
    can_use = function(self, card)
        return can_use_train_highlighted(card, self.config.max_highlighted)
    end,
    use = function(self, card, area, copier)
        if not (G and G.hand and G.hand.highlighted and G.hand.highlighted[1]) then return end
        local src = G.hand.highlighted[1]
        local enh_key = UmaX.get_card_enhancement_key(src)
        local ed_key = get_card_edition_key(src)
        local seal_key = src.seal
        local spark_star = UmaX.is_spark_seal(seal_key) and UmaX.get_spark_star(src) or nil

        -- Pick 1 random unmodified other card in hand (fallback: any other card in hand)
        local clean, others = {}, {}
        if G.hand.cards then
            for _, hc in ipairs(G.hand.cards) do
                if hc and hc ~= src then
                    others[#others + 1] = hc
                    if UmaX.is_unenhanced(hc) and not get_card_edition_key(hc) and not hc.seal then
                        clean[#clean + 1] = hc
                    end
                end
            end
        end
        local pool = (#clean > 0) and clean or others
        if #pool > 0 then
            local idx = 1
            if #pool > 1 and type(pseudorandom) == "function" then
                idx = pseudorandom("umax_goddess_target", 1, #pool)
            end
            local dst = pool[idx] or pool[1]
            if dst then
                if enh_key then apply_enh_safe(dst, enh_key) end
                if ed_key then apply_edition_safe(dst, ed_key) end
                if seal_key then
                    if spark_star then
                        UmaX.set_spark_seal(dst, seal_key, spark_star)
                    elseif type(dst.set_seal) == "function" then
                        pcall(dst.set_seal, dst, seal_key, nil, true)
                    else
                        dst.seal = seal_key
                    end
                end
                if type(dst.juice_up) == "function" then pcall(dst.juice_up, dst, 0.3, 0.3) end
            end
        end

        -- Advance leftmost unawakened Uma +1 progress on Ante 2+ (Ante 1 gives +$4 blessing instead to prevent Ante-1 snowball!)
        local cur_ante = (G and G.GAME and G.GAME.round_resets and tonumber(G.GAME.round_resets.ante)) or 1
        local target_uma = UmaX.find_leftmost_unawakened_uma()
        if target_uma and cur_ante >= 2 then
            UmaX.advance_awakening(target_uma, 1)
        elseif cur_ante < 2 then
            UmaX.give_dollars(4)
        end
        finish_train_hand()
    end,
})

-- ============================================================================
-- 7. 2 Training Booster Packs (umax_boosters 2x1)
-- ============================================================================
function UmaX.get_training_pack_choose(base_choose, max_extra)
    local c = tonumber(base_choose) or 1
    local cap = tonumber(max_extra) or 5
    if UmaX.has_voucher("v_umax_training_pass") then
        c = math.min(cap, c + 1)
    end
    return c
end

function UmaX.sync_training_pack_choose(card)
    if not (card and card.config and card.config.center) then return nil end
    local c = card.config.center
    local ckey = card.config.center_key or c.key
    if c.kind == "umax_training" or ckey == "p_umax_training_normal" or ckey == "p_umax_training_mega" then
        local base_choose = (c.config and c.config.choose) or 1
        local extra = (card.ability and card.ability.extra) or (c.config and c.config.extra) or 3
        local eff_choose = UmaX.get_training_pack_choose(base_choose, extra)
        card.ability = card.ability or {}
        card.ability.choose = eff_choose
        return eff_choose
    end
    return nil
end

function UmaX.hook_training_pack_open()
    if Card and type(Card.open) == "function" and not UmaX._v3_training_pack_open_hooked then
        UmaX._v3_training_pack_open_hooked = true
        local prev_open = Card.open
        function Card:open()
            local eff_choose = UmaX.sync_training_pack_choose(self)
            local ret = prev_open(self)
            if eff_choose and G and G.GAME then
                local extra = (self.ability and self.ability.extra)
                    or (self.config and self.config.center and self.config.center.config and self.config.center.config.extra)
                    or eff_choose
                G.GAME.pack_choices = math.min(
                    math.max(tonumber(G.GAME.pack_choices) or 0, eff_choose),
                    math.max(1, tonumber(extra) or eff_choose)
                )
            end
            return ret
        end
    end
end
UmaX.hook_training_pack_open()

local function make_training_pack(opts)
    SMODS.Booster({
        key = opts.key,
        atlas = "umax_boosters",
        pos = opts.pos,
        cost = opts.cost,
        weight = opts.weight,
        kind = "umax_training",
        group_key = "k_umax_training_pack",
        draw_hand = true,
        config = { extra = opts.extra, choose = opts.choose },
        get_weight = function(self, weight, object_type)
            local w = opts.weight
            if UmaX.has_voucher("v_umax_training_pass") then w = w * 2 end
            return w
        end,
        set_ability = function(self, card, initial, delay_sprites)
            if card and card.ability then
                local extra = card.ability.extra or opts.extra
                card.ability.choose = UmaX.get_training_pack_choose(opts.choose, extra)
            end
        end,
        loc_vars = function(self, info_queue, card)
            local cfg = (card and card.ability) or self.config
            local extra = cfg.extra or opts.extra
            local choose = UmaX.get_training_pack_choose(opts.choose, extra)
            return { vars = { choose, extra } }
        end,
        ease_background_colour = function(self)
            if ease_background_colour then
                ease_background_colour({ new_colour = lighten(G.C.UMAX.TRAIN, 0.25), special_colour = darken(G.C.UMAX.TRAIN, 0.45) })
            end
        end,
        create_card = function(self, card, i)
            return {
                set = "umax_training",
                area = G.pack_cards,
                skip_materialize = true,
                key_append = "umax_train_pack",
            }
        end,
    })
end

make_training_pack({ key = "training_normal", pos = { x = 0, y = 0 }, cost = 4, weight = 0.8, extra = 3, choose = 1 })
make_training_pack({ key = "training_mega", pos = { x = 1, y = 0 }, cost = 8, weight = 0.25, extra = 5, choose = 2 })

-- ============================================================================
-- 8. V3.1 Tracen Starter Trainee Draft Pack (3-Pick-1 Awakenable Uma)
-- ============================================================================
local active_draft_choices = nil

function UmaX.pick_trainee_draft_candidates(count, seed_tag)
    local target_n = math.max(1, tonumber(count) or 3)
    local owned = {}
    if G and G.jokers and G.jokers.cards then
        for _, j in ipairs(G.jokers.cards) do
            local jk = UmaX.get_card_key(j)
            if jk then owned[jk] = true end
        end
    end
    local banned = (G and G.GAME and G.GAME.banned_keys) or {}

    local buckets = { [1] = {}, [2] = {}, [3] = {}, any = {} }
    local all_keys = {}
    if type(UmaX.AWAKENING_DEFS) == "table" then
        for k in pairs(UmaX.AWAKENING_DEFS) do
            all_keys[#all_keys + 1] = k
        end
    end
    table.sort(all_keys)

    for _, k in ipairs(all_keys) do
        local center = (UmaX.get_center and UmaX.get_center(k)) or (G and G.P_CENTERS and G.P_CENTERS[k])
        if center and not owned[k] and not banned[k] then
            local r = tonumber(center.rarity) or 1
            if buckets[r] then
                buckets[r][#buckets[r] + 1] = k
            end
            buckets.any[#buckets.any + 1] = k
        end
    end

    local picked, picked_set = {}, {}
    local function pop_one(list, sfx)
        local avail = {}
        for _, k in ipairs(list) do
            if not picked_set[k] then avail[#avail + 1] = k end
        end
        if #avail == 0 then return nil end
        local idx = 1
        if #avail > 1 and type(pseudorandom) == "function" then
            idx = pseudorandom((seed_tag or "umax_draft") .. "_" .. tostring(sfx), 1, #avail)
        end
        local k = avail[idx] or avail[1]
        if k then
            picked_set[k] = true
            picked[#picked + 1] = k
        end
        return k
    end

    -- Stratify 1 Common + 1 Uncommon + 1 Rare for maximum variety & recognizable aces
    pop_one(buckets[1], "c")
    if #picked < target_n then pop_one(buckets[2], "u") end
    if #picked < target_n then pop_one(buckets[3], "r") end
    while #picked < target_n do
        if not pop_one(buckets.any, "x" .. tostring(#picked)) then break end
    end
    return picked
end

SMODS.Booster({
    key = "trainee_draft",
    atlas = "umax_boosters",
    pos = { x = 1, y = 0 },
    cost = 0,
    weight = 0,
    kind = "Buffoon",
    group_key = "k_umax_trainee_draft_pack",
    draw_hand = false,
    config = { extra = 3, choose = 1 },
    in_pool = function(self, args) return false end,
    get_weight = function(self, weight, object_type) return 0 end,
    loc_vars = function(self, info_queue, card)
        local cfg = (card and card.ability) or self.config
        return { vars = { cfg.choose or 1, cfg.extra or 3 } }
    end,
    ease_background_colour = function(self)
        if ease_background_colour then
            ease_background_colour({ new_colour = lighten(G.C.UMAX.AWAKE, 0.25), special_colour = darken(G.C.UMAX.TRAIN, 0.35) })
        end
    end,
    create_card = function(self, card, i)
        if i == 1 or type(active_draft_choices) ~= "table" or #active_draft_choices < i then
            local extra = (card and card.ability and card.ability.extra) or self.config.extra or 3
            active_draft_choices = UmaX.pick_trainee_draft_candidates(extra, "umax_trainee_draft_" .. tostring((G and G.GAME and G.GAME.round_resets and G.GAME.round_resets.ante) or 1))
        end
        local key = active_draft_choices[i] or active_draft_choices[1] or "j_umax_suzuka"
        return {
            set = "Joker",
            key = key,
            area = G.pack_cards,
            skip_materialize = true,
            key_append = "umax_draft_j",
        }
    end,
})

function UmaX.open_trainee_draft_pack()
    local center = (UmaX.get_center and UmaX.get_center("p_umax_trainee_draft")) or (G and G.P_CENTERS and G.P_CENTERS.p_umax_trainee_draft)
    if not (center and Card and G and G.play and G.play.T and G.FUNCS and G.FUNCS.use_card) then
        return false
    end
    local pack = Card(
        G.play.T.x + G.play.T.w / 2 - (G.CARD_W or 1) * 1.27 / 2,
        G.play.T.y + G.play.T.h / 2 - (G.CARD_H or 1) * 1.27 / 2,
        (G.CARD_W or 1) * 1.27,
        (G.CARD_H or 1) * 1.27,
        G.P_CARDS.empty,
        center,
        { bypass_discovery_center = true, bypass_discovery_ui = true }
    )
    pack.cost = 0
    pack.from_tag = true
    G.FUNCS.use_card({ config = { ref_table = pack } })
    if type(pack.start_materialize) == "function" then
        pcall(pack.start_materialize, pack)
    end
    return true
end
