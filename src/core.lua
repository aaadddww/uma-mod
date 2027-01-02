-- UmaSeasonExpanded V2 Core
-- Pure 128-Uma Joker pool enforcement, persistent primitive state contract,
-- cross-archetype helper APIs, and safe engine hooks.

UmaX = UmaX or {}
UmaX.MOD = SMODS.current_mod
UmaX.config = (SMODS.current_mod and SMODS.current_mod.config) or { pure_uma_pool = true }
UmaX.registered_uma_jokers = UmaX.registered_uma_jokers or {}
UmaX._global_calculators = UmaX._global_calculators or {}
UmaX._global_calculator_order = UmaX._global_calculator_order or {}
UmaX._late_global_calculators = UmaX._late_global_calculators or {}
UmaX._late_global_calculator_order = UmaX._late_global_calculator_order or {}
UmaX._prob_listeners = UmaX._prob_listeners or {}
UmaX._debuff_listeners = UmaX._debuff_listeners or {}
UmaX._post_inject_callbacks = UmaX._post_inject_callbacks or {}
UmaX._post_inject_order = UmaX._post_inject_order or {}

function UmaX.get_center(key)
    if not key then return nil end
    if G and G.P_CENTERS and G.P_CENTERS[key] then
        return G.P_CENTERS[key]
    end
    if SMODS and SMODS.Centers and SMODS.Centers[key] then
        return SMODS.Centers[key]
    end
    return nil
end

function UmaX.register_post_inject(name, fn)
    if type(name) ~= "string" or type(fn) ~= "function" then return end
    if not UmaX._post_inject_callbacks[name] then
        UmaX._post_inject_order[#UmaX._post_inject_order + 1] = name
    end
    UmaX._post_inject_callbacks[name] = fn
end

function UmaX.run_post_inject_wrappers()
    for _, name in ipairs(UmaX._post_inject_order) do
        local fn = UmaX._post_inject_callbacks[name]
        if type(fn) == "function" then
            pcall(fn)
        end
    end
end

if SMODS and type(SMODS.injectItems) == "function" and not UmaX._inject_items_hooked then
    UmaX._inject_items_hooked = true
    local prev_inject_items = SMODS.injectItems
    function SMODS.injectItems(...)
        local ret = prev_inject_items(...)
        UmaX.run_post_inject_wrappers()
        return ret
    end
end

-- Excluded base-mod placeholder/test jokers (never enter pool)
UmaX.EXCLUDED_JOKER_KEYS = {
    j_uma_7_5 = true,
    j_uma_spacer = true,
}

-- All 8 Legendary Umamusume Jokers (2 base + 4 V2 + 2 V4)
UmaX.LEGENDARY_UMA_KEYS = {
    "j_uma_daiwa",
    "j_uma_helios",
    "j_umax_ramonu",
    "j_umax_kitasan",
    "j_umax_duramente",
    "j_umax_brian",
    "j_umax_maurice",
    "j_umax_darley",
}

-- Weak-keyed per-context caches (never serialized)
local seen_before_ctx = setmetatable({}, { __mode = "k" })
local seen_after_ctx = setmetatable({}, { __mode = "k" })
local cached_hand_outcomes = setmetatable({}, { __mode = "k" })
local teio_absorbed_round = setmetatable({}, { __mode = "k" })

local function clear_teio_absorbed_cache()
    for k in pairs(teio_absorbed_round) do
        teio_absorbed_round[k] = nil
    end
end

local function heal_rice_self_debuff()
    if not (G and G.jokers and G.jokers.cards) then return end
    for _, j in ipairs(G.jokers.cards) do
        if j and UmaX.get_card_key(j) == "j_umax_rice" and j.debuff then
            if SMODS and type(SMODS.debuff_card) == "function" then
                pcall(SMODS.debuff_card, j, false, "umax_rice_penalty")
            end
            if j._debuff_sources then
                j._debuff_sources.umax_rice_penalty = nil
                if next(j._debuff_sources) == nil then
                    j.debuff = false
                end
            else
                j.debuff = false
            end
        end
    end
end

-- ============================================================================
-- Colors & Localization Colors
-- ============================================================================
G = G or {}
G.C = G.C or {}
G.C.UMAX = {
    PINK = HEX("E0568A"),
    TRACK = HEX("4D8B31"),
    TRACK_LIGHT = HEX("8EC96E"),
    MOSSY = HEX("5B7F47"),
    GOLD_PEARL = HEX("D48A00"),
    AWAKE = HEX("F2A900"),
    PACE = HEX("2B76E8"),
    END = HEX("8B48D6"),
    TEAL = HEX("189E8E"),
    CRIMSON = HEX("D93848"),
    WHITE = HEX("FFFFFF"),
    WEATHER_SUN = HEX("EA8A1A"),
    WEATHER_RAIN = HEX("2C6FB8"),
    BLUE_SPARK = HEX("2563EB"),
    RED_SPARK = HEX("DC2626"),
    GREEN_SPARK = HEX("059669"),
    WHITE_SPARK = HEX("64748B"),
    TRAIN = HEX("D94680"),
    TRAIN_LIGHT = HEX("FF9EBB"),
}

if loc_colour and not UmaX._loc_colour_hooked then
    UmaX._loc_colour_hooked = true
    local old_loc_colour = loc_colour
    function loc_colour(_c, _default)
        if not (G and G.ARGS and G.ARGS.LOC_COLOURS) then
            old_loc_colour()
        end
        if G and G.ARGS and G.ARGS.LOC_COLOURS then
            G.ARGS.LOC_COLOURS.umax_pink = G.C.UMAX.PINK
            G.ARGS.LOC_COLOURS.umax_track = G.C.UMAX.TRACK
            G.ARGS.LOC_COLOURS.umax_mossy = G.C.UMAX.MOSSY
            G.ARGS.LOC_COLOURS.umax_gold = G.C.UMAX.GOLD_PEARL
            G.ARGS.LOC_COLOURS.umax_awake = G.C.UMAX.AWAKE
            G.ARGS.LOC_COLOURS.umax_pace = G.C.UMAX.PACE
            G.ARGS.LOC_COLOURS.umax_end = G.C.UMAX.END
            G.ARGS.LOC_COLOURS.umax_teal = G.C.UMAX.TEAL
            G.ARGS.LOC_COLOURS.umax_crimson = G.C.UMAX.CRIMSON
            G.ARGS.LOC_COLOURS.umax_sun = G.C.UMAX.WEATHER_SUN
            G.ARGS.LOC_COLOURS.umax_rain = G.C.UMAX.WEATHER_RAIN
            G.ARGS.LOC_COLOURS.umax_blue_spark = G.C.UMAX.BLUE_SPARK
            G.ARGS.LOC_COLOURS.umax_red_spark = G.C.UMAX.RED_SPARK
            G.ARGS.LOC_COLOURS.umax_green_spark = G.C.UMAX.GREEN_SPARK
            G.ARGS.LOC_COLOURS.umax_white_spark = G.C.UMAX.WHITE_SPARK
            G.ARGS.LOC_COLOURS.umax_train = G.C.UMAX.TRAIN
        end
        return old_loc_colour(_c, _default)
    end
end

-- ============================================================================
-- Atlases (reuse existing valid umax_jokers 5x4 atlas for V2 placeholders)
-- ============================================================================
SMODS.Atlas({
    key = "modicon",
    path = "modicon.png",
    px = 34,
    py = 34,
})

SMODS.Atlas({
    key = "umax_jokers",
    prefix_config = { key = false },
    path = "umax_jokers.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "umax_jokers_v2",
    prefix_config = { key = false },
    path = "umax_jokers_v2.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "umax_jokers_v4",
    prefix_config = { key = false },
    path = "umax_jokers_v4.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "umax_awakened",
    prefix_config = { key = false },
    path = "umax_awakened.png",
    px = 71,
    py = 95,
})

-- ============================================================================
-- Persistent State Contract (G.GAME.umax -- strictly primitives & plain arrays)
-- ============================================================================
function UmaX.ensure_state()
    if not (G and G.GAME) then
        return nil
    end

    if type(G.GAME.umax) ~= "table" then
        G.GAME.umax = {}
    end

    local st = G.GAME.umax

    if st.mossy_absorbed_chips == nil then st.mossy_absorbed_chips = 0 end
    if st.pearl_condense_count == nil then st.pearl_condense_count = 0 end
    if st.slipstream_stacks == nil then st.slipstream_stacks = 0 end
    if st.bourbon_streak == nil then st.bourbon_streak = 0 end
    if st.round_failed_hands == nil then st.round_failed_hands = 0 end
    if st.round_expected_chips == nil then st.round_expected_chips = 0 end
    if st.round_pre_hand_chips == nil then st.round_pre_hand_chips = 0 end
    if st.round_initial_blind_chips == nil then st.round_initial_blind_chips = 0 end
    if type(st.round_hand_scores) ~= "table" then st.round_hand_scores = {} end
    if st.awakened_count == nil then st.awakened_count = 0 end

    -- V2 Tactical Tracking (all primitives / plain tables)
    if st.round_black_discards == nil then st.round_black_discards = 0 end
    if st.round_warm_discarded == nil then st.round_warm_discarded = false end
    if st.round_first_hand_score == nil then st.round_first_hand_score = nil end
    if st.round_first_hand_under_25 == nil then st.round_first_hand_under_25 = false end
    if st.round_last_play_count == nil then st.round_last_play_count = nil end
    if st.round_prob_successes == nil then st.round_prob_successes = 0 end
    if st.round_prob_fails == nil then st.round_prob_fails = 0 end
    if st.round_consumables_used == nil then st.round_consumables_used = 0 end
    if st.round_lucky_misses == nil then st.round_lucky_misses = 0 end
    if st.round_dirt_triggers == nil then st.round_dirt_triggers = 0 end
    if type(st.round_dirt_suits) ~= "table" then st.round_dirt_suits = {} end
    if st.ante_rerolls == nil then st.ante_rerolls = 0 end
    if st.shop_used_sets == nil or type(st.shop_used_sets) ~= "table" then st.shop_used_sets = {} end
    if st.shop_cesario_paid == nil then st.shop_cesario_paid = false end
    if st.chrono_next_xmult_charges == nil then st.chrono_next_xmult_charges = 0 end
    if st.next_round_hand_size_bonus == nil then st.next_round_hand_size_bonus = 0 end
    if st.applied_round_hand_size_bonus == nil then st.applied_round_hand_size_bonus = 0 end
    if st.stale_round_hand_size_bonus == nil then st.stale_round_hand_size_bonus = 0 end
    if st.fine_low_cash_armed == nil then st.fine_low_cash_armed = false end
    if st.rice_self_debuff_next == nil then st.rice_self_debuff_next = false end
    if st.pocket_free_packs == nil then st.pocket_free_packs = false end
    if st.blind_skipped_last == nil then st.blind_skipped_last = false end
    if st.kitasan_beat == nil then st.kitasan_beat = 0 end
    if st.round_lovesonly_chain == nil then st.round_lovesonly_chain = 0 end
    if st.round_miracle_xmult_bonus == nil then st.round_miracle_xmult_bonus = 0 end
    if st.round_ines_second_hand_boost == nil then st.round_ines_second_hand_boost = false end
    if st.round_buena_applied == nil then st.round_buena_applied = false end
    if st.round_before_seen == nil then st.round_before_seen = false end
    if st.round_cur_hand_is_first == nil then st.round_cur_hand_is_first = false end
    if st.round_cur_hand_is_mid == nil then st.round_cur_hand_is_mid = false end
    if st.round_cur_hand_is_last == nil then st.round_cur_hand_is_last = false end
    if st.acute_discard_counter == nil then st.acute_discard_counter = 0 end
    if st.acute_pending_dirt == nil then st.acute_pending_dirt = 0 end

    -- V3 Weather (Deck 1 + Shared)
    if st.natural_weather == nil then st.natural_weather = nil end
    if st.weather_sun_stacks == nil then st.weather_sun_stacks = 0 end
    if st.weather_rain_stacks == nil then st.weather_rain_stacks = 0 end
    if st.weather_scope == nil then st.weather_scope = "blind" end
    if st.heatwave_hand_penalty == nil then st.heatwave_hand_penalty = 0 end
    if st.weather_monitor_spawned == nil then st.weather_monitor_spawned = false end
    if st.weather_changed_for_zephyr == nil then st.weather_changed_for_zephyr = false end

    -- V3 Training & Awakening Milestones (Deck 2)
    if st.stamina_state == nil then st.stamina_state = "fresh" end
    if st.next_train_guaranteed_rainbow == nil then st.next_train_guaranteed_rainbow = false end
    if st.round_rainbow_crits == nil then st.round_rainbow_crits = 0 end
    if st.trainee_draft_spawned == nil then st.trainee_draft_spawned = false end
    if type(st.training_milestones_claimed) ~= "table" then st.training_milestones_claimed = {} end

    -- V3 Tactical Bounty Contract (Deck 4)
    if st.locked_tactic == nil then st.locked_tactic = nil end
    if st.tactic_tokens_spawned == nil then st.tactic_tokens_spawned = false end
    if st.tactic_bounties_won == nil then st.tactic_bounties_won = 0 end
    if st.tactic_starter_granted == nil then st.tactic_starter_granted = false end
    if st.round_tactic_discards == nil then st.round_tactic_discards = 0 end
    if st.round_tactic_late_chips == nil then st.round_tactic_late_chips = 0 end
    if st.round_tactic_bounty_paid == nil then st.round_tactic_bounty_paid = false end
    if st.round_pre_last_hand_under_50 == nil then st.round_pre_last_hand_under_50 = false end
    if st.round_pre_last_hand_under_60 == nil then st.round_pre_last_hand_under_60 = false end

    -- V3 Vouchers & Per-Round Caps
    if st.round_bloodline_destroy_dollars == nil then st.round_bloodline_destroy_dollars = 0 end
    if st.round_groundskeeper_used == nil then st.round_groundskeeper_used = false end

    -- Ensure base mod global counters exist safely
    if type(G.GAME.uma_global_counts) ~= "table" then
        G.GAME.uma_global_counts = { spread = 0, bloom = 0 }
    else
        if G.GAME.uma_global_counts.spread == nil then G.GAME.uma_global_counts.spread = 0 end
        if G.GAME.uma_global_counts.bloom == nil then G.GAME.uma_global_counts.bloom = 0 end
    end
    if G.GAME.uma_dirt_value == nil then G.GAME.uma_dirt_value = 0 end
    if G.GAME.uma_placing_req == nil then G.GAME.uma_placing_req = 0 end
    if G.GAME.uma_all_commons == nil then G.GAME.uma_all_commons = 0 end
    if G.GAME.uma_all_commons_check == nil then G.GAME.uma_all_commons_check = false end
    if type(G.GAME.uma_stored_rarities) ~= "table" then G.GAME.uma_stored_rarities = {} end

    return st
end

-- ============================================================================
-- Utility Helpers
-- ============================================================================
function UmaX.is_zh()
    return (G and G.SETTINGS and G.SETTINGS.language == "zh_CN") and true or false
end

function UmaX.loc_text(zh_text, en_text)
    return UmaX.is_zh() and zh_text or en_text
end

function UmaX.safe_localize(key, zh_fallback, en_fallback)
    if localize then
        local val = localize(key)
        if val and val ~= "ERROR" then
            return val
        end
    end
    return UmaX.loc_text(zh_fallback or key, en_fallback or key)
end

function UmaX.get_card_key(card_or_key)
    if type(card_or_key) == "string" then
        return card_or_key
    end
    if type(card_or_key) == "table" then
        if card_or_key.config then
            local ck = card_or_key.config.center_key
            if type(ck) == "string" then return ck end
            if card_or_key.config.center and type(card_or_key.config.center.key) == "string" then
                return card_or_key.config.center.key
            end
        end
        if type(card_or_key.key) == "string" then
            return card_or_key.key
        end
    end
    return nil
end

function UmaX.register_uma_joker(full_key)
    if type(full_key) ~= "string" or full_key == "" or UmaX.EXCLUDED_JOKER_KEYS[full_key] then
        return false
    end
    UmaX.registered_uma_jokers[full_key] = true

    if SMODS and SMODS.ObjectTypes and SMODS.ObjectTypes.uma_jokers then
        SMODS.ObjectTypes.uma_jokers.cards = SMODS.ObjectTypes.uma_jokers.cards or {}
        SMODS.ObjectTypes.uma_jokers.cards[full_key] = true
    end

    if G and G.P_CENTERS and G.P_CENTERS[full_key] then
        local center = G.P_CENTERS[full_key]
        center.pools = center.pools or {}
        center.pools.uma_jokers = true

        if G.P_CENTER_POOLS and G.P_CENTER_POOLS.uma_jokers then
            local found = false
            for _, entry in ipairs(G.P_CENTER_POOLS.uma_jokers) do
                if entry == center or (type(entry) == "table" and entry.key == full_key) then
                    found = true
                    break
                end
            end
            if not found then
                table.insert(G.P_CENTER_POOLS.uma_jokers, center)
            end
        end
    end

    return true
end

function UmaX.sync_registered_uma_jokers()
    -- Clean placeholder/test jokers from uma_jokers object type so count is exact 128
    if SMODS and SMODS.ObjectTypes and SMODS.ObjectTypes.uma_jokers and SMODS.ObjectTypes.uma_jokers.cards then
        for bad_key in pairs(UmaX.EXCLUDED_JOKER_KEYS) do
            SMODS.ObjectTypes.uma_jokers.cards[bad_key] = nil
        end
    end
    if G and G.P_CENTER_POOLS and G.P_CENTER_POOLS.uma_jokers then
        for i = #G.P_CENTER_POOLS.uma_jokers, 1, -1 do
            local entry = G.P_CENTER_POOLS.uma_jokers[i]
            local k = type(entry) == "table" and entry.key or entry
            if k and UmaX.EXCLUDED_JOKER_KEYS[k] then
                table.remove(G.P_CENTER_POOLS.uma_jokers, i)
            end
        end
    end
    -- Ensure all valid base mod & expansion jokers are in registered_uma_jokers
    local function scan_center_table(tbl)
        if type(tbl) ~= "table" then return end
        for k, center in pairs(tbl) do
            if type(k) == "string" and center and center.set == "Joker"
                and not UmaX.EXCLUDED_JOKER_KEYS[k]
                and (string.sub(k, 1, 6) == "j_uma_" or string.sub(k, 1, 7) == "j_umax_")
            then
                UmaX.registered_uma_jokers[k] = true
            end
        end
    end
    scan_center_table(G and G.P_CENTERS)
    scan_center_table(SMODS and SMODS.Centers)
    for full_key in pairs(UmaX.registered_uma_jokers) do
        UmaX.register_uma_joker(full_key)
    end
end

function UmaX.is_uma_joker_key(key)
    if type(key) ~= "string" or UmaX.EXCLUDED_JOKER_KEYS[key] then
        return false
    end
    if UmaX.registered_uma_jokers[key] then
        return true
    end
    if SMODS and SMODS.ObjectTypes and SMODS.ObjectTypes.uma_jokers and SMODS.ObjectTypes.uma_jokers.cards then
        if SMODS.ObjectTypes.uma_jokers.cards[key] then
            return true
        end
    end
    local center = G and G.P_CENTERS and G.P_CENTERS[key]
    if center and center.pools and center.pools.uma_jokers then
        return true
    end
    return false
end

function UmaX.is_uma_joker(card)
    if not card then return false end
    local key = UmaX.get_card_key(card)
    if not key or UmaX.EXCLUDED_JOKER_KEYS[key] then return false end
    return UmaX.is_uma_joker_key(key)
end

function UmaX.get_all_uma_joker_keys()
    UmaX.sync_registered_uma_jokers()
    local list = {}
    for k in pairs(UmaX.registered_uma_jokers) do
        if not UmaX.EXCLUDED_JOKER_KEYS[k] and G and G.P_CENTERS and G.P_CENTERS[k] then
            list[#list + 1] = k
        end
    end
    table.sort(list)
    return list
end

function UmaX.find_owned_jokers(key, include_debuffed)
    local out = {}
    if not (G and G.jokers and G.jokers.cards) then return out end
    for _, j in ipairs(G.jokers.cards) do
        if j and UmaX.get_card_key(j) == key and (include_debuffed or not j.debuff) and not j.getting_sliced then
            out[#out + 1] = j
        end
    end
    return out
end

function UmaX.has_owned_joker(key, include_debuffed)
    return #UmaX.find_owned_jokers(key, include_debuffed) > 0
end

function UmaX.add_joker_retrigger(card, amount)
    if not (card and card.ability) then return 0 end
    local delta = amount or 1
    local current = card.ability.uma_retrigger or card.ability.uma_retriggers or 0
    local updated = math.max(0, current + delta)
    card.ability.uma_retrigger = updated
    card.ability.uma_retriggers = updated
    return updated
end

function UmaX.safe_prob_vars(card, base_num, base_den, identifier)
    if SMODS and SMODS.get_probability_vars then
        local ok, n, d = pcall(SMODS.get_probability_vars, card, base_num, base_den, identifier)
        if ok and n ~= nil and d ~= nil then
            return n, d
        end
    end
    return base_num, base_den
end

function UmaX.format_top3_pct(ratio)
    if type(ratio) ~= "number" then return "-" end
    local pct = ratio * 100
    if ratio >= 1.0 - 1e-9 then return "100%" end
    if pct >= 99.95 then return "99.9%" end
    if ratio < 0.75 - 1e-9 and pct >= 74.95 then return "74.9%" end
    if ratio < 0.60 - 1e-9 and pct >= 59.95 then return "59.9%" end
    if ratio < 0.50 - 1e-9 and pct >= 49.95 then return "49.9%" end
    local rounded = math.floor(pct * 10 + 0.5) / 10
    if math.abs(rounded - math.floor(rounded + 0.5)) < 1e-6 then
        return string.format("%d%%", math.floor(rounded + 0.5))
    end
    return string.format("%.1f%%", rounded)
end

function UmaX.get_uma_display_name(card_or_key)
    local key = UmaX.get_card_key(card_or_key)
    if not key then return "?" end
    local name = nil
    if type(localize) == "function" then
        local ok, res = pcall(localize, { type = "name_text", set = "Joker", key = key })
        if ok and type(res) == "string" and res ~= "" and res ~= "ERROR" then
            name = res
        end
    end
    if not name and G and G.localization and G.localization.descriptions
        and G.localization.descriptions.Joker and G.localization.descriptions.Joker[key]
    then
        name = G.localization.descriptions.Joker[key].name
    end
    if not name then
        local center = UmaX.get_center and UmaX.get_center(key) or (G and G.P_CENTERS and G.P_CENTERS[key])
        name = (center and center.name) or key
    end
    name = tostring(name):gsub("%b{}", ""):gsub("^%s+", ""):gsub("%s+$", "")
    return name
end

function UmaX.get_top3_ratio(race)
    if type(race) ~= "table" then return nil end
    local rt = race.rt or 0
    if rt <= 0 then return nil end
    local top3 = (race.r1 or 0) + (race.r2 or 0) + (race.r3 or 0)
    return top3 / rt
end

function UmaX.get_card_race(card_or_key, key_override)
    if type(card_or_key) == "table" and card_or_key.ability and type(card_or_key.ability.extra) == "table"
        and type(card_or_key.ability.extra.race) == "table"
    then
        return card_or_key.ability.extra.race
    end
    local key = UmaX.get_card_key(card_or_key) or key_override
    local proto = key and ((UmaX.get_center and UmaX.get_center(key)) or (G and G.P_CENTERS and G.P_CENTERS[key])) or nil
    if proto and type(proto.config) == "table" and type(proto.config.extra) == "table"
        and type(proto.config.extra.race) == "table"
    then
        return proto.config.extra.race
    end
    return nil
end

function UmaX.has_awakened_tsuyoshi()
    if not (G and G.jokers and G.jokers.cards) then return false end
    for _, j in ipairs(G.jokers.cards) do
        if j and not j.debuff and UmaX.get_card_key(j) == "j_umax_tsuyoshi"
            and j.ability and type(j.ability.extra) == "table" and j.ability.extra.umax_awakened
        then
            return true
        end
    end
    return false
end

-- Effective top-3 ratio: Awakened Tsurumaru Tsuyoshi elevates all <60% Umas to 100% for Orfevre/Donna/Kris S/Triple Crown Hall!
function UmaX.get_effective_top3_ratio(card_or_key, key_override)
    local raw = UmaX.get_top3_ratio(UmaX.get_card_race(card_or_key, key_override))
    if raw == nil then return nil end
    if raw < 0.6 and UmaX.has_awakened_tsuyoshi() then
        return 1.0
    end
    return raw
end

function UmaX.get_active_top3_sources()
    local active = {
        donna = false,
        orfevre = false,
        tsuyoshi = false,
        kriss = false,
        duramente = false,
        triple_hall = false,
        any = false,
        donna_card = nil,
    }
    if UmaX.has_voucher and UmaX.has_voucher("v_umax_triple_hall") then
        active.triple_hall = true
        active.any = true
    end
    local function scan_area(area)
        if not (area and type(area.cards) == "table") then return end
        for _, c in ipairs(area.cards) do
            if c and not c.getting_sliced then
                local k = UmaX.get_card_key(c)
                if k == "j_uma_donna" then
                    active.donna = true; active.any = true
                    if not active.donna_card then active.donna_card = c end
                elseif k == "j_uma_orfevre" then
                    active.orfevre = true; active.any = true
                elseif k == "j_umax_tsuyoshi" then
                    active.tsuyoshi = true; active.any = true
                elseif k == "j_umax_kriss" then
                    active.kriss = true; active.any = true
                elseif k == "j_umax_duramente" then
                    active.duramente = true; active.any = true
                elseif k == "v_umax_triple_hall" then
                    active.triple_hall = true; active.any = true
                end
            end
        end
    end
    if G then
        scan_area(G.jokers)
        scan_area(G.shop_jokers)
        scan_area(G.shop_vouchers)
        scan_area(G.pack_cards)
    end
    return active
end

function UmaX.get_top3_badge_info(card, key_override)
    local race = UmaX.get_card_race(card, key_override)
    local raw = UmaX.get_top3_ratio(race)
    if raw == nil then
        local lbl = UmaX.safe_localize("umax_badge_top3_none", "无战绩", "No Record")
        return lbl, (G and G.C and G.C.UMAX and G.C.UMAX.WHITE_SPARK) or HEX("64748B")
    end
    local eff = UmaX.get_effective_top3_ratio(card, key_override) or raw
    local boosted = (eff > raw + 1e-9)
    local prefix = UmaX.safe_localize("umax_badge_top3_prefix", "前三率", "Top3")
    local label
    if boosted then
        label = prefix .. " " .. UmaX.format_top3_pct(raw) .. "->" .. UmaX.format_top3_pct(eff)
    else
        label = prefix .. " " .. UmaX.format_top3_pct(eff)
    end
    local col
    if eff >= 1.0 - 1e-9 then
        col = G.C.UMAX.GOLD_PEARL
    elseif eff >= 0.75 - 1e-9 then
        col = G.C.UMAX.TRACK
    elseif eff >= 0.60 - 1e-9 then
        col = G.C.UMAX.PACE
    elseif eff >= 0.50 - 1e-9 then
        col = G.C.UMAX.END
    else
        col = G.C.UMAX.CRIMSON
    end
    return label, col
end

local function build_top3_match_summary(card, key, race, raw, eff)
    local active = UmaX.get_active_top3_sources()
    local zh = UmaX.is_zh()
    local donna_ratio = (active.donna_card and UmaX.get_effective_top3_ratio(active.donna_card)) or (15 / 19)
    local is_awake = card and UmaX.is_awakened and UmaX.is_awakened(card)

    if raw == nil then
        if active.triple_hall then
            if is_awake then
                return zh and "已觉醒：触发三冠殿堂(X1.2)" or "Awakened: triggers Triple Hall"
            end
            return zh and "无战绩：觉醒后可触发三冠殿堂" or "No record: awaken for Triple Hall"
        end
        return zh and "不计入前三率 · 免疫贵妇人" or "Excluded from Top-3 · Donna-safe"
    end

    if active.any then
        local tags = {}
        if active.kriss then
            if eff >= 0.75 - 1e-9 then
                tags[#tags + 1] = zh and "✓吉兆" or "+Kris S"
            else
                tags[#tags + 1] = zh and "✗吉兆" or "-Kris S"
            end
        end
        if active.triple_hall then
            if is_awake or eff >= 0.75 - 1e-9 then
                tags[#tags + 1] = zh and "✓三冠" or "+Hall"
            else
                tags[#tags + 1] = zh and "✗三冠" or "-Hall"
            end
        end
        if active.tsuyoshi then
            if raw < 0.60 - 1e-9 then
                tags[#tags + 1] = zh and "✓刚志" or "+Tsuyoshi"
            else
                tags[#tags + 1] = zh and "✗刚志" or "-Tsuyoshi"
            end
        end
        if active.donna then
            local is_eternal = card and ((card.ability and card.ability.eternal)
                or (SMODS and type(SMODS.is_eternal) == "function" and SMODS.is_eternal(card, active.donna_card)))
            if key == "j_uma_donna" or is_eternal or eff >= donna_ratio then
                tags[#tags + 1] = zh and "✓免贵妇人" or "Safe:Donna"
            else
                tags[#tags + 1] = zh and "⚠贵妇人可吃" or "!Donna Eat"
            end
        end
        if active.orfevre then
            if eff >= 1.0 - 1e-9 then
                tags[#tags + 1] = zh and "巨匠X1.3" or "Orf:X1.3"
            elseif eff >= 0.50 - 1e-9 then
                tags[#tags + 1] = zh and "巨匠+6倍" or "Orf:+6M"
            else
                tags[#tags + 1] = zh and "巨匠+25筹" or "Orf:+25C"
            end
        end
        if active.duramente and type(race) == "table" then
            local dm = math.min(12, race.r1 or 0)
            local dc = math.min(40, (race.rt or 0) * 2)
            tags[#tags + 1] = zh and ("大鸣左+" .. dm .. "倍/右+" .. dc .. "筹") or ("Dura L+" .. dm .. "M/R+" .. dc .. "C")
        end
        if #tags > 0 then
            local sep = zh and " · " or " | "
            return table.concat(tags, sep)
        end
    end

    if eff >= 1.0 - 1e-9 then
        return zh and "满分(100%)：满触发巨匠/吉兆/三冠" or "100%: Max Orfevre / Kris S / Hall"
    elseif eff >= (15 / 19) - 1e-9 then
        return zh and "高档(≥75%)：满足吉兆/三冠 · 免疫贵妇人" or "High(75%+): Kris S / Hall · Safe vs Donna"
    elseif eff >= 0.75 - 1e-9 then
        return zh and "高档(≥75%)：满足吉兆/三冠 · 低于贵妇人" or "High(75%+): Kris S / Hall · Below Donna"
    elseif eff >= 0.60 - 1e-9 then
        return zh and "中档(60~74%)：巨匠+6倍 · 低于贵妇人" or "Mid(60-74%): Orfevre +6M · Below Donna"
    elseif eff >= 0.50 - 1e-9 then
        return zh and "低档(<60%)：满足鹤丸刚志 · 巨匠+6倍" or "Low(<60%): Tsuyoshi · Orfevre +6M"
    else
        return zh and "极低(<50%)：满足鹤丸刚志 · 巨匠+25筹" or "Under 50%: Tsuyoshi · Orfevre +25C"
    end
end

local function strip_raw_race_tooltips(info_queue)
    if type(info_queue) ~= "table" then return end
    for i = #info_queue, 1, -1 do
        local entry = info_queue[i]
        if type(entry) == "table" and entry.set == "Other" and type(entry.key) == "string" then
            local ek = entry.key
            if ek == "uma_race_stats" or ek == "uma_race_stats_renamed" or ek == "uma_race_stats_no_record"
                or ek == "umax_top3_info" or ek == "umax_top3_info_renamed" or ek == "umax_top3_info_none"
            then
                table.remove(info_queue, i)
            end
        end
    end
end

function UmaX.append_top3_tooltip(info_queue, card, key_override, fallback_race)
    if type(info_queue) ~= "table" then return end
    strip_raw_race_tooltips(info_queue)

    local key = UmaX.get_card_key(card) or key_override
    local race = UmaX.get_card_race(card, key) or fallback_race
    local raw = UmaX.get_top3_ratio(race)

    if raw == nil then
        local hint = build_top3_match_summary(card, key, nil, nil, nil)
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_top3_info_none",
            vars = { hint },
        }
        return
    end

    local eff = UmaX.get_effective_top3_ratio(card, key) or raw
    local boosted = (eff > raw + 1e-9)
    local pct_str
    if boosted then
        pct_str = UmaX.format_top3_pct(raw) .. "->" .. UmaX.format_top3_pct(eff)
    else
        pct_str = UmaX.format_top3_pct(eff)
    end
    local hint = build_top3_match_summary(card, key, race, raw, eff)

    if type(race) == "table" and type(race.name) == "string" and race.name ~= "" then
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_top3_info_renamed",
            vars = {
                pct_str,
                race.r1 or 0,
                race.r2 or 0,
                race.r3 or 0,
                race.rt or 0,
                race.name,
                hint,
            },
        }
    else
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_top3_info",
            vars = {
                pct_str,
                race.r1 or 0,
                race.r2 or 0,
                race.r3 or 0,
                race.rt or 0,
                hint,
            },
        }
    end
end

local function pack_roster_lines(items, max_per_line, max_lines)
    local zh = UmaX.is_zh()
    if type(items) ~= "table" or #items == 0 then
        return {}
    end
    local sep = zh and "、" or ", "
    local per = max_per_line or 2
    local mlines = max_lines or 2
    local lines = {}
    local idx = 1
    for l = 1, mlines do
        if idx > #items then break end
        local chunk = {}
        local is_last = (l == mlines)
        local cap = per
        if is_last and (#items - idx + 1) > cap then
            local show_n = math.max(1, cap - 1)
            for k = 1, show_n do
                chunk[#chunk + 1] = items[idx]
                idx = idx + 1
            end
            local rem = #items - idx + 1
            local more = zh and ("等+" .. tostring(rem) .. "张") or ("+" .. tostring(rem) .. " more")
            lines[#lines + 1] = table.concat(chunk, sep) .. " " .. more
            break
        else
            for k = 1, cap do
                if idx > #items then break end
                chunk[#chunk + 1] = items[idx]
                idx = idx + 1
            end
            lines[#lines + 1] = table.concat(chunk, sep)
        end
    end
    return lines
end

local function strip_roster_tooltips(info_queue)
    if type(info_queue) ~= "table" then return end
    for i = #info_queue, 1, -1 do
        local entry = info_queue[i]
        if type(entry) == "table" and entry.set == "Other" and type(entry.key) == "string" then
            local ek = entry.key
            if string.sub(ek, 1, 17) == "umax_top3_roster_"
                or ek == "umax_top3_orfevre" or ek == "umax_top3_duramente"
            then
                table.remove(info_queue, i)
            end
        end
    end
end

function UmaX.append_top3_roster_tooltip(info_queue, card, key_override)
    if type(info_queue) ~= "table" then return end
    local key = UmaX.get_card_key(card) or key_override
    if key ~= "j_umax_kriss" and key ~= "j_umax_tsuyoshi" and key ~= "j_uma_donna"
        and key ~= "j_uma_orfevre" and key ~= "j_umax_duramente" and key ~= "v_umax_triple_hall"
    then
        return
    end

    strip_roster_tooltips(info_queue)
    local zh = UmaX.is_zh()
    local jokers = (G and G.jokers and type(G.jokers.cards) == "table") and G.jokers.cards or {}

    -- Duramente: leftmost 1st wins & rightmost total races
    if key == "j_umax_duramente" then
        local left_u, right_u = nil, nil
        for _, j in ipairs(jokers) do
            if j and not j.getting_sliced and UmaX.is_uma_joker(j) then
                if not left_u then left_u = j end
                right_u = j
            end
        end
        if not left_u then
            info_queue[#info_queue + 1] = {
                set = "Other",
                key = "umax_top3_roster_empty",
                vars = { zh and "大鸣大放读取目标" or "Duramente Targets" },
            }
            return
        end
        local lr = UmaX.get_card_race(left_u)
        local rr = UmaX.get_card_race(right_u)
        local l_wins = (lr and lr.r1) or 0
        local r_total = (rr and rr.rt) or 0
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_top3_duramente",
            vars = {
                UmaX.get_uma_display_name(left_u),
                l_wins,
                math.min(12, l_wins),
                UmaX.get_uma_display_name(right_u),
                r_total,
                math.min(40, r_total * 2),
            },
        }
        return
    end

    -- Orfevre: 3-tier breakdown
    if key == "j_uma_orfevre" then
        if #jokers == 0 then
            info_queue[#info_queue + 1] = {
                set = "Other",
                key = "umax_top3_roster_empty",
                vars = { zh and "黄金巨匠场上分档" or "Orfevre Tier Roster" },
            }
            return
        end
        local t100, t50, tlow = {}, {}, {}
        for _, j in ipairs(jokers) do
            if j and not j.getting_sliced then
                local ratio = UmaX.get_effective_top3_ratio(j)
                if ratio ~= nil then
                    local tag = UmaX.get_uma_display_name(j) .. "(" .. UmaX.format_top3_pct(ratio) .. ")"
                    if ratio >= 1.0 - 1e-9 then
                        t100[#t100 + 1] = tag
                    elseif ratio >= 0.50 - 1e-9 then
                        t50[#t50 + 1] = tag
                    else
                        tlow[#tlow + 1] = tag
                    end
                end
            end
        end
        local none_txt = zh and "无" or "None"
        local l100 = pack_roster_lines(t100, 2, 1)[1] or none_txt
        local l50 = pack_roster_lines(t50, 2, 1)[1] or none_txt
        local llow = pack_roster_lines(tlow, 2, 1)[1] or none_txt
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_top3_orfevre",
            vars = { #t100, l100, #t50, l50, #tlow, llow },
        }
        return
    end

    -- Match / Unmatch list builders for Kris S, Tsuyoshi, Gentildonna, Triple Crown Hall
    local title, ok_lbl, no_lbl
    local matched, unmatched = {}, {}

    if key == "j_umax_kriss" then
        title = zh and "符合名单 · 吉兆 (≥75%)" or "Matches · Kris S (75%+)"
        ok_lbl = zh and "✓满足" or "+Match"
        no_lbl = zh and "✗未满" or "-Miss"
        for _, j in ipairs(jokers) do
            if j and not j.getting_sliced and UmaX.is_uma_joker(j) then
                local ratio = UmaX.get_effective_top3_ratio(j)
                local nm = UmaX.get_uma_display_name(j)
                if ratio ~= nil and ratio >= 0.75 - 1e-9 then
                    matched[#matched + 1] = nm .. "(" .. UmaX.format_top3_pct(ratio) .. ")"
                else
                    local p = ratio ~= nil and UmaX.format_top3_pct(ratio) or (zh and "无" or "-")
                    unmatched[#unmatched + 1] = nm .. "(" .. p .. ")"
                end
            end
        end
    elseif key == "j_umax_tsuyoshi" then
        local aw = UmaX.has_awakened_tsuyoshi() or (card and UmaX.is_awakened and UmaX.is_awakened(card))
        if aw then
            title = zh and "刚志魂生效 · <60%均视作100%" or "Unbroken Spirit · <60% -> 100%"
        else
            title = zh and "符合名单 · 鹤丸刚志 (<60%)" or "Matches · Tsuyoshi (<60%)"
        end
        ok_lbl = zh and "✓满足" or "+Match"
        no_lbl = zh and "✗未满" or "-Miss"
        for _, j in ipairs(jokers) do
            if j and not j.getting_sliced and UmaX.is_uma_joker(j) then
                local raw = UmaX.get_top3_ratio(UmaX.get_card_race(j))
                local nm = UmaX.get_uma_display_name(j)
                if raw ~= nil and raw < 0.60 - 1e-9 then
                    matched[#matched + 1] = nm .. "(" .. UmaX.format_top3_pct(raw) .. ")"
                else
                    local p = raw ~= nil and UmaX.format_top3_pct(raw) or (zh and "无" or "-")
                    unmatched[#unmatched + 1] = nm .. "(" .. p .. ")"
                end
            end
        end
    elseif key == "j_uma_donna" then
        local donna_ratio = UmaX.get_effective_top3_ratio(card, "j_uma_donna") or (15 / 19)
        local d_pct = UmaX.format_top3_pct(donna_ratio)
        title = zh and ("摧毁判定 · 贵妇人 (<" .. d_pct .. ")") or ("Targets · Donna (<" .. d_pct .. ")")
        ok_lbl = zh and "⚠可吃" or "!Eat"
        no_lbl = zh and "✓安全" or "Safe"
        local vuln_set = {}
        local elig = UmaX.donna_eligible_targets and UmaX.donna_eligible_targets(card) or {}
        for _, v in ipairs(elig) do
            vuln_set[v] = true
        end
        for _, j in ipairs(jokers) do
            if j and j ~= card and not j.getting_sliced and UmaX.is_uma_joker(j) then
                local ratio = UmaX.get_effective_top3_ratio(j)
                local nm = UmaX.get_uma_display_name(j)
                local p = ratio ~= nil and UmaX.format_top3_pct(ratio) or (zh and "无" or "-")
                if vuln_set[j] then
                    matched[#matched + 1] = nm .. "(" .. p .. ")"
                else
                    unmatched[#unmatched + 1] = nm .. "(" .. p .. ")"
                end
            end
        end
    elseif key == "v_umax_triple_hall" then
        title = zh and "生效名单 · 三冠殿堂 (觉醒/≥75%)" or "Active · Triple Hall (Awake/75%+)"
        ok_lbl = zh and "✓生效" or "+Active"
        no_lbl = zh and "✗未生效" or "-Idle"
        for _, j in ipairs(jokers) do
            if j and not j.getting_sliced and UmaX.is_uma_joker(j) then
                local nm = UmaX.get_uma_display_name(j)
                local ratio = UmaX.get_effective_top3_ratio(j)
                local is_aw = UmaX.is_awakened and UmaX.is_awakened(j)
                local ok_th = UmaX.is_triple_hall_eligible and UmaX.is_triple_hall_eligible(j)
                if ok_th then
                    if is_aw then
                        matched[#matched + 1] = nm .. "★"
                    else
                        matched[#matched + 1] = nm .. "(" .. UmaX.format_top3_pct(ratio) .. ")"
                    end
                else
                    local p = ratio ~= nil and UmaX.format_top3_pct(ratio) or (zh and "无" or "-")
                    unmatched[#unmatched + 1] = nm .. "(" .. p .. ")"
                end
            end
        end
    end

    if #matched == 0 and #unmatched == 0 then
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_top3_roster_empty",
            vars = { title },
        }
        return
    end

    local none_txt = zh and "无" or "None"
    local m_lines = pack_roster_lines(matched, 2, 2)
    local u_line = pack_roster_lines(unmatched, 2, 1)[1] or none_txt

    if #m_lines <= 1 then
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_top3_roster_1",
            vars = { title, ok_lbl, #matched, m_lines[1] or none_txt, no_lbl, #unmatched, u_line },
        }
    else
        info_queue[#info_queue + 1] = {
            set = "Other",
            key = "umax_top3_roster_2",
            vars = { title, ok_lbl, #matched, m_lines[1], m_lines[2], no_lbl, #unmatched, u_line },
        }
    end
end

function UmaX.add_race_stats_tooltip(info_queue, card, fallback_race)
    UmaX.append_top3_tooltip(info_queue, card, nil, fallback_race)
end

function UmaX.has_enhancement(card, key)
    if not card then return false end
    if SMODS and SMODS.has_enhancement then
        return SMODS.has_enhancement(card, key) and true or false
    end
    local ckey = card.config and (card.config.center_key or (card.config.center and card.config.center.key))
    return ckey == key
end

function UmaX.is_unenhanced(card)
    if not card then return false end
    if SMODS and SMODS.get_enhancements then
        local enh = SMODS.get_enhancements(card)
        return not (enh and next(enh))
    end
    local ckey = card.config and (card.config.center_key or (card.config.center and card.config.center.key))
    return ckey == nil or ckey == "c_base"
end

function UmaX.is_enhanced(card)
    if not card then return false end
    return not UmaX.is_unenhanced(card)
end

function UmaX.is_turf_or_blossom(card)
    if not card or card.debuff then return false end
    return UmaX.has_enhancement(card, "m_uma_turf") or UmaX.has_enhancement(card, "m_uma_blossom")
end

function UmaX.is_dirt_or_mossy(card)
    if not card or card.debuff then return false end
    return UmaX.has_enhancement(card, "m_uma_dirt") or UmaX.has_enhancement(card, "m_uma_mossy")
end

function UmaX.is_terrain_enhanced(card)
    if not card or card.debuff then return false end
    return UmaX.has_enhancement(card, "m_uma_turf")
        or UmaX.has_enhancement(card, "m_uma_blossom")
        or UmaX.has_enhancement(card, "m_uma_dirt")
        or UmaX.has_enhancement(card, "m_uma_mossy")
        or UmaX.has_enhancement(card, "m_stone")
end

function UmaX.count_enhancement_in_list(list, enh_key, ignore_debuffed)
    if type(list) ~= "table" then return 0 end
    local count = 0
    for _, c in ipairs(list) do
        if c and (not ignore_debuffed or not c.debuff) and UmaX.has_enhancement(c, enh_key) then
            count = count + 1
        end
    end
    return count
end

function UmaX.count_deck_enhancement(enh_key)
    if not (G and G.playing_cards) then return 0 end
    return UmaX.count_enhancement_in_list(G.playing_cards, enh_key, false)
end

function UmaX.count_deck_face_cards()
    if not (G and G.playing_cards) then return 0 end
    if Uma_rank_tally then
        return Uma_rank_tally(11, G.playing_cards, 1)
            + Uma_rank_tally(12, G.playing_cards, 1)
            + Uma_rank_tally(13, G.playing_cards, 1)
    end
    local total = 0
    for _, c in ipairs(G.playing_cards) do
        if c and c.get_id then
            local id = c:get_id()
            if id == 11 or id == 12 or id == 13 then
                total = total + 1
            end
        end
    end
    return total
end

function UmaX.is_number_card(card)
    if not card or not card.get_id then return false end
    if card.config and card.config.center and card.config.center.no_rank then return false end
    local id = card:get_id()
    return id >= 2 and id <= 10
end

function UmaX.is_odd_rank(card)
    if not card or not card.get_id then return false end
    if card.config and card.config.center and card.config.center.no_rank then return false end
    local id = card:get_id()
    return id == 14 or id == 3 or id == 5 or id == 7 or id == 9
end

function UmaX.is_even_rank(card)
    if not card or not card.get_id then return false end
    if card.config and card.config.center and card.config.center.no_rank then return false end
    local id = card:get_id()
    return id == 2 or id == 4 or id == 6 or id == 8 or id == 10
end

function UmaX.get_card_rank_id(card)
    if not card or not card.get_id then return nil end
    if card.config and card.config.center and card.config.center.no_rank then return nil end
    local id = card:get_id()
    if type(id) ~= "number" or id <= 0 then return nil end
    return id
end

function UmaX.card_matches_suit(card, suit)
    if not (card and suit) then return false end
    if card.is_suit then
        local ok, matched = pcall(card.is_suit, card, suit)
        if ok then return matched and true or false end
    end
    if card.base and card.base.suit == suit then
        return true
    end
    if card.ability and card.ability.name == "Wild Card" then
        return true
    end
    return false
end

local STANDARD_SUITS = { "Spades", "Hearts", "Clubs", "Diamonds" }
UmaX.STANDARD_SUITS = STANDARD_SUITS

function UmaX.get_card_primary_suit(card)
    if not card then return nil end
    if card.config and card.config.center and card.config.center.no_suit then return nil end
    if card.base and card.base.suit then return card.base.suit end
    for _, s in ipairs(STANDARD_SUITS) do
        if UmaX.card_matches_suit(card, s) then return s end
    end
    return nil
end

function UmaX.get_dominant_suit(scoring_hand)
    if type(scoring_hand) ~= "table" or #scoring_hand == 0 then return nil end
    local counts = { Spades = 0, Hearts = 0, Clubs = 0, Diamonds = 0 }
    local first_seen = {}
    for idx, c in ipairs(scoring_hand) do
        if c and not c.debuff then
            for _, suit in ipairs(STANDARD_SUITS) do
                if UmaX.card_matches_suit(c, suit) then
                    counts[suit] = counts[suit] + 1
                    if not first_seen[suit] then
                        first_seen[suit] = idx
                    end
                end
            end
        end
    end
    local best_suit, best_count, best_idx = nil, 0, 9999
    for _, suit in ipairs(STANDARD_SUITS) do
        local cnt = counts[suit]
        local idx = first_seen[suit] or 9999
        if cnt > best_count or (cnt > 0 and cnt == best_count and idx < best_idx) then
            best_suit, best_count, best_idx = suit, cnt, idx
        end
    end
    return best_suit
end

function UmaX.get_card_enhancement_key(card)
    if not card or UmaX.is_unenhanced(card) then return nil end
    local key = card.config and ((card.config.center and card.config.center.key) or card.config.center_key)
    if key and key ~= "c_base" then return key end
    return nil
end

function UmaX.change_area_limit(area, delta)
    if not (area and delta and delta ~= 0) then return end
    if type(area.change_size) == "function" then
        area:change_size(delta)
    elseif area.config then
        area.config.card_limit = math.max(0, (area.config.card_limit or 0) + delta)
    end
end

function UmaX.destroy_playing_cards(cards)
    if not cards then return end
    local list = (type(cards) == "table" and cards[1] ~= nil) and cards or { cards }
    if #list == 0 then return end
    UmaX._remove_ctx_fired_for_batch = false
    if SMODS and SMODS.destroy_cards then
        SMODS.destroy_cards(list)
    end
    -- Real Steamodded SMODS.destroy_cards already dispatches remove_playing_cards;
    -- only emit manually in lightweight mocks that do not dispatch it.
    if not UmaX._remove_ctx_fired_for_batch and SMODS and SMODS.calculate_context then
        SMODS.calculate_context({ remove_playing_cards = true, removed = list })
    end
end

function UmaX.safe_tact_refresh()
    if Uma_Tact_refresh and G and G.jokers and G.jokers.cards then
        Uma_Tact_refresh()
    end
end

function UmaX.get_global_sb_count()
    local gc = G and G.GAME and G.GAME.uma_global_counts
    return ((gc and tonumber(gc.spread)) or 0) + ((gc and tonumber(gc.bloom)) or 0)
end

function UmaX.notify_biko_spread_or_bloom(scoring_hand, count)
    if type(scoring_hand) ~= "table" or #scoring_hand == 0 then return 0 end
    local times = math.max(1, math.floor(tonumber(count) or 1))
    local bikos = UmaX.find_owned_jokers("j_umax_biko", false)
    if #bikos == 0 then return 0 end
    UmaX._hand_biko_notified_count = (UmaX._hand_biko_notified_count or 0) + times
    for _, biko in ipairs(bikos) do
        if type(biko.ability) == "table" and type(biko.ability.extra) ~= "table" then
            biko.ability.extra = {}
        end
        local ex = biko.ability and biko.ability.extra
        local per = (ex and tonumber(ex.perma_chips)) or 5
        local gain = per * times
        local buffed_any = false
        for _, c in ipairs(scoring_hand) do
            if c and not c.debuff then
                c.ability = c.ability or {}
                c.ability.perma_bonus = (tonumber(c.ability.perma_bonus) or 0) + gain
                if type(c.juice_up) == "function" then
                    pcall(c.juice_up, c, 0.25, 0.25)
                end
                buffed_any = true
            end
        end
        if buffed_any then
            if ex then
                ex.total_triggers = (tonumber(ex.total_triggers) or 0) + times
                ex.total_chips_given = (tonumber(ex.total_chips_given) or 0) + gain
            end
            if type(biko.juice_up) == "function" then
                pcall(biko.juice_up, biko, 0.4, 0.4)
            end
            if SMODS and SMODS.calculate_effect then
                local msg = (localize and localize({ type = "variable", key = "a_chips", vars = { gain } }))
                    or ("+" .. tostring(gain))
                pcall(SMODS.calculate_effect, {
                    message = msg,
                    colour = (G and G.C and G.C.CHIPS) or (G and G.C and G.C.UMAX and G.C.UMAX.TRACK),
                }, biko)
            end
        end
    end
    return times
end

function UmaX.sync_biko_from_global_counts(scoring_hand)
    local cur_sb = UmaX.get_global_sb_count()
    if UmaX._biko_synced_sb == nil or cur_sb < UmaX._biko_synced_sb then
        UmaX._biko_synced_sb = cur_sb
        return 0
    end
    local delta = cur_sb - UmaX._biko_synced_sb
    if delta <= 0 then return 0 end
    UmaX._biko_synced_sb = cur_sb
    local sh = (type(scoring_hand) == "table" and #scoring_hand > 0) and scoring_hand
        or (type(UmaX._active_scoring_hand) == "table" and #UmaX._active_scoring_hand > 0 and UmaX._active_scoring_hand)
        or nil
    if sh then
        return UmaX.notify_biko_spread_or_bloom(sh, delta)
    end
    return 0
end

function UmaX.install_biko_base_spread_hooks()
    if type(Uma_Tact_refresh) == "function" and not UmaX._biko_tact_refresh_hooked then
        UmaX._biko_tact_refresh_hooked = true
        local prev_tact_refresh = Uma_Tact_refresh
        function Uma_Tact_refresh(...)
            local ret = prev_tact_refresh(...)
            if not UmaX._inside_umax_sb_inc then
                UmaX.sync_biko_from_global_counts(UmaX._active_scoring_hand)
            end
            return ret
        end
    end
    local base_mod = SMODS and SMODS.Mods and SMODS.Mods.Umamusume or nil
    if not base_mod and SMODS and type(SMODS.mod_list) == "table" then
        for _, m in ipairs(SMODS.mod_list) do
            if type(m) == "table" and m.id == "Umamusume" then
                base_mod = m
                break
            end
        end
    end
    if base_mod and type(base_mod.calculate) == "function" and not base_mod._umax_biko_calc_hooked then
        base_mod._umax_biko_calc_hooked = true
        local prev_base_calc = base_mod.calculate
        base_mod.calculate = function(self, context)
            if context and context.after and type(context.scoring_hand) == "table" then
                UmaX._active_scoring_hand = context.scoring_hand
            end
            local res = prev_base_calc(self, context)
            if context and context.after and type(context.scoring_hand) == "table" then
                UmaX.sync_biko_from_global_counts(context.scoring_hand)
            end
            return res
        end
    end
end
UmaX.install_biko_base_spread_hooks()
UmaX.register_post_inject("biko_base_spread_hooks", UmaX.install_biko_base_spread_hooks)

function UmaX.increment_spread(amount, scoring_hand)
    UmaX.ensure_state()
    local delta = amount or 1
    if G and G.GAME and G.GAME.uma_global_counts then
        G.GAME.uma_global_counts.spread = (G.GAME.uma_global_counts.spread or 0) + delta
    end
    UmaX._biko_synced_sb = UmaX.get_global_sb_count()
    UmaX._inside_umax_sb_inc = true
    UmaX.safe_tact_refresh()
    UmaX._inside_umax_sb_inc = false
    if scoring_hand then
        UmaX.notify_biko_spread_or_bloom(scoring_hand, delta)
    end
end

function UmaX.increment_bloom(amount, scoring_hand)
    UmaX.ensure_state()
    local delta = amount or 1
    if G and G.GAME and G.GAME.uma_global_counts then
        G.GAME.uma_global_counts.bloom = (G.GAME.uma_global_counts.bloom or 0) + delta
    end
    UmaX._biko_synced_sb = UmaX.get_global_sb_count()
    UmaX._inside_umax_sb_inc = true
    UmaX.safe_tact_refresh()
    UmaX._inside_umax_sb_inc = false
    if scoring_hand then
        UmaX.notify_biko_spread_or_bloom(scoring_hand, delta)
    end
end

function UmaX.spread_one_in_hand(scoring_hand, seed_tag)
    if type(scoring_hand) ~= "table" then return nil end
    local eligible = {}
    for _, v in ipairs(scoring_hand) do
        if v and (UmaX.has_enhancement(v, "m_stone") or UmaX.is_unenhanced(v)) then
            eligible[#eligible + 1] = v
        end
    end
    if #eligible == 0 then return nil end

    local idx = 1
    if #eligible > 1 and pseudorandom then
        idx = pseudorandom(seed_tag or "umax_spread", 1, #eligible)
    end
    local target = eligible[idx]
    if not target then return nil end

    if UmaX.has_enhancement(target, "m_stone") then
        target:set_ability("m_uma_mossy", nil, true)
    else
        target:set_ability("m_uma_turf", nil, true)
    end
    UmaX.increment_spread(1, scoring_hand)
    if SMODS and SMODS.calculate_effect then
        SMODS.calculate_effect({
            message = UmaX.safe_localize("uma_spread", "蔓延！", "Spread!"),
            colour = (G.C.UMA and G.C.UMA.TURF) or G.C.UMAX.TRACK,
        }, target)
    end
    return target
end

function UmaX.bloom_random_hand_turf(source_card, seed_tag, scoring_hand, exclude_map)
    if not (G and G.hand and G.hand.cards) then return nil end
    local turf_cards = {}
    for _, c in ipairs(G.hand.cards) do
        if c and not c.removed and not c.getting_sliced and not (exclude_map and exclude_map[c])
            and UmaX.has_enhancement(c, "m_uma_turf")
        then
            turf_cards[#turf_cards + 1] = c
        end
    end
    if #turf_cards == 0 then return nil end

    local idx = 1
    if #turf_cards > 1 and pseudorandom then
        idx = pseudorandom(seed_tag or "umax_bloom", 1, #turf_cards)
    end
    local target = turf_cards[idx]
    if not target then return nil end

    target:set_ability("m_uma_blossom", nil, true)
    UmaX.increment_bloom(1, scoring_hand)
    if SMODS and SMODS.calculate_effect then
        SMODS.calculate_effect({
            message = UmaX.safe_localize("uma_bloom", "绽放！", "Bloom!"),
            colour = (G.C.UMA and G.C.UMA.BLOSSOM) or G.C.UMAX.PINK,
        }, target)
    end
    return target
end

-- ============================================================================
-- Hand Timing, Scoring & Economy Helpers
-- ============================================================================
function UmaX.is_first_hand()
    if not (G and G.GAME and G.GAME.current_round) then return false end
    return (G.GAME.current_round.hands_played or 0) == 0
end

function UmaX.is_last_hand()
    if not (G and G.GAME and G.GAME.current_round) then return false end
    return G.GAME.current_round.hands_left == 0
end

function UmaX.is_mid_hand()
    if not (G and G.GAME and G.GAME.current_round) then return false end
    return (not UmaX.is_first_hand()) and (not UmaX.is_last_hand())
end

function UmaX.was_hand_first()
    local st = UmaX.ensure_state()
    if st and st.round_before_seen then
        return st.round_cur_hand_is_first == true
    end
    return UmaX.is_first_hand()
end

function UmaX.was_hand_mid()
    local st = UmaX.ensure_state()
    if st and st.round_before_seen then
        return st.round_cur_hand_is_mid == true
    end
    return UmaX.is_mid_hand()
end

function UmaX.was_hand_last()
    local st = UmaX.ensure_state()
    if st and st.round_before_seen then
        return st.round_cur_hand_is_last == true
    end
    return UmaX.is_last_hand()
end

function UmaX.has_discarded_this_round()
    if not (G and G.GAME and G.GAME.current_round) then return false end
    return (G.GAME.current_round.discards_used or 0) > 0
end

function UmaX.is_under_blind_ratio(ratio)
    if not (G and G.GAME and G.GAME.blind) then return false end
    local st = UmaX.ensure_state()
    local active_chips = G.GAME.blind.chips or 0
    local blind_chips = (active_chips > 0) and active_chips or ((st and st.round_initial_blind_chips) or 0)
    if blind_chips <= 0 then return false end
    local current_chips = math.max(G.GAME.chips or 0, (st and st.round_expected_chips) or 0)
    return current_chips < (blind_chips * (ratio or 0.5))
end

function UmaX.is_end_of_round_main(context)
    if not context or not context.end_of_round then return false end
    if context.game_over then return false end
    if context.playing_card_end_of_round or context.individual or context.repetition
        or context.debuffed_individual or context.debuffed_repetition or context.retrigger_joker_check
    then
        return false
    end
    if context.destroy_card or context.other_card or context.other_joker or context.other_consumeable then
        return false
    end
    -- Real Steamodded v26.1223.0 (src/utils.lua:1817, 1911, 2200-2207) sets
    -- context.main_eval = true and context.cardarea = G.jokers during 'jokers',
    -- clears main_eval during 'playing_cards' (setting cardarea = deck/hand/discard),
    -- and sets context.main_eval = true again for 'individual' (mod:calculate) while
    -- leaving context.cardarea non-nil! Rejecting context.cardarea here would kill
    -- ALL main EOR awakenings (Bakushin/Haru/Spe/etc.) & Tactical Bounties in real Balatro.
    if context.main_eval ~= nil then
        return context.main_eval and true or false
    end
    if context.cardarea and G
        and (context.cardarea == G.hand or context.cardarea == G.play or context.cardarea == G.deck or context.cardarea == G.discard)
    then
        return false
    end
    return true
end

-- Real Steamodded v26.1223.0 dispatches { main_scoring = true } (without cardarea/individual)
-- to SMODS.current_mod.calculate ('individual' target), NOT context.joker_main.
function UmaX.is_mod_main_scoring(context)
    if not context then return false end
    if context.main_scoring and not context.cardarea and not context.individual then
        return true
    end
    if context.joker_main then
        return true
    end
    return false
end

function UmaX.give_dollars(amount)
    if not amount or amount == 0 then return 0 end
    if ease_dollars then
        ease_dollars(amount)
    elseif G and G.GAME then
        G.GAME.dollars = (G.GAME.dollars or 0) + amount
    end
    return amount
end

function UmaX.add_slipstream(amount)
    local st = UmaX.ensure_state()
    if not st then return 0 end
    st.slipstream_stacks = math.max(0, (st.slipstream_stacks or 0) + (amount or 1))
    return st.slipstream_stacks
end

function UmaX.get_round_hands_used()
    local cr_played = (G and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_played) or 0
    if cr_played > 0 then
        return cr_played
    end
    local st = UmaX.ensure_state()
    return (st and type(st.round_hand_scores) == "table") and #st.round_hand_scores or 0
end

function UmaX.is_highest_level_hand(hand_name)
    if not (hand_name and G and G.GAME and G.GAME.hands) then return false end
    local target = G.GAME.hands[hand_name]
    if type(target) ~= "table" then return false end
    local target_lvl = tonumber(target.level) or target.level or 1
    local max_lvl = target_lvl
    for _, data in pairs(G.GAME.hands) do
        if type(data) == "table" and data.visible ~= false and data.level ~= nil then
            local lvl = tonumber(data.level) or data.level
            if lvl > max_lvl then max_lvl = lvl end
        end
    end
    return target_lvl >= max_lvl
end

function UmaX.get_primary_poker_hand()
    if not (G and G.GAME and G.GAME.hands) then return nil end
    local best_name, best_lvl, best_played = nil, -1, -1
    for name, data in pairs(G.GAME.hands) do
        if type(data) == "table" and data.visible ~= false and data.level ~= nil then
            local lvl = tonumber(data.level) or data.level
            local played = tonumber(data.played) or 0
            if lvl > best_lvl or (lvl == best_lvl and played > best_played) then
                best_name, best_lvl, best_played = name, lvl, played
            end
        end
    end
    return best_name
end

-- Returns rank (1 = most played, 2 = 2nd most played, etc.) and whether 1st & 2nd are tied
function UmaX.get_hand_play_rank(hand_name)
    if not (hand_name and G and G.GAME and G.GAME.hands and G.GAME.hands[hand_name]) then
        return nil, false
    end
    local list = {}
    for name, data in pairs(G.GAME.hands) do
        if type(data) == "table" and (data.visible ~= false or (data.played or 0) > 0) then
            list[#list + 1] = { name = name, played = tonumber(data.played) or 0 }
        end
    end
    table.sort(list, function(a, b)
        if a.played ~= b.played then return a.played > b.played end
        return a.name < b.name
    end)
    local tied_1_2 = (#list >= 2 and list[1].played == list[2].played and list[1].played > 0)
    local target_played = tonumber(G.GAME.hands[hand_name].played) or 0
    if target_played <= 0 then
        -- If target has 0 plays, check strict 2nd distinct rank
        for idx, item in ipairs(list) do
            if item.name == hand_name then
                return idx, tied_1_2
            end
        end
        return nil, tied_1_2
    end
    -- Find distinct played counts
    local distinct_counts = {}
    for _, item in ipairs(list) do
        if #distinct_counts == 0 or distinct_counts[#distinct_counts] ~= item.played then
            distinct_counts[#distinct_counts + 1] = item.played
        end
    end
    if tied_1_2 and target_played == list[1].played then
        return 1, true
    end
    for r, cnt in ipairs(distinct_counts) do
        if cnt == target_played then
            return r, tied_1_2
        end
    end
    return nil, tied_1_2
end

function UmaX.is_hidden_poker_hand(hand_name)
    if not hand_name then return false end
    if hand_name == "uma_perfect_pair" or hand_name == "Five of a Kind"
        or hand_name == "Flush House" or hand_name == "Flush Five"
    then
        return true
    end
    if G and G.GAME and type(G.GAME.uma_hidden_hands) == "table" then
        for _, h in ipairs(G.GAME.uma_hidden_hands) do
            if h == hand_name then return true end
        end
    end
    return false
end

function UmaX.level_up_hand(card, hand_name, amount)
    if not (hand_name and G and G.GAME and G.GAME.hands and G.GAME.hands[hand_name]) then
        return false
    end
    local amt = amount or 1
    if level_up_hand then
        level_up_hand(card, hand_name, true, amt)
        return true
    end
    local h = G.GAME.hands[hand_name]
    h.level = (h.level or 1) + amt
    if h.l_chips and h.chips then h.chips = h.chips + h.l_chips * amt end
    if h.l_mult and h.mult then h.mult = h.mult + h.l_mult * amt end
    return true
end

function UmaX.is_strictly_increasing_scores(scores)
    if type(scores) ~= "table" or #scores < 2 then return false end
    for i = 2, #scores do
        if not (scores[i] and scores[i - 1] and scores[i] > scores[i - 1]) then
            return false
        end
    end
    return true
end

function UmaX.get_joker_index(card)
    if not (card and G and G.jokers and G.jokers.cards) then return nil end
    for i = 1, #G.jokers.cards do
        if G.jokers.cards[i] == card then return i end
    end
    return nil
end

function UmaX.get_left_adjacent_uma(card)
    local idx = UmaX.get_joker_index(card)
    if not idx or idx <= 1 then return nil end
    local left = G.jokers.cards[idx - 1]
    if left and left ~= card and UmaX.is_uma_joker(left) then return left end
    return nil
end

function UmaX.get_right_adjacent_uma(card)
    local idx = UmaX.get_joker_index(card)
    if not idx or idx >= #G.jokers.cards then return nil end
    local right = G.jokers.cards[idx + 1]
    if right and right ~= card and UmaX.is_uma_joker(right) then return right end
    return nil
end

function UmaX.get_leftmost_copyable_uma(exclude_card)
    if not (G and G.jokers and G.jokers.cards) then return nil end
    for _, j in ipairs(G.jokers.cards) do
        if j and j ~= exclude_card and not j.debuff and UmaX.is_uma_joker(j) then
            local c = j.config and j.config.center
            if c and c.blueprint_compat then
                return j
            end
        end
    end
    return nil
end

function UmaX.has_voucher(key)
    if type(key) ~= "string" then return false end
    return (G and G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers[key]) and true or false
end

function UmaX.get_selected_back_key()
    if G and G.GAME and G.GAME.selected_back then
        local sb = G.GAME.selected_back
        if sb.effect and sb.effect.center and type(sb.effect.center.key) == "string" then
            return sb.effect.center.key
        end
        if type(sb.key) == "string" then
            return sb.key
        end
        if type(sb.name) == "string" and string.sub(sb.name, 1, 2) == "b_" then
            return sb.name
        end
    end
    return nil
end

function UmaX.is_tactic_contract_card(card)
    if not card then return false end
    local ck = UmaX.get_card_key(card)
    return type(ck) == "string" and string.sub(ck, 1, 14) == "c_umax_tactic_"
end

function UmaX.is_tactic_token(card)
    if not card then return false end
    if card._umax_tactic_token or card._umax_system_token then return true end
    if card.ability and (card.ability._umax_tactic_token or card.ability._umax_system_token) then return true end
    local center = card.config and card.config.center
    if center and (center._umax_tactic_token or center._umax_system_token) then return true end
    local ck = UmaX.get_card_key(card)
    if type(ck) == "string" and (
        string.sub(ck, 1, 14) == "c_umax_tactic_"
        or ck == "c_umax_trainee_draft"
        or ck == "c_umax_weather_monitor"
    ) then
        return true
    end
    return false
end

function UmaX.count_real_consumables()
    if not (G and G.consumeables and G.consumeables.cards) then return 0 end
    local cnt = 0
    for _, c in ipairs(G.consumeables.cards) do
        if c and not UmaX.is_tactic_token(c) then
            cnt = cnt + 1
        end
    end
    return cnt
end

function UmaX.get_real_consumable_limit()
    if not (G and G.consumeables and G.consumeables.config) then return 2 end
    local raw_lim = G.consumeables.config.card_limit or 2
    local tok_neg = 0
    if G.consumeables.cards then
        for _, c in ipairs(G.consumeables.cards) do
            if c and UmaX.is_tactic_token(c) and c.edition and c.edition.negative then
                tok_neg = tok_neg + 1
            end
        end
    end
    return math.max(0, raw_lim - tok_neg)
end

function UmaX.can_spawn_consumable()
    if not (G and G.consumeables and G.consumeables.cards and G.consumeables.config) then
        return false
    end
    local limit = G.consumeables.config.card_limit or 0
    local buffer = (G.GAME and G.GAME.consumeable_buffer) or 0
    return (#G.consumeables.cards + buffer) < limit
end

function UmaX.spawn_consumable(set_name, forced_key, edition, seed_tag)
    if not (G and G.consumeables and SMODS and SMODS.add_card) then return nil end
    if edition ~= "e_negative" and not UmaX.can_spawn_consumable() then
        return nil
    end
    local spec = {
        set = set_name or "Tarot",
        area = G.consumeables,
        key_append = seed_tag or "umax_spawn",
    }
    if forced_key and G.P_CENTERS and G.P_CENTERS[forced_key] then
        spec.key = forced_key
    end
    if edition then
        spec.edition = edition
    end
    local created = SMODS.add_card(spec)
    if created and edition == "e_negative" and not (created.edition and created.edition.negative) then
        if created.set_edition then
            created:set_edition("e_negative", true, true)
        else
            created.edition = { negative = true, key = "e_negative" }
        end
    end
    return created
end

function UmaX.create_playing_card_in_deck(suit_char, rank_char, enh_key, target_area)
    if not (G and G.P_CARDS) then return nil end
    local pkey = (suit_char or "H") .. "_" .. (rank_char or "Q")
    local p_card = G.P_CARDS[pkey]
    if not p_card then return nil end
    local new_card = nil
    if card_from_control then
        new_card = card_from_control({ s = suit_char or "H", r = rank_char or "Q", e = enh_key or "c_base" })
    elseif Card then
        local center = (enh_key and G.P_CENTERS[enh_key]) or G.P_CENTERS.c_base
        new_card = Card(0, 0, G.CARD_W or 1, G.CARD_H or 1, p_card, center)
        if G.playing_cards then table.insert(G.playing_cards, new_card) end
        local area = target_area or G.deck
        if area and area.emplace then area:emplace(new_card) end
    end
    if new_card and target_area and new_card.area ~= target_area then
        if new_card.area and new_card.area.remove_card then new_card.area:remove_card(new_card) end
        if target_area.emplace then target_area:emplace(new_card) end
    end
    return new_card
end

function UmaX.evaluate_hand_outcome(context)
    if type(context) == "table" and cached_hand_outcomes[context] then
        local c = cached_hand_outcomes[context]
        return c[1], c[2], c[3], c[4]
    end

    local st = UmaX.ensure_state()
    local pre = (st and st.round_pre_hand_chips) or 0
    local cur_chips = (G and G.GAME and G.GAME.chips) or 0
    local raw_score = (context and context.hand_score) or nil
    local last_score = (SMODS and type(SMODS.last_hand_score) == "number") and SMODS.last_hand_score or nil
    local hand_score
    if raw_score ~= nil then
        hand_score = raw_score
    elseif last_score ~= nil and last_score >= 0 then
        hand_score = last_score
    elseif SMODS and SMODS.calculate_round_score and G and G.GAME and G.GAME.current_scoring_calculation then
        hand_score = math.floor(SMODS.calculate_round_score())
    elseif cur_chips > pre then
        hand_score = cur_chips - pre
    else
        hand_score = math.floor((hand_chips or 0) * (mult or 0))
    end
    local projected_total = math.max(cur_chips, pre + hand_score)
    local blind_chips = (G and G.GAME and G.GAME.blind and G.GAME.blind.chips) or 0
    local beat_blind = (blind_chips > 0) and (projected_total >= blind_chips) or false
    local failed_blind = (blind_chips > 0) and (projected_total < blind_chips) or false

    if type(context) == "table" then
        cached_hand_outcomes[context] = { hand_score, projected_total, beat_blind, failed_blind }
    end
    return hand_score, projected_total, beat_blind, failed_blind
end

function UmaX.did_hand_fail_blind(context)
    local _, _, _, failed = UmaX.evaluate_hand_outcome(context)
    return failed
end

function UmaX.did_hand_beat_blind(context)
    local _, _, beat, _ = UmaX.evaluate_hand_outcome(context)
    return beat
end

function UmaX.reset_round_state()
    local st = UmaX.ensure_state()
    if not st then return end
    -- Restore only previous round's stale temporary hand size delta (keep bonuses applied by jokers in this same setting_blind)
    if st.stale_round_hand_size_bonus and st.stale_round_hand_size_bonus ~= 0 and G and G.hand and G.hand.change_size then
        G.hand:change_size(-st.stale_round_hand_size_bonus)
        st.applied_round_hand_size_bonus = math.max(0, (st.applied_round_hand_size_bonus or 0) - st.stale_round_hand_size_bonus)
    end
    st.stale_round_hand_size_bonus = 0
    if st.next_round_hand_size_bonus and st.next_round_hand_size_bonus ~= 0 and G and G.hand and G.hand.change_size then
        G.hand:change_size(st.next_round_hand_size_bonus)
        st.applied_round_hand_size_bonus = (st.applied_round_hand_size_bonus or 0) + st.next_round_hand_size_bonus
    end
    st.next_round_hand_size_bonus = 0

    st.slipstream_stacks = 0
    st.round_failed_hands = 0
    st.round_hand_scores = {}
    st.round_pre_hand_chips = (G and G.GAME and G.GAME.chips) or 0
    st.round_expected_chips = st.round_pre_hand_chips
    st.round_initial_blind_chips = (G and G.GAME and G.GAME.blind and G.GAME.blind.chips) or 0
    st.round_last_hand_name = nil
    st.round_highest_hand_played = nil
    st.round_black_discards = 0
    st.round_warm_discarded = false
    st.round_first_hand_score = nil
    st.round_first_hand_under_25 = false
    st.round_last_play_count = nil
    st.round_prob_successes = 0
    st.round_prob_fails = 0
    st.round_consumables_used = 0
    st.round_lucky_misses = 0
    st.round_dirt_triggers = 0
    st.round_dirt_suits = {}
    st.round_lovesonly_chain = 0
    st.round_miracle_xmult_bonus = 0
    st.round_ines_second_hand_boost = false
    st.round_buena_applied = false
    st.round_before_seen = false
    st.round_cur_hand_is_first = false
    st.round_cur_hand_is_mid = false
    st.round_cur_hand_is_last = false
    st.round_miracle_first_used = false
    st.round_tactic_discards = 0
    st.round_tactic_late_chips = 0
    st.round_tactic_bounty_paid = false
    st.round_pre_last_hand_under_50 = false
    st.round_pre_last_hand_under_60 = false
    st.round_bloodline_destroy_dollars = 0
    st.round_groundskeeper_used = false
    st.weather_changed_for_zephyr = false
    -- Clear blind_skipped_last AFTER jokers have already evaluated context.setting_blind
    st.blind_skipped_last = false
end

function UmaX.on_hand_before(context)
    if not context or seen_before_ctx[context] then return end
    seen_before_ctx[context] = true
    UmaX._hand_biko_notified_count = 0
    if type(context.scoring_hand) == "table" then
        UmaX._active_scoring_hand = context.scoring_hand
    end
    local cur_sb = UmaX.get_global_sb_count()
    UmaX._hand_pre_sb = cur_sb
    if UmaX._biko_synced_sb == nil or cur_sb < UmaX._biko_synced_sb then
        UmaX._biko_synced_sb = cur_sb
    end
    local st = UmaX.ensure_state()
    if not st then return end
    st.round_before_seen = true
    st.round_cur_hand_is_first = UmaX.is_first_hand()
    st.round_cur_hand_is_mid = UmaX.is_mid_hand()
    st.round_cur_hand_is_last = UmaX.is_last_hand()
    st.round_pre_hand_chips = math.max((G and G.GAME and G.GAME.chips) or 0, st.round_expected_chips or 0)
    if context.scoring_name then
        st.round_last_hand_name = context.scoring_name
        if UmaX.is_highest_level_hand(context.scoring_name) then
            st.round_highest_hand_played = context.scoring_name
        end
    end
end

function UmaX.on_hand_after(context)
    if not context or seen_after_ctx[context] then return end
    seen_after_ctx[context] = true
    local st = UmaX.ensure_state()
    if not st then return end
    local hand_score, projected_total, _, failed = UmaX.evaluate_hand_outcome(context)
    st.round_hand_scores[#st.round_hand_scores + 1] = hand_score
    if #st.round_hand_scores == 1 then
        st.round_first_hand_score = hand_score
        local bchips = (G and G.GAME and G.GAME.blind and G.GAME.blind.chips) or st.round_initial_blind_chips or 0
        st.round_first_hand_under_25 = (bchips > 0) and (hand_score < bchips * 0.25) or false
    end
    if failed then
        st.round_failed_hands = (st.round_failed_hands or 0) + 1
    end
    st.round_expected_chips = projected_total
    st.round_pre_hand_chips = projected_total
    if context.full_hand then
        st.round_last_play_count = #context.full_hand
    elseif context.scoring_hand then
        st.round_last_play_count = #context.scoring_hand
    end
end

-- ============================================================================
-- Global Calculators & Listeners
-- ============================================================================
function UmaX.register_global_calculator(name, fn)
    if type(name) == "string" and type(fn) == "function" then
        if not UmaX._global_calculators[name] then
            UmaX._global_calculator_order[#UmaX._global_calculator_order + 1] = name
        end
        UmaX._global_calculators[name] = fn
    end
end

function UmaX.register_late_global_calculator(name, fn)
    if type(name) == "string" and type(fn) == "function" then
        if not UmaX._late_global_calculators[name] then
            UmaX._late_global_calculator_order[#UmaX._late_global_calculator_order + 1] = name
        end
        UmaX._late_global_calculators[name] = fn
    end
end

function UmaX.register_prob_listener(name, fn)
    if type(name) == "string" and type(fn) == "function" then
        UmaX._prob_listeners[name] = fn
    end
end

function UmaX.register_debuff_listener(name, fn)
    if type(name) == "string" and type(fn) == "function" then
        UmaX._debuff_listeners[name] = fn
    end
end

UmaX.register_global_calculator("core_lifecycle", function(context)
    if not context then return nil end
    local st = UmaX.ensure_state()

    if (context.setting_blind or context.press_play or context.before) and G and G.GAME then
        G.GAME.uma_dirt_value = 0
    end

    if context.setting_blind then
        clear_teio_absorbed_cache()
        if UmaX.flush_ramonu_protection then UmaX.flush_ramonu_protection() end
        UmaX.reset_round_state()
        -- Global fallback for j_uma_oguri state reset (covers debuffed/overtrain_injury Oguri skipped by eval_card)
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                if j and UmaX.get_card_key(j) == "j_uma_oguri" and j.ability and type(j.ability.extra) == "table" then
                    if j.ability.extra.state ~= 0 then
                        j.ability.extra.state = 0
                        if not (UmaX.is_awakened and UmaX.is_awakened(j)) then
                            local sp = j.children and j.children.center
                            if sp and type(sp.set_sprite_pos) == "function" then
                                pcall(sp.set_sprite_pos, sp, { x = 5, y = 0 })
                            end
                        end
                    end
                end
            end
        end
    end

    if context.before then
        if UmaX.flush_ramonu_protection then UmaX.flush_ramonu_protection() end
        UmaX.on_hand_before(context)
    end

    if context.after then
        if UmaX.flush_ramonu_protection then UmaX.flush_ramonu_protection() end
        UmaX.on_hand_after(context)
    end

    if context.discard and context.other_card and st then
        if UmaX.card_matches_suit(context.other_card, "Spades")
            or UmaX.card_matches_suit(context.other_card, "Clubs")
        then
            st.round_black_discards = (st.round_black_discards or 0) + 1
        end
        if UmaX.card_matches_suit(context.other_card, "Hearts")
            or UmaX.card_matches_suit(context.other_card, "Diamonds")
        then
            st.round_warm_discarded = true
        end
    end

    if context.reroll_shop and st then
        st.ante_rerolls = (st.ante_rerolls or 0) + 1
    end

    if context.starting_shop and st then
        heal_rice_self_debuff()
        if st.applied_round_hand_size_bonus and st.applied_round_hand_size_bonus ~= 0 and G and G.hand and G.hand.change_size then
            G.hand:change_size(-st.applied_round_hand_size_bonus)
        end
        st.applied_round_hand_size_bonus = 0
        st.stale_round_hand_size_bonus = 0
        st.shop_used_sets = {}
        st.shop_cesario_paid = false
        if st.pocket_free_packs and G and G.shop_booster and G.shop_booster.cards then
            for _, pack in ipairs(G.shop_booster.cards) do
                if pack then pack.cost = 0 end
            end
        end
    end

    if context.remove_playing_cards then
        UmaX._remove_ctx_fired_for_batch = true
    end

    if context.ending_shop and st then
        st.fine_low_cash_armed = ((G and G.GAME and G.GAME.dollars) or 0) < 5
        st.pocket_free_packs = false
    end

    if context.skip_blind and st then
        if st.applied_round_hand_size_bonus and st.applied_round_hand_size_bonus ~= 0 and G and G.hand and G.hand.change_size then
            G.hand:change_size(-st.applied_round_hand_size_bonus)
        end
        st.applied_round_hand_size_bonus = 0
        st.stale_round_hand_size_bonus = 0
        st.blind_skipped_last = true
    end

    if context.using_consumeable and context.consumeable and st then
        if not UmaX.is_tactic_token(context.consumeable) then
            st.round_consumables_used = (st.round_consumables_used or 0) + 1
            local in_blind = (UmaX.is_in_active_blind and UmaX.is_in_active_blind())
                or (G and G.GAME and G.GAME.blind and G.GAME.blind.in_blind)
            if not in_blind then
                local set_name = context.consumeable.ability and context.consumeable.ability.set or "Other"
                st.shop_used_sets[set_name] = true
            end
        end
    end

    -- Apply permanent K.S. Miracle bequeathed Xmult on blessed Uma Jokers
    if context.other_joker and context.other_joker.ability and type(context.other_joker.ability.extra) == "table"
        and (context.other_joker.ability.extra.umax_ks_xmult or 0) > 0
        and not context.other_joker.debuff
    then
        return {
            xmult = 1 + context.other_joker.ability.extra.umax_ks_xmult,
            message_card = context.other_joker,
        }
    end

    -- Reset temp Buena Vista steel cards, Rice self-debuff & per-round caches at end of round
    if UmaX.is_end_of_round_main(context) and st then
        st.stale_round_hand_size_bonus = st.applied_round_hand_size_bonus or 0
        clear_teio_absorbed_cache()
        if UmaX.flush_ramonu_protection then UmaX.flush_ramonu_protection() end
        heal_rice_self_debuff()
    end
    if UmaX.is_end_of_round_main(context) and G and G.playing_cards then
        for _, pc in ipairs(G.playing_cards) do
            if pc and pc.ability and pc.ability.umax_temp_steel then
                pc.ability.umax_temp_steel = nil
                if UmaX.has_enhancement(pc, "m_steel") and pc.set_ability then
                    pc:set_ability("c_base", nil, true)
                end
            end
        end
        if G.GAME and G.GAME.blind and G.GAME.blind.boss and st then
            st.ante_rerolls = 0
        end
    end

    return nil
end)

-- Late global sync: safety net for any spread/bloom that mutated uma_global_counts directly
UmaX.register_late_global_calculator("biko_base_spread_sync", function(context)
    if not context then return nil end
    if context.setting_blind then
        UmaX._active_scoring_hand = nil
        UmaX._biko_synced_sb = UmaX.get_global_sb_count()
        return nil
    end
    if context.after and type(context.scoring_hand) == "table" then
        UmaX._active_scoring_hand = context.scoring_hand
        UmaX.sync_biko_from_global_counts(context.scoring_hand)
    end
    if context.end_of_round and UmaX.is_end_of_round_main(context) then
        UmaX._active_scoring_hand = nil
    end
    return nil
end)

-- ============================================================================
-- Pure 128-Uma Joker Pool Enforcement (Zero Vanilla Joker Leakage)
-- ============================================================================
if get_current_pool and not UmaX._v2_pool_hooked then
    UmaX._v2_pool_hooked = true
    local old_get_current_pool = get_current_pool
    function get_current_pool(_type, _rarity, _legendary, _append)
        local pool, pool_key = old_get_current_pool(_type, _rarity, _legendary, _append)
        if _type ~= "Joker" then
            return pool, pool_key
        end

        UmaX.sync_registered_uma_jokers()

        local pure_mode = not (UmaX.config and UmaX.config.pure_uma_pool == false)

        -- Handle Legendary / Soul pool explicitly so all 6 Legendary Umas are included
        if _legendary or _rarity == 4 or _rarity == "Legendary" then
            local leg_pool = {}
            local seen_leg = {}
            if not pure_mode and type(pool) == "table" then
                for _, key in ipairs(pool) do
                    if key ~= "UNAVAILABLE" and not seen_leg[key] then
                        seen_leg[key] = true
                        leg_pool[#leg_pool + 1] = key
                    end
                end
            end
            for _, lkey in ipairs(UmaX.LEGENDARY_UMA_KEYS) do
                local center = G and G.P_CENTERS and G.P_CENTERS[lkey]
                local banned = G and G.GAME and G.GAME.banned_keys and G.GAME.banned_keys[lkey]
                local used = G and G.GAME and G.GAME.used_jokers and G.GAME.used_jokers[lkey]
                if center and not banned and not used and not seen_leg[lkey] then
                    seen_leg[lkey] = true
                    leg_pool[#leg_pool + 1] = lkey
                end
            end
            if #leg_pool == 0 then
                for _, lkey in ipairs(UmaX.LEGENDARY_UMA_KEYS) do
                    if G and G.P_CENTERS and G.P_CENTERS[lkey] then
                        leg_pool[#leg_pool + 1] = lkey
                    end
                end
            end
            if #leg_pool == 0 then
                leg_pool[1] = "j_uma_doto"
            end
            return leg_pool, pool_key or "Joker_uma_legendary"
        end

        -- Pure Uma filter (respects config.pure_uma_pool) + V3.1 deck affinity weighting
        local back_key = UmaX.get_selected_back_key and UmaX.get_selected_back_key() or nil
        local st = G and G.GAME and G.GAME.umax or nil
        local tactic_pool = (back_key == "b_umax_four_styles" and st and st.locked_tactic and UmaX.TACTIC_SYNERGY_POOLS)
            and UmaX.TACTIC_SYNERGY_POOLS[st.locked_tactic] or nil
        local boost_awake = (back_key == "b_umax_tracen_season") and UmaX.AWAKENING_DEFS or nil

        local filtered = {}
        local real_count = 0
        if type(pool) == "table" then
            for _, key in ipairs(pool) do
                if key == "UNAVAILABLE" then
                    -- drop unavailable slots so weights stay clean
                elseif UmaX.is_uma_joker_key(key) then
                    filtered[#filtered + 1] = key
                    real_count = real_count + 1
                    if boost_awake and boost_awake[key] then
                        filtered[#filtered + 1] = key
                    elseif tactic_pool and tactic_pool[key] then
                        filtered[#filtered + 1] = key
                    end
                elseif not pure_mode then
                    filtered[#filtered + 1] = key
                    real_count = real_count + 1
                end
            end
        end

        -- Empty pool fallback: return j_uma_doto (NEVER vanilla j_joker in pure mode)
        if real_count == 0 then
            filtered = { "j_uma_doto" }
        end
        return filtered, pool_key
    end
end

-- ============================================================================
-- Straight & Flush Rule Hooks (Tap Dance City + Dream Journey + Awakened NTR)
-- ============================================================================
function UmaX.eval_straight_v2(hand, min_length, skip, wrap)
    if type(hand) ~= "table" then return {} end
    local eff_min = min_length or 5
    local eff_skip = skip and true or false
    if UmaX.has_owned_joker("j_umax_dream") and G and G.playing_cards and #G.playing_cards <= 36 then
        eff_min = math.min(eff_min, 4)
    end
    if UmaX.has_owned_joker("j_umax_tapdance") then
        eff_skip = true
    end
    if #hand < eff_min then return {} end

    -- Group cards by rank id
    local by_rank = {}
    for _, c in ipairs(hand) do
        local id = UmaX.get_card_rank_id(c)
        if id then
            by_rank[id] = by_rank[id] or {}
            by_rank[id][#by_rank[id] + 1] = c
        end
    end

    -- Build sequence order (Ace high 14..2, plus Ace low 1 if wrap ~= false)
    local max_step = eff_skip and 2 or 1
    local best_seq = nil

    local function find_best(allow_low_ace)
        local ranks = {}
        for r = 2, 14 do
            if by_rank[r] then ranks[#ranks + 1] = r end
        end
        if allow_low_ace and by_rank[14] then
            table.insert(ranks, 1, 1)
        end
        -- Try building longest valid chain
        local i = 1
        while i <= #ranks do
            local seq = { ranks[i] }
            local j = i + 1
            while j <= #ranks do
                local diff = ranks[j] - seq[#seq]
                if diff >= 1 and diff <= max_step then
                    seq[#seq + 1] = ranks[j]
                    j = j + 1
                else
                    break
                end
            end
            if #seq >= eff_min and (not best_seq or #seq > #best_seq) then
                best_seq = seq
            end
            i = i + 1
        end
    end

    find_best(wrap ~= false)
    if not best_seq then return {} end

    local cards = {}
    local used = {}
    for _, r in ipairs(best_seq) do
        local lookup = (r == 1) and 14 or r
        for _, c in ipairs(by_rank[lookup] or {}) do
            if not used[c] then
                used[c] = true
                cards[#cards + 1] = c
            end
        end
    end
    return { cards }
end

function UmaX.eval_flush_v2(hand)
    if type(hand) ~= "table" then return {} end
    local eff_min = 5
    if UmaX.has_owned_joker("j_umax_dream") and G and G.playing_cards and #G.playing_cards <= 36 then
        eff_min = 4
    end
    if #hand < eff_min then return {} end
    for _, suit in ipairs(STANDARD_SUITS) do
        local matched = {}
        for _, c in ipairs(hand) do
            if c and UmaX.card_matches_suit(c, suit) then
                matched[#matched + 1] = c
            end
        end
        if #matched >= eff_min then
            return { matched }
        end
    end
    return {}
end

if not UmaX._straight_flush_hooked then
    UmaX._straight_flush_hooked = true
    local prev_get_straight = get_straight
    function get_straight(hand, min_length, skip, wrap)
        local eff_min = min_length or 5
        local eff_skip = skip and true or false
        local custom = false
        if UmaX.has_owned_joker("j_umax_dream") and G and G.playing_cards and #G.playing_cards <= 36 then
            eff_min = math.min(eff_min, 4)
            custom = true
        end
        if UmaX.has_owned_joker("j_umax_tapdance") then
            eff_skip = true
            custom = true
        end
        if prev_get_straight and not custom then
            return prev_get_straight(hand, eff_min, eff_skip, wrap)
        end
        if prev_get_straight then
            local ok, res = pcall(prev_get_straight, hand, eff_min, eff_skip, wrap)
            if ok and type(res) == "table" and #res > 0 then
                return res
            end
        end
        return UmaX.eval_straight_v2(hand, eff_min, eff_skip, wrap)
    end

    local prev_get_flush = get_flush
    function get_flush(hand)
        local res
        if UmaX.has_owned_joker("j_umax_dream") and G and G.playing_cards and #G.playing_cards <= 36 then
            res = UmaX.eval_flush_v2(hand)
        elseif prev_get_flush then
            res = prev_get_flush(hand)
        else
            res = UmaX.eval_flush_v2(hand)
        end
        -- Awakened Narita Top Road: every Straight also counts as a Straight Flush!
        if (type(res) ~= "table" or #res == 0) and UmaX.is_awakened_ntr_active and UmaX.is_awakened_ntr_active() then
            local st_res = get_straight(hand)
            if type(st_res) == "table" and #st_res > 0 then
                return st_res
            end
        end
        return res
    end

    if SMODS and type(SMODS.four_fingers) == "function" then
        local prev_ff = SMODS.four_fingers
        function SMODS.four_fingers(hand_type)
            local base = prev_ff(hand_type)
            if UmaX.has_owned_joker("j_umax_dream") and G and G.playing_cards and #G.playing_cards <= 36 then
                return math.min(base or 5, 4)
            end
            return base
        end
    end

    if SMODS and type(SMODS.shortcut) == "function" then
        local prev_sc = SMODS.shortcut
        function SMODS.shortcut()
            if UmaX.has_owned_joker("j_umax_tapdance") then
                return true
            end
            return prev_sc()
        end
    end
end

-- Awakened Jungle Pocket: next shop's booster packs cost $0 until 1 pack is opened
if Card and type(Card.set_cost) == "function" and not UmaX._pocket_cost_hooked then
    UmaX._pocket_cost_hooked = true
    local prev_set_cost = Card.set_cost
    function Card:set_cost()
        local ret = prev_set_cost(self)
        local st = UmaX.ensure_state()
        if st and st.pocket_free_packs and self and self.ability and self.ability.set == "Booster" then
            self.cost = 0
        end
        if self and UmaX.is_tactic_token(self) then
            self.cost = 0
            self.sell_cost = 0
        end
        return ret
    end
end

if Card and type(Card.can_sell_card) == "function" and not UmaX._tactic_sell_hooked then
    UmaX._tactic_sell_hooked = true
    local prev_can_sell = Card.can_sell_card
    function Card:can_sell_card(context)
        if self and UmaX.is_tactic_token(self) then
            return false
        end
        return prev_can_sell(self, context)
    end
end

-- ============================================================================
-- Probability & Debuff Hooks (Chrono Genesis / Marvelous Sunday / Hishi Miracle / Awakened Teio)
-- ============================================================================
if SMODS and SMODS.get_probability_vars and not UmaX._chrono_prob_vars_hooked then
    UmaX._chrono_prob_vars_hooked = true
    local prev_get_prob_vars = SMODS.get_probability_vars
    function SMODS.get_probability_vars(trigger_obj, base_numerator, base_denominator, identifier, from_roll, no_mod)
        local n, d = prev_get_prob_vars(trigger_obj, base_numerator, base_denominator, identifier, from_roll, no_mod)
        if not no_mod and type(n) == "number" then
            local chronos = UmaX.find_owned_jokers("j_umax_chrono", false)
            if #chronos > 0 then
                n = n + #chronos
            end
        end
        return n, d
    end
end

if SMODS and SMODS.pseudorandom_probability and not UmaX._prob_observer_hooked then
    UmaX._prob_observer_hooked = true
    local prev_prob_roll = SMODS.pseudorandom_probability
    function SMODS.pseudorandom_probability(trigger_obj, seed, base_num, base_den, identifier, from_roll)
        local hit = prev_prob_roll(trigger_obj, seed, base_num, base_den, identifier, from_roll)
        local st = UmaX.ensure_state()
        if st then
            if hit then
                st.round_prob_successes = (st.round_prob_successes or 0) + 1
            else
                st.round_prob_fails = (st.round_prob_fails or 0) + 1
            end
        end
        for _, fn in pairs(UmaX._prob_listeners) do
            pcall(fn, hit and true or false, trigger_obj, seed, identifier or seed)
        end
        return hit
    end
end

if SMODS and SMODS.debuff_card and not UmaX._debuff_observer_hooked then
    UmaX._debuff_observer_hooked = true
    local prev_debuff_card = SMODS.debuff_card
    function SMODS.debuff_card(card, debuff, source)
        -- Awakened Tokai Teio is permanently immune to hospital / breakLeg debuff
        if card and debuff and UmaX.get_card_key(card) == "j_uma_teio"
            and card.ability and type(card.ability.extra) == "table" and card.ability.extra.umax_awakened
            and source == "breakLeg"
        then
            return
        end
        -- Awakened Tokai Teio absorbs any teammate/card debuff cleanly BEFORE debuff_sources locks it
        -- Deduplicate per (card, source) within a round (and cap playing-card Boss debuffs to 1/round)
        -- so Boss Blind polls and Tracen overtrain spam cannot farm infinite Xmult.
        if card and debuff and not UmaX._teio_absorbing then
            local teios = UmaX.find_owned_jokers("j_uma_teio", false)
            for _, teio in ipairs(teios) do
                if teio ~= card and UmaX.is_awakened and UmaX.is_awakened(teio) then
                    UmaX._teio_absorbing = true
                    local src_key = tostring(source or "unknown")
                    local repeatable = (src_key == "umax_overtrain_injury" or src_key == "breakLeg")
                    local bucket = card
                    local card_seen = teio_absorbed_round[bucket]
                    local already = (not repeatable) and card_seen and card_seen[src_key]
                    if not already then
                        teio.ability.extra.Xmult = math.floor(((teio.ability.extra.Xmult or 1.25) + 0.35) * 100 + 0.5) / 100
                        if not repeatable then
                            teio_absorbed_round[bucket] = card_seen or {}
                            teio_absorbed_round[bucket][src_key] = true
                        end
                    end
                    prev_debuff_card(card, false, source)
                    card.debuff = false
                    UmaX._teio_absorbing = false
                    return
                end
            end
        end
        local ret = prev_debuff_card(card, debuff, source)
        if debuff and card then
            for _, fn in pairs(UmaX._debuff_listeners) do
                pcall(fn, card, source)
            end
        end
        return ret
    end
end

-- Hook Card:set_debuff so Awakened Tokai Teio also absorbs real Balatro Boss Blind debuffs
-- (Blind:debuff_card -> card:set_debuff(true)) without false-triggering on non-debuffed cards.
if Card and Card.set_debuff and not UmaX._card_set_debuff_hooked then
    UmaX._card_set_debuff_hooked = true
    local prev_set_debuff = Card.set_debuff
    function Card:set_debuff(should_debuff)
        if should_debuff and not UmaX._teio_absorbing then
            local is_perished = self.ability and self.ability.perishable and (self.ability.perish_tally or 0) <= 0
            if not is_perished then
                local teios = UmaX.find_owned_jokers and UmaX.find_owned_jokers("j_uma_teio", false) or {}
                for _, teio in ipairs(teios) do
                    if teio ~= self and UmaX.is_awakened and UmaX.is_awakened(teio) then
                        UmaX._teio_absorbing = true
                        local bucket = (G and self.area == G.jokers) and self or "__boss_playing_cards__"
                        local card_seen = teio_absorbed_round[bucket]
                        if not (card_seen and card_seen.boss_set_debuff) then
                            teio.ability.extra.Xmult = math.floor(((teio.ability.extra.Xmult or 1.25) + 0.35) * 100 + 0.5) / 100
                            teio_absorbed_round[bucket] = card_seen or {}
                            teio_absorbed_round[bucket].boss_set_debuff = true
                        end
                        if self.debuff then prev_set_debuff(self, false) end
                        self.debuff = false
                        UmaX._teio_absorbing = false
                        return
                    end
                end
            end
        end
        return prev_set_debuff(self, should_debuff)
    end
end

-- ============================================================================
-- Run Lifecycle & Mod-Level Calculation Aggregator
-- ============================================================================
if Game and Game.start_run and not UmaX._start_run_hooked then
    UmaX._start_run_hooked = true
    local old_game_start_run = Game.start_run
    function Game:start_run(args)
        local ret = old_game_start_run(self, args)
        UmaX.run_post_inject_wrappers()
        UmaX.ensure_state()
        UmaX._active_scoring_hand = nil
        UmaX._biko_synced_sb = UmaX.get_global_sb_count()
        if UmaX.sync_pearl_subset then UmaX.sync_pearl_subset() end
        if UmaX.sync_all_commons_state then UmaX.sync_all_commons_state(true) end
        UmaX.sync_registered_uma_jokers()
        if UmaX.restore_awakened_sprites then UmaX.restore_awakened_sprites() end
        return ret
    end
end

if SMODS and SMODS.current_mod then
    function SMODS.current_mod.reset_game_globals(run_start)
        if run_start and G and G.GAME then
            G.GAME.umax = nil
        end
        UmaX.ensure_state()
        UmaX.sync_registered_uma_jokers()
    end

    function SMODS.current_mod.calculate(self, context)
        UmaX.ensure_state()
        local combined = nil
        local function collect_result(res)
            if type(res) ~= "table" or next(res) == nil then return end
            local node = {}
            for k, v in pairs(res) do node[k] = v end
            if context and context.individual and context.other_card and node.message_card == nil then
                node.message_card = context.other_card
            end
            if combined == nil then
                combined = node
            else
                if node.prevent_debuff then
                    combined.prevent_debuff = true
                    node.prevent_debuff = nil
                end
                if node.remove then
                    combined.remove = true
                    node.remove = nil
                end
                if context and (context.repetition or context.retrigger_joker_check) and type(node.repetitions) == "number" then
                    combined.repetitions = (type(combined.repetitions) == "number" and combined.repetitions or 0) + node.repetitions
                    node.repetitions = nil
                end
                if next(node) ~= nil then
                    local tail = combined
                    while type(tail.extra) == "table" do
                        tail = tail.extra
                    end
                    tail.extra = node
                end
            end
        end

        for _, name in ipairs(UmaX._global_calculator_order) do
            local fn = UmaX._global_calculators[name]
            collect_result(fn and fn(context) or nil)
        end
        for _, name in ipairs(UmaX._late_global_calculator_order) do
            local fn = UmaX._late_global_calculators[name]
            collect_result(fn and fn(context) or nil)
        end
        return combined
    end
end
