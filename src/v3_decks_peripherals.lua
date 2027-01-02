-- UmaSeasonExpanded V3 Module 3: 4 Reworked Decks (SMODS.Back), Bloodline Inheritance Engine,
-- 4 Tactical Contract Tokens & Bounty Engine, 6 Reworked Vouchers, and 4 Reworked Skip Tags

local bloodline_inherited_seen = setmetatable({}, { __mode = "k" })
local seen_tactic_before = setmetatable({}, { __mode = "k" })
local seen_tactic_after = setmetatable({}, { __mode = "k" })
local seen_voucher_eor = setmetatable({}, { __mode = "k" })
local seen_groundskeeper_after = setmetatable({}, { __mode = "k" })

-- ============================================================================
-- 1. Atlases & Internal Tactic Contract ConsumableType (shop_rate = 0)
-- ============================================================================
SMODS.Atlas({
    key = "umax_backs",
    prefix_config = { key = false },
    path = "umax_backs.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "umax_vouchers",
    prefix_config = { key = false },
    path = "umax_vouchers.png",
    px = 71,
    py = 95,
})

SMODS.Atlas({
    key = "umax_tags",
    prefix_config = { key = false },
    path = "umax_tags.png",
    px = 34,
    py = 34,
})

SMODS.ConsumableType({
    key = "umax_tactic",
    primary_colour = G.C.UMAX.GOLD_PEARL,
    secondary_colour = G.C.UMAX.PACE,
    collection_rows = { 4 },
    shop_rate = 0,
    default = "c_umax_tactic_front",
})

-- ============================================================================
-- 2. Shared Helpers & Dynamic Shop Rates
-- ============================================================================
function UmaX.is_bloodline_deck()
    return UmaX.get_selected_back_key() == "b_umax_spark_bloodline"
end

function UmaX.is_tactic_deck()
    return UmaX.get_selected_back_key() == "b_umax_four_styles"
end

local function safe_notify_v3(text, colour)
    if not text then return end
    if attention_text and G and G.ROOM then
        pcall(attention_text, {
            text = text,
            scale = 0.7,
            hold = 1.6,
            backdrop_colour = colour or G.C.UMAX.GOLD_PEARL,
            align = "cm",
            major = G.ROOM,
            offset = { x = 0, y = -2.1 },
        })
    end
end

local function schedule_run_start(fn)
    if type(fn) ~= "function" then return end
    if G and G.E_MANAGER and Event then
        G.E_MANAGER:add_event(Event({
            func = function()
                fn()
                return true
            end,
        }))
    else
        fn()
    end
end

local function set_enh_safe_v3(card, enh_key)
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

local function spawn_starter_consumable(set_name, key, force_negative_if_full)
    if not (G and G.consumeables and SMODS and SMODS.add_card) then return nil end
    local ed = nil
    if force_negative_if_full and not UmaX.can_spawn_consumable() then
        ed = "e_negative"
    end
    return UmaX.spawn_consumable(set_name, key, ed, "umax_v3_starter")
end

local function pick_distinct_plain_cards(count, seed_tag, require_no_seal)
    local out = {}
    if not (G and G.playing_cards) then return out end
    local pool = {}
    for _, c in ipairs(G.playing_cards) do
        if c and UmaX.is_unenhanced(c) and (not require_no_seal or not c.seal) then
            pool[#pool + 1] = c
        end
    end
    local n = math.min(count, #pool)
    for i = 1, n do
        local idx = 1
        if #pool > 1 and type(pseudorandom) == "function" then
            idx = pseudorandom((seed_tag or "umax_pick") .. "_" .. tostring(i), 1, #pool)
        end
        local picked = table.remove(pool, idx)
        if picked then out[#out + 1] = picked end
    end
    return out
end

function UmaX.refresh_v3_shop_rates()
    if not (G and G.GAME) then return end
    local track_rate = 1.0
    if UmaX.is_dual_track_deck and UmaX.is_dual_track_deck() then
        track_rate = track_rate * 1.5
    end
    if UmaX.has_voucher("v_umax_groundskeeper") then
        track_rate = track_rate * 2.0
    end
    G.GAME.umax_track_rate = track_rate

    local train_rate = 0.9
    if UmaX.is_tracen_deck and UmaX.is_tracen_deck() then
        train_rate = train_rate * 1.5
    end
    if UmaX.has_voucher("v_umax_training_pass") then
        train_rate = train_rate * 2.0
    end
    G.GAME.umax_training_rate = train_rate

    -- Family Tree (Posterity / Pedigree) rate boost for Bloodline Deck & Bloodline Book voucher
    if CssAPI and CssAPI.defaults then
        if not UmaX._base_family_tree_rate then
            UmaX._base_family_tree_rate = CssAPI.defaults.family_tree_rate or 1.25
        end
        local mult = 1.0
        if UmaX.is_bloodline_deck() then mult = mult * 2.0 end
        if UmaX.has_voucher("v_umax_bloodline_book") then mult = mult * 2.0 end
        local new_ft_rate = UmaX._base_family_tree_rate * mult
        CssAPI.defaults.family_tree_rate = new_ft_rate
        if SMODS and SMODS.Rarities then
            for _, rkey in ipairs({ "uma_family_tree_rarity", "family_tree_rarity" }) do
                if SMODS.Rarities[rkey] then
                    SMODS.Rarities[rkey].default_weight = new_ft_rate
                end
            end
        end
        if type(Uma_CSS_check) == "function" then
            pcall(Uma_CSS_check)
        end
    end
end

-- Non-destructive wrapper for Base Mod Turf Booster weights (Groundskeeper x2)
function UmaX.wrap_base_turf_pack_weights()
    local wrapped_any = false
    for _, pkey in ipairs({ "p_uma_turf_normal", "p_uma_turf_jumbo", "p_uma_turf_mega" }) do
        local center = (UmaX.get_center and UmaX.get_center(pkey)) or (G and G.P_CENTERS and G.P_CENTERS[pkey])
        if center and type(center.get_weight) == "function" and not center._umax_v3_turf_weight_wrapped then
            center._umax_v3_turf_weight_wrapped = true
            local orig_gw = center.get_weight
            center.get_weight = function(self, weight, object_type)
                local w = orig_gw(self, weight, object_type) or weight or 1
                if UmaX.has_voucher("v_umax_groundskeeper") then
                    return w * 2
                end
                return w
            end
            wrapped_any = true
        end
    end
    return wrapped_any
end
UmaX.wrap_base_turf_pack_weights()
if UmaX.register_post_inject then
    UmaX.register_post_inject("turf_pack_weights", UmaX.wrap_base_turf_pack_weights)
end

-- ============================================================================
-- 3. Bloodline Inheritance Engine (Deck 3: b_umax_spark_bloodline ONLY)
-- ============================================================================
local function pick_bloodline_heir(exclude_map)
    local candidates = {}
    if G and G.hand and G.hand.cards then
        for _, c in ipairs(G.hand.cards) do
            if c and not c.removed and not (exclude_map and exclude_map[c]) then
                candidates[#candidates + 1] = c
            end
        end
    end
    if #candidates == 0 and G and G.deck and G.deck.cards then
        for _, c in ipairs(G.deck.cards) do
            if c and not c.removed and not (exclude_map and exclude_map[c]) then
                candidates[#candidates + 1] = c
            end
        end
    end
    if #candidates == 0 and G and G.playing_cards then
        for _, c in ipairs(G.playing_cards) do
            if c and not c.removed and not (exclude_map and exclude_map[c]) then
                candidates[#candidates + 1] = c
            end
        end
    end
    if #candidates == 0 then return nil end
    local idx = 1
    if #candidates > 1 and type(pseudorandom) == "function" then
        idx = pseudorandom("umax_bloodline_heir", 1, #candidates)
    end
    return candidates[idx] or candidates[1]
end

-- Non-destructive wrapper for Base Mod Posterity (2->1) & Pedigree (1->2)
local function wrap_family_tree_consumables()
    -- Posterity (2 -> 1): inherits 100% combined perma_bonus + guaranteed spark star upgrade
    local post = (UmaX.get_center and UmaX.get_center("c_uma_posterity")) or (G and G.P_CENTERS and G.P_CENTERS.c_uma_posterity)
    if post and not post._umax_v3_bloodline_wrapped then
        post._umax_v3_bloodline_wrapped = true
        local orig_use = post.use
        post.use = function(self, card, area, copier)
            local p1 = G and G.hand and G.hand.highlighted and G.hand.highlighted[1] or nil
            local p2 = G and G.hand and G.hand.highlighted and G.hand.highlighted[2] or nil
            local sp1 = (p1 and UmaX.is_spark_seal(p1.seal)) and p1.seal or nil
            local sp2 = (p2 and UmaX.is_spark_seal(p2.seal)) and p2.seal or nil
            local st1 = sp1 and UmaX.get_spark_star(p1) or 0
            local st2 = sp2 and UmaX.get_spark_star(p2) or 0

            if not UmaX.is_bloodline_deck() or not (p1 and p2) then
                if not (sp1 or sp2) or not orig_use then
                    return orig_use and orig_use(self, card, area, copier)
                end
                local prev_add = SMODS and SMODS.add_card
                if prev_add then
                    SMODS.add_card = function(spec)
                        local created = prev_add(spec)
                        if created and UmaX.is_spark_seal(created.seal)
                            and (not created.ability or created.ability.umax_spark_star == nil)
                        then
                            local keep_star = 1
                            if sp1 and sp2 and sp1 == sp2 then
                                keep_star = math.max(st1, st2)
                            elseif sp1 and created.seal == sp1 then
                                keep_star = st1
                            elseif sp2 and created.seal == sp2 then
                                keep_star = st2
                            end
                            UmaX.set_spark_seal(created, created.seal, math.max(1, keep_star))
                        end
                        return created
                    end
                end
                local ok, err = pcall(orig_use, self, card, area, copier)
                if prev_add then SMODS.add_card = prev_add end
                if not ok then error(err) end
                return
            end

            local pb1 = (p1 and p1.ability and tonumber(p1.ability.perma_bonus)) or 0
            local pb2 = (p2 and p2.ability and tonumber(p2.ability.perma_bonus)) or 0
            local total_pb = pb1 + pb2

            local child_seal, child_star = nil, nil
            if sp1 and sp2 then
                if st1 > st2 then
                    child_seal = sp1
                elseif st2 > st1 then
                    child_seal = sp2
                else
                    local pick = (type(pseudorandom) == "function") and pseudorandom("umax_post_spark", 1, 2) or 1
                    child_seal = (pick == 1) and sp1 or sp2
                end
                child_star = math.min(3, math.max(2, math.max(st1, st2) + 1))
            elseif sp1 then
                child_seal = sp1
                child_star = math.min(3, st1 + 1)
            elseif sp2 then
                child_seal = sp2
                child_star = math.min(3, st2 + 1)
            end

            -- Prevent normal-destroy listener from double-copying parent stats to bystander hand cards
            p1._umax_bloodline_breeding = true
            p2._umax_bloodline_breeding = true

            local created_children = {}
            local prev_add = SMODS and SMODS.add_card
            if prev_add then
                SMODS.add_card = function(spec)
                    local created = prev_add(spec)
                    if created then created_children[#created_children + 1] = created end
                    return created
                end
            end
            local ok, err = pcall(orig_use, self, card, area, copier)
            if prev_add then SMODS.add_card = prev_add end
            if not ok then
                p1._umax_bloodline_breeding = nil
                p2._umax_bloodline_breeding = nil
                error(err)
            end

            local child = created_children[1]
            if child then
                child.ability = child.ability or {}
                child.ability.perma_bonus = (tonumber(child.ability.perma_bonus) or 0) + total_pb
                if child_seal and child_star then
                    UmaX.set_spark_seal(child, child_seal, child_star)
                end
            end
        end
    end

    -- Pedigree (1 -> 2): splits perma_bonus evenly (ceil) + primary keeps star S, secondary gets max(1, S-1)
    local ped = (UmaX.get_center and UmaX.get_center("c_uma_pedigree")) or (G and G.P_CENTERS and G.P_CENTERS.c_uma_pedigree)
    if ped and not ped._umax_v3_bloodline_wrapped then
        ped._umax_v3_bloodline_wrapped = true
        local orig_use = ped.use
        ped.use = function(self, card, area, copier)
            local parent = G and G.hand and G.hand.highlighted and G.hand.highlighted[1] or nil
            local p_seal = (parent and UmaX.is_spark_seal(parent.seal)) and parent.seal or nil
            local p_star = p_seal and UmaX.get_spark_star(parent) or 0

            if not UmaX.is_bloodline_deck() or not parent then
                if not p_seal or not orig_use then
                    return orig_use and orig_use(self, card, area, copier)
                end
                local prev_add = SMODS and SMODS.add_card
                if prev_add then
                    SMODS.add_card = function(spec)
                        local created = prev_add(spec)
                        if created and UmaX.is_spark_seal(created.seal)
                            and (not created.ability or created.ability.umax_spark_star == nil)
                        then
                            UmaX.set_spark_seal(created, created.seal, math.max(1, p_star))
                        end
                        return created
                    end
                end
                local ok, err = pcall(orig_use, self, card, area, copier)
                if prev_add then SMODS.add_card = prev_add end
                if not ok then error(err) end
                return
            end

            local parent_pb = (parent and parent.ability and tonumber(parent.ability.perma_bonus)) or 0
            local split_pb = math.ceil(parent_pb / 2)

            parent._umax_bloodline_breeding = true
            local created_children = {}
            local prev_add = SMODS and SMODS.add_card
            if prev_add then
                SMODS.add_card = function(spec)
                    local created = prev_add(spec)
                    if created then created_children[#created_children + 1] = created end
                    return created
                end
            end
            local ok, err = pcall(orig_use, self, card, area, copier)
            if prev_add then SMODS.add_card = prev_add end
            if not ok then
                parent._umax_bloodline_breeding = nil
                error(err)
            end

            local c1, c2 = created_children[1], created_children[2]
            if c1 then
                c1.ability = c1.ability or {}
                c1.ability.perma_bonus = (tonumber(c1.ability.perma_bonus) or 0) + split_pb
                if p_seal then UmaX.set_spark_seal(c1, p_seal, p_star) end
            end
            if c2 then
                c2.ability = c2.ability or {}
                c2.ability.perma_bonus = (tonumber(c2.ability.perma_bonus) or 0) + split_pb
                if p_seal then UmaX.set_spark_seal(c2, p_seal, math.max(1, p_star - 1)) end
            end
        end
    end
end
UmaX.wrap_family_tree_consumables = wrap_family_tree_consumables
wrap_family_tree_consumables()
if UmaX.register_post_inject then
    UmaX.register_post_inject("family_tree_bloodline", wrap_family_tree_consumables)
end

UmaX.register_global_calculator("v3_bloodline_engine", function(context)
    if not (context and UmaX.is_bloodline_deck()) then return nil end

    -- Bloodline Deck passive: every scoring Spark Seal card grants +10 Chips per star
    if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
        local c = context.other_card
        if c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) then
            local star = UmaX.get_spark_star and UmaX.get_spark_star(c) or 1
            return { chips = 1 * star, colour = G.C.UMAX.PINK }
        end
    end

    if not (context.remove_playing_cards and type(context.removed) == "table") then return nil end

    local exclude = {}
    for _, rc in ipairs(context.removed) do
        if rc then exclude[rc] = true end
    end

    for _, rc in ipairs(context.removed) do
        if rc and not rc._umax_bloodline_breeding and not bloodline_inherited_seen[rc] then
            bloodline_inherited_seen[rc] = true

            -- Ramonu protection redline: NEVER clone perma_bonus/seal to another card; only upgrade reborn card +1* in-place!
            if rc._umax_ramonu_protected or UmaX._ramonu_reentry then
                if UmaX.is_spark_seal(rc.seal) then
                    local next_s = math.min(3, UmaX.get_spark_star(rc) + 1)
                    rc.ability = rc.ability or {}
                    rc.ability.umax_spark_star = next_s
                end
            else
                local pb = (rc.ability and tonumber(rc.ability.perma_bonus)) or 0
                local src_seal = UmaX.is_spark_seal(rc.seal) and rc.seal or nil
                local src_star = src_seal and UmaX.get_spark_star(rc) or 0
                if pb > 0 or src_seal then
                    local heir = pick_bloodline_heir(exclude)
                    if heir then
                        if pb > 0 then
                            heir.ability = heir.ability or {}
                            heir.ability.perma_bonus = (tonumber(heir.ability.perma_bonus) or 0) + pb
                        end
                        if src_seal and (not heir.seal or heir.seal == src_seal) then
                            local target_star = math.min(3, src_star + 1)
                            UmaX.set_spark_seal(heir, src_seal, target_star)
                        end
                        if type(heir.juice_up) == "function" then pcall(heir.juice_up, heir, 0.3, 0.3) end
                    end
                end
            end
        end
    end
    return nil
end)

-- ============================================================================
-- 4. V3.1 Persistent Scaling Tactical Contracts & Running-Style Synergy Engine
--    (Deck 4: b_umax_four_styles) + Deck System Tokens (Trainee Draft & Weather Monitor)
-- ============================================================================
UmaX.TACTIC_STARTER_POOLS = {
    front = { "j_umax_suzuka", "j_uma_bakushin", "j_umax_ines", "j_uma_bourbon", "j_umax_flash" },
    pace  = { "j_umax_spe", "j_umax_mcqueen", "j_umax_staygold", "j_uma_oguri", "j_uma_teio" },
    late  = { "j_umax_grass", "j_umax_ticket", "j_uma_vodka", "j_umax_kinghalo", "j_umax_robroy" },
    ["end"] = { "j_umax_taishin", "j_umax_rice", "j_uma_tamamo", "j_uma_goldship", "j_umax_pocket" },
}

UmaX.TACTIC_SYNERGY_POOLS = {
    front = {
        j_umax_suzuka = true, j_uma_bakushin = true, j_umax_ines = true, j_uma_bourbon = true,
        j_umax_flash = true, j_umax_seiun = true, j_umax_katsuragi = true, j_umax_fuji = true,
        j_umax_palmer = true, j_umax_calstone = true,
    },
    pace = {
        j_umax_spe = true, j_umax_mcqueen = true, j_umax_staygold = true, j_uma_oguri = true,
        j_uma_teio = true, j_umax_ikuno = true, j_umax_ayabe = true, j_umax_verxina = true,
        j_umax_diamond = true, j_umax_biwa = true, j_umax_fine = true, j_umax_buena = true,
    },
    late = {
        j_umax_grass = true, j_umax_ticket = true, j_uma_vodka = true, j_umax_kinghalo = true,
        j_umax_robroy = true, j_umax_cafe = true, j_umax_ryan = true, j_umax_cheval = true,
        j_umax_acute = true, j_umax_kraft = true, j_umax_dantsu = true,
    },
    ["end"] = {
        j_umax_taishin = true, j_umax_rice = true, j_uma_tamamo = true, j_uma_goldship = true,
        j_umax_pocket = true, j_umax_cb = true, j_uma_haru = true, j_umax_brian = true,
        j_umax_ksmiracle = true, j_umax_messiah = true, j_umax_durandal = true,
    },
}

local TACTIC_TOKEN_SPECS = {
    { id = "front", key = "tactic_front", pos = { x = 0, y = 1 }, colour = G.C.UMAX.CRIMSON, normal_pay = 4, boss_pay = 6 },
    { id = "pace",  key = "tactic_pace",  pos = { x = 1, y = 1 }, colour = G.C.UMAX.PACE,    normal_pay = 3, boss_pay = 5 },
    { id = "late",  key = "tactic_late",  pos = { x = 2, y = 1 }, colour = G.C.UMAX.TEAL,    normal_pay = 3, boss_pay = 5 },
    { id = "end",   key = "tactic_end",   pos = { x = 3, y = 1 }, colour = G.C.UMAX.END,     normal_pay = 3, boss_pay = 5, clutch_pay = 4, clutch_boss = 6 },
}

function UmaX.get_tactic_scaling_stats(tactic_id, bounties)
    local b = math.max(0, math.floor(tonumber(bounties) or 0))
    if tactic_id == "front" then
        return {
            retrig_cards = (b >= 7) and 2 or 1,
            xmult = math.min(1.18, math.floor((1.02 + b * 0.018) * 100 + 0.5) / 100),
            bounties = b,
        }
    elseif tactic_id == "pace" then
        return {
            chips = 19 + math.min(15, b * 2),
            mult = 3 + math.min(4, math.floor(b / 3)),
            bounties = b,
        }
    elseif tactic_id == "late" then
        return {
            chips_per = 9 + math.min(6, math.floor(b / 2)),
            xmult_per = math.min(0.055, math.floor((0.02 + b * 0.004) * 1000 + 0.5) / 1000),
            bounties = b,
        }
    else
        return {
            penult_xmult = 1.15,
            final_xmult = math.min(1.92, math.floor((1.40 + b * 0.06) * 100 + 0.5) / 100),
            bounties = b,
        }
    end
end

local function remove_other_tactic_tokens(used_card)
    if not (G and G.consumeables and G.consumeables.cards) then return end
    local to_clear = {}
    for _, c in ipairs(G.consumeables.cards) do
        if c and c ~= used_card and UmaX.is_tactic_contract_card(c) then
            to_clear[#to_clear + 1] = c
        end
    end
    for _, c in ipairs(to_clear) do
        if type(c.remove_from_deck) == "function" then pcall(c.remove_from_deck, c) end
        if G.consumeables.remove_card then G.consumeables:remove_card(c) end
        if type(c.start_dissolve) == "function" then
            pcall(c.start_dissolve, c, nil, true)
        elseif type(c.remove) == "function" then
            pcall(c.remove, c)
        end
    end
end

function UmaX.grant_tactic_starter_uma(tactic_id)
    local st = UmaX.ensure_state()
    if not st or st.tactic_starter_granted then return nil end
    if not (G and G.jokers and SMODS and SMODS.add_card) then return nil end
    local pool = UmaX.TACTIC_STARTER_POOLS[tactic_id]
    if type(pool) ~= "table" or #pool == 0 then return nil end

    local owned = {}
    if G.jokers.cards then
        for _, j in ipairs(G.jokers.cards) do
            local jk = UmaX.get_card_key(j)
            if jk then owned[jk] = true end
        end
    end

    local avail = {}
    for _, k in ipairs(pool) do
        local center = (UmaX.get_center and UmaX.get_center(k)) or (G and G.P_CENTERS and G.P_CENTERS[k])
        if center and not owned[k] then
            avail[#avail + 1] = k
        end
    end
    if #avail == 0 then return nil end

    local idx = 1
    if #avail > 1 and type(pseudorandom) == "function" then
        idx = pseudorandom("umax_tactic_starter_" .. tostring(tactic_id), 1, #avail)
    end
    local chosen_key = avail[idx] or avail[1]
    local created = SMODS.add_card({
        set = "Joker",
        key = chosen_key,
        area = G.jokers,
        key_append = "umax_tactic_starter",
    })
    if created then
        st.tactic_starter_granted = true
    end
    return created
end

function UmaX.lock_tactic_contract(tactic_id, used_card)
    local st = UmaX.ensure_state()
    if not st or st.locked_tactic ~= nil then return false end
    st.locked_tactic = tactic_id
    remove_other_tactic_tokens(used_card)

    -- Matching-style Uma shop weight is boosted 2X automatically; no free Turn-1 Joker snowball!
    st.tactic_starter_granted = true

    local msg_key = "umax_tactic_locked_" .. tostring(tactic_id)
    local banners = {
        front = { "大逃战术令已锁定！", "Front Emblem Locked!" },
        pace  = { "稳态战术令已锁定！", "Pace Emblem Locked!" },
        late  = { "尾流战术令已锁定！", "Late Emblem Locked!" },
        ["end"] = { "绝杀战术令已锁定！", "End-Closer Emblem Locked!" },
    }
    local b = banners[tactic_id] or { "作战战术令已锁定！", "Tactic Emblem Locked!" }
    safe_notify_v3(UmaX.safe_localize(msg_key, b[1], b[2]), G.C.UMAX.GOLD_PEARL)
    return true
end

for _, spec in ipairs(TACTIC_TOKEN_SPECS) do
    SMODS.Consumable({
        key = spec.key,
        set = "umax_tactic",
        cost = 0,
        atlas = "umax_consumables",
        pos = spec.pos,
        _umax_tactic_token = true,
        config = { _umax_tactic_token = true, extra = { tactic_id = spec.id, normal_pay = spec.normal_pay, boss_pay = spec.boss_pay } },
        in_pool = function(self, args) return false end,
        keep_on_use = function(self, card) return true end,
        loc_vars = function(self, info_queue, card)
            local st = G and G.GAME and G.GAME.umax or nil
            local b = (st and tonumber(st.tactic_bounties_won)) or 0
            local s = UmaX.get_tactic_scaling_stats(spec.id, b)
            local ex = (card and card.ability and card.ability.extra) or self.config.extra
            local np = ex.normal_pay or spec.normal_pay
            local bp = ex.boss_pay or spec.boss_pay
            if spec.id == "front" then
                return { vars = { s.retrig_cards, string.format("%.2f", s.xmult), np, bp, b } }
            elseif spec.id == "pace" then
                return { vars = { s.chips, s.mult, np, bp, b } }
            elseif spec.id == "late" then
                return { vars = { s.chips_per, string.format("%.2f", s.xmult_per), np, bp, b } }
            else
                return { vars = { string.format("%.2f", s.penult_xmult), string.format("%.2f", s.final_xmult), np, bp, b } }
            end
        end,
        set_card_type_badge = function(self, card, badges)
            if type(badges) == "table" and create_badge then
                local st = G and G.GAME and G.GAME.umax or nil
                local locked_self = st and st.locked_tactic == spec.id
                local label = locked_self
                    and UmaX.safe_localize("umax_badge_tactic_active", "常驻战术", "Active")
                    or UmaX.safe_localize("umax_badge_tactic_contract", "作战契约", "Contract")
                badges[#badges + 1] = create_badge(label, spec.colour, G.C.UMAX.WHITE, 1.05)
            end
        end,
        can_use = function(self, card)
            local st = UmaX.ensure_state()
            return not (st and st.locked_tactic ~= nil)
        end,
        use = function(self, card, area, copier)
            UmaX.lock_tactic_contract(spec.id, card)
        end,
    })
end

-- V3.1 System Token 1: Tracen Starter Trainee Draft Order (c_umax_trainee_draft, Negative & Unsellable)
SMODS.Consumable({
    key = "trainee_draft",
    set = "umax_tactic",
    no_collection = true,
    cost = 0,
    atlas = "umax_consumables",
    pos = { x = 5, y = 1 },
    _umax_system_token = true,
    config = { _umax_system_token = true },
    in_pool = function(self, args) return false end,
    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    set_card_type_badge = function(self, card, badges)
        if type(badges) == "table" and create_badge then
            local label = UmaX.safe_localize("umax_badge_trainee_draft", "担当选拔", "Draft")
            badges[#badges + 1] = create_badge(label, G.C.UMAX.AWAKE, G.C.UMAX.WHITE, 1.05)
        end
    end,
    can_use = function(self, card)
        if G and G.jokers and G.jokers.cards and G.jokers.config and type(G.jokers.config.card_limit) == "number" then
            if #G.jokers.cards >= G.jokers.config.card_limit then
                return false
            end
        end
        if G and G.STATES and G.STATE then
            return G.STATE == G.STATES.BLIND_SELECT or G.STATE == G.STATES.SHOP
        end
        return true
    end,
    use = function(self, card, area, copier)
        if card and card._umax_draft_used then return end
        if card then card._umax_draft_used = true end
        if G and G.E_MANAGER and Event then
            local waited = 0
            G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.05,
                blocking = false,
                blockable = false,
                func = function()
                    local busy = (G.CONTROLLER and G.CONTROLLER.locks and G.CONTROLLER.locks.use)
                        or (G.STATES and G.STATE == G.STATES.PLAY_TAROT)
                        or (G.TAROT_INTERRUPT ~= nil)
                    if busy and waited < 240 then
                        waited = waited + 1
                        return false
                    end
                    if G.STATES and G.STATE and G.STATE ~= G.STATES.BLIND_SELECT and G.STATE ~= G.STATES.SHOP then
                        return true
                    end
                    if UmaX.open_trainee_draft_pack then UmaX.open_trainee_draft_pack() end
                    return true
                end,
            }))
        else
            if UmaX.open_trainee_draft_pack then UmaX.open_trainee_draft_pack() end
        end
    end,
})

-- V3.1 System Token 2: Dual Track Persistent Weather Monitor (c_umax_weather_monitor, Negative & Unsellable)
SMODS.Consumable({
    key = "weather_monitor",
    set = "umax_tactic",
    no_collection = true,
    cost = 0,
    atlas = "umax_consumables",
    pos = { x = 4, y = 0 },
    _umax_system_token = true,
    config = { _umax_system_token = true },
    in_pool = function(self, args) return false end,
    loc_vars = function(self, info_queue, card)
        local active = UmaX.get_active_weather and UmaX.get_active_weather() or nil
        local eff_sun, eff_rain = 0, 0
        if UmaX.get_effective_weather_stacks then
            eff_sun, eff_rain = UmaX.get_effective_weather_stacks()
        end
        local name = UmaX.get_weather_display_name and UmaX.get_weather_display_name(active) or "-"
        local eff = UmaX.get_weather_effect_summary and UmaX.get_weather_effect_summary(active) or "-"
        local scope = UmaX.get_weather_scope_label and UmaX.get_weather_scope_label() or "-"
        return { vars = { name, eff_sun, eff_rain, scope, eff } }
    end,
    set_card_type_badge = function(self, card, badges)
        if type(badges) == "table" and create_badge then
            local label = UmaX.safe_localize("umax_badge_weather_monitor", "气象仪", "Weather")
            badges[#badges + 1] = create_badge(label, G.C.UMAX.TRACK, G.C.UMAX.WHITE, 1.05)
        end
    end,
    can_use = function(self, card) return false end,
    use = function(self, card, area, copier) end,
})

function UmaX.spawn_trainee_draft_token()
    local st = UmaX.ensure_state()
    if not st or st.trainee_draft_spawned then return nil end
    if not (G and G.consumeables and SMODS and SMODS.add_card) then return nil end
    st.trainee_draft_spawned = true
    local tok = UmaX.spawn_consumable("umax_tactic", "c_umax_trainee_draft", "e_negative", "umax_draft_init")
    if tok then
        tok._umax_system_token = true
        tok.ability = tok.ability or {}
        tok.ability._umax_system_token = true
        tok.cost = 0
        tok.sell_cost = 0
    end
    return tok
end

function UmaX.spawn_weather_monitor_token()
    local st = UmaX.ensure_state()
    if not st or st.weather_monitor_spawned then return nil end
    if not (G and G.consumeables and SMODS and SMODS.add_card) then return nil end
    st.weather_monitor_spawned = true
    local tok = UmaX.spawn_consumable("umax_tactic", "c_umax_weather_monitor", "e_negative", "umax_wmon_init")
    if tok then
        tok._umax_system_token = true
        tok.ability = tok.ability or {}
        tok.ability._umax_system_token = true
        tok.cost = 0
        tok.sell_cost = 0
    end
    return tok
end

function UmaX.spawn_tactic_contract_tokens()
    local st = UmaX.ensure_state()
    if not st or st.tactic_tokens_spawned or st.locked_tactic ~= nil then return end
    if not (G and G.consumeables and SMODS and SMODS.add_card) then return end
    st.tactic_tokens_spawned = true
    for _, spec in ipairs(TACTIC_TOKEN_SPECS) do
        local full_key = "c_umax_" .. spec.key
        local tok = UmaX.spawn_consumable("umax_tactic", full_key, "e_negative", "umax_tactic_init")
        if tok then
            tok._umax_tactic_token = true
            tok.ability = tok.ability or {}
            tok.ability._umax_tactic_token = true
            tok.cost = 0
            tok.sell_cost = 0
        end
    end
end

local function clear_deck_tokens_by_key(predicate)
    if not (G and G.consumeables and G.consumeables.cards) then return end
    local to_clear = {}
    for _, c in ipairs(G.consumeables.cards) do
        if c and predicate(c) then to_clear[#to_clear + 1] = c end
    end
    for _, c in ipairs(to_clear) do
        if type(c.remove_from_deck) == "function" then pcall(c.remove_from_deck, c) end
        if G.consumeables.remove_card then G.consumeables:remove_card(c) end
        if type(c.remove) == "function" then pcall(c.remove, c) end
    end
end

UmaX.register_global_calculator("v3_tactic_bounty_engine", function(context)
    if not context then return nil end
    local st = UmaX.ensure_state()
    if not st then return nil end

    -- Clear deck-specific system tokens if switched away from their deck
    if not context.debuff_card then
        if not UmaX.is_tactic_deck() and (st.tactic_tokens_spawned or st.locked_tactic ~= nil) then
            clear_deck_tokens_by_key(function(c) return UmaX.is_tactic_contract_card(c) end)
            st.tactic_tokens_spawned = false
            st.locked_tactic = nil
        end
        if not (UmaX.is_tracen_deck and UmaX.is_tracen_deck()) and st.trainee_draft_spawned then
            clear_deck_tokens_by_key(function(c) return UmaX.get_card_key(c) == "c_umax_trainee_draft" end)
            st.trainee_draft_spawned = false
        end
        if not (UmaX.is_dual_track_deck and UmaX.is_dual_track_deck()) and st.weather_monitor_spawned then
            clear_deck_tokens_by_key(function(c) return UmaX.get_card_key(c) == "c_umax_weather_monitor" end)
            st.weather_monitor_spawned = false
        end
    end

    if not UmaX.is_tactic_deck() or not st.locked_tactic then return nil end
    local tactic = st.locked_tactic
    local b = tonumber(st.tactic_bounties_won) or 0
    local stats = UmaX.get_tactic_scaling_stats(tactic, b)

    -- Record pre-last-hand < 60% (and < 50% compat) blind condition BEFORE hand scores
    if context.before and not seen_tactic_before[context] then
        seen_tactic_before[context] = true
        if tactic == "end" and UmaX.is_last_hand() then
            st.round_pre_last_hand_under_50 = UmaX.is_under_blind_ratio(0.5)
            st.round_pre_last_hand_under_60 = UmaX.is_under_blind_ratio(0.6)
        end
    end

    -- Late Surger: track discards & accumulate scaling slipstream chips for next hand
    if tactic == "late" and context.discard and context.other_card then
        st.round_tactic_discards = (st.round_tactic_discards or 0) + 1
        st.round_tactic_late_chips = (st.round_tactic_late_chips or 0) + stats.chips_per
    end

    -- Front Runner: 1st hand with 0 discards -> retrigger first N (1..5) scoring cards 1 time
    if tactic == "front" and context.repetition and context.cardarea == G.play and context.other_card then
        if UmaX.is_first_hand() and not UmaX.has_discarded_this_round()
            and type(context.scoring_hand) == "table"
        then
            local limit = math.min(#context.scoring_hand, stats.retrig_cards)
            for idx = 1, limit do
                if context.other_card == context.scoring_hand[idx] then
                    return {
                        message = localize("k_again_ex"),
                        repetitions = 1,
                        colour = G.C.UMAX.CRIMSON,
                    }
                end
            end
        end
    end

    -- Pace Chaser: 1st hand gets steady warm-up bonus; subsequent hands get full scaling Chips & Mult
    if tactic == "pace" and context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
        if not UmaX.is_first_hand() then
            return {
                chips = stats.chips,
                mult = stats.mult,
                colour = G.C.UMAX.PACE,
            }
        else
            return {
                chips = math.max(8, math.floor(stats.chips * 0.65)),
                mult = 2,
                colour = G.C.UMAX.PACE,
            }
        end
    end

    -- Mod main_scoring effects across styles
    if UmaX.is_mod_main_scoring(context) then
        if tactic == "front" then
            if UmaX.is_first_hand() and not UmaX.has_discarded_this_round() then
                return {
                    xmult = stats.xmult,
                    colour = G.C.UMAX.CRIMSON,
                }
            else
                return {
                    chips = 6,
                    mult = 1,
                    colour = G.C.UMAX.CRIMSON,
                }
            end
        elseif tactic == "late" and (st.round_tactic_late_chips or 0) > 0 then
            local disc_n = math.min(4, math.max(1, math.floor((st.round_tactic_late_chips or 0) / math.max(1, stats.chips_per))))
            local capped_chips = disc_n * stats.chips_per
            local xm = math.floor((1 + disc_n * stats.xmult_per) * 100 + 0.5) / 100
            return {
                chips = capped_chips,
                xmult = (xm > 1) and xm or nil,
                colour = G.C.UMAX.TEAL,
            }
        elseif tactic == "end" then
            if UmaX.is_last_hand() then
                return {
                    xmult = stats.final_xmult,
                    colour = G.C.UMAX.END,
                }
            else
                local hl = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.hands_left)) or 0
                if hl == 1 then
                    return {
                        xmult = stats.penult_xmult,
                        colour = G.C.UMAX.END,
                    }
                end
            end
        end
    end

    -- Post-hand hooks: Late Surger clears consumed slipstream; End Closer charges leftmost held card +15 Chips on failed hand
    if context.after and not seen_tactic_after[context] then
        seen_tactic_after[context] = true
        if tactic == "late" then
            st.round_tactic_late_chips = 0
        elseif tactic == "end" and not UmaX.did_hand_beat_blind(context) then
            if G and G.hand and G.hand.cards and G.hand.cards[1] then
                local hc = G.hand.cards[1]
                hc.ability = hc.ability or {}
                hc.ability.perma_bonus = (tonumber(hc.ability.perma_bonus) or 0) + 20
                if type(hc.juice_up) == "function" then pcall(hc.juice_up, hc, 0.3, 0.3) end
            end
        end
    end

    -- End-of-Round Bounty Settlement (once per round)
    if UmaX.is_end_of_round_main(context) and not st.round_tactic_bounty_paid then
        st.round_tactic_bounty_paid = true
        local is_boss = (G and G.GAME and G.GAME.blind and G.GAME.blind.boss) and true or false
        local blind_chips = (G and G.GAME and G.GAME.blind and G.GAME.blind.chips) or st.round_initial_blind_chips or 0
        local final_chips = math.max((G and G.GAME and G.GAME.chips) or 0, st.round_expected_chips or 0)
        local hands_used = UmaX.get_round_hands_used()
        local achieved = false
        local payout = 0

        if tactic == "front" then
            achieved = (hands_used == 1) or (not UmaX.has_discarded_this_round())
            payout = is_boss and 6 or 4
        elseif tactic == "pace" then
            local inc_ok = (type(st.round_hand_scores) == "table" and #st.round_hand_scores >= 2 and UmaX.is_strictly_increasing_scores(st.round_hand_scores))
            local exact_ok = (blind_chips > 0 and final_chips >= blind_chips and final_chips <= blind_chips * 1.50 + 1e-6)
            achieved = inc_ok or exact_ok
            payout = is_boss and 5 or 3
        elseif tactic == "late" then
            achieved = ((st.round_tactic_discards or 0) >= 4)
            payout = is_boss and 5 or 3
        elseif tactic == "end" then
            if UmaX.is_last_hand() then
                achieved = true
                if st.round_pre_last_hand_under_60 or st.round_pre_last_hand_under_50 then
                    payout = is_boss and 6 or 4
                else
                    payout = is_boss and 5 or 3
                end
            end
        end

        if achieved and payout > 0 then
            st.tactic_bounties_won = (tonumber(st.tactic_bounties_won) or 0) + 1
            UmaX.give_dollars(payout)
            -- Pace bonus: every 4th bounty upgrades primary/last hand +1 level
            if tactic == "pace" and (st.tactic_bounties_won % 4 == 0) then
                local hname = (G and G.GAME and G.GAME.last_hand_played) or (UmaX.get_primary_poker_hand and UmaX.get_primary_poker_hand()) or nil
                if hname and level_up_hand then
                    pcall(level_up_hand, nil, hname, true, 1)
                elseif hname and G and G.GAME and G.GAME.hands and G.GAME.hands[hname] then
                    G.GAME.hands[hname].level = (tonumber(G.GAME.hands[hname].level) or 1) + 1
                end
            end
            -- Cross-system synergy: every 2nd bounty advances leftmost unawakened Uma +1!
            if (st.tactic_bounties_won % 2 == 0) and UmaX.find_leftmost_unawakened_uma and UmaX.advance_awakening then
                local target_uma = UmaX.find_leftmost_unawakened_uma()
                if target_uma then
                    UmaX.advance_awakening(target_uma, 1)
                end
            end
            local banner = UmaX.loc_text(
                "作战赏金达成！+$" .. tostring(payout) .. " (Lv." .. tostring(st.tactic_bounties_won) .. ")",
                "Tactic Bounty! +$" .. tostring(payout) .. " (Lv." .. tostring(st.tactic_bounties_won) .. ")"
            )
            safe_notify_v3(banner, G.C.MONEY)
        end
    end

    return nil
end)

-- ============================================================================
-- 5. 4 Reworked Decks (SMODS.Back, umax_backs 4x1)
-- ============================================================================

-- Deck 2 (pos 0,0): Tracen Academy Raising Deck (b_umax_tracen_season)
-- Starts with -1 Joker slot (reclaimed at 2 Awakenings!), 3-pick-1 Draft + Speed Training.
SMODS.Back({
    key = "tracen_season",
    atlas = "umax_backs",
    pos = { x = 0, y = 0 },
    config = { joker_slot = -1 },
    loc_vars = function(self, info_queue, back)
        return { vars = {} }
    end,
    apply = function(self, back)
        schedule_run_start(function()
            local st = UmaX.ensure_state()
            if st then
                st.stamina_state = "fresh"
                st.next_train_guaranteed_rainbow = false
            end
            UmaX.spawn_trainee_draft_token()
            spawn_starter_consumable("umax_training", "c_umax_train_speed", true)
            UmaX.refresh_v3_shop_rates()
        end)
    end,
})

-- Deck 1 (pos 1,0): Dual Track Weather Deck (b_umax_dual_track)
SMODS.Back({
    key = "dual_track",
    atlas = "umax_backs",
    pos = { x = 1, y = 0 },
    config = {},
    loc_vars = function(self, info_queue, back)
        return { vars = {} }
    end,
    apply = function(self, back)
        schedule_run_start(function()
            UmaX.ensure_state()
            local picks = pick_distinct_plain_cards(4, "umax_dual_seed", false)
            if picks[1] then set_enh_safe_v3(picks[1], "m_uma_turf") end
            if picks[2] then set_enh_safe_v3(picks[2], "m_uma_turf") end
            if picks[3] then set_enh_safe_v3(picks[3], "m_uma_dirt") end
            if picks[4] then set_enh_safe_v3(picks[4], "m_uma_dirt") end

            UmaX.spawn_weather_monitor_token()
            local w_pick = (type(pseudorandom) == "function" and pseudorandom("umax_dual_w0", 1, 2) == 2)
                and "c_umax_weather_rain" or "c_umax_weather_sunny"
            spawn_starter_consumable("umax_track", w_pick, true)

            if UmaX.roll_natural_weather then
                UmaX.roll_natural_weather("umax_nat_ante_1")
            end
            UmaX.refresh_v3_shop_rates()
        end)
    end,
})

-- Deck 4 (pos 2,0): Tactical Bounty Deck (b_umax_four_styles)
SMODS.Back({
    key = "four_styles",
    atlas = "umax_backs",
    pos = { x = 2, y = 0 },
    config = {},
    loc_vars = function(self, info_queue, back)
        return { vars = {} }
    end,
    apply = function(self, back)
        schedule_run_start(function()
            UmaX.ensure_state()
            if G and G.GAME then
                G.GAME.interest_cap = 0
            end
            UmaX.spawn_tactic_contract_tokens()
            UmaX.refresh_v3_shop_rates()
        end)
    end,
})

-- Deck 3 (pos 3,0): Bloodline Spark Deck (b_umax_spark_bloodline)
-- Standard 8 hand size, +$3, 4 distinct 1* Spark cards (+35 Chips) + Posterity + Pedigree + Spark scoring bonus!
SMODS.Back({
    key = "spark_bloodline",
    atlas = "umax_backs",
    pos = { x = 3, y = 0 },
    config = {},
    loc_vars = function(self, info_queue, back)
        return { vars = {} }
    end,
    apply = function(self, back)
        schedule_run_start(function()
            UmaX.ensure_state()
            if G and G.GAME then
                G.GAME.family_tree_subset = true
            end
            local picks = pick_distinct_plain_cards(4, "umax_bloodline_seed", true)
            local ordered_seals = { "umax_blue_spark", "umax_red_spark", "umax_green_spark", "umax_white_spark" }
            for i, c in ipairs(picks) do
                local sk = ordered_seals[i] or UmaX.random_spark_seal("umax_bl_seal_" .. tostring(i))
                UmaX.set_spark_seal(c, sk, 1)
                c.ability = c.ability or {}
                c.ability.perma_bonus = (tonumber(c.ability.perma_bonus) or 0) + 4
            end
            spawn_starter_consumable("uma_ccs", "c_uma_posterity", true)
            spawn_starter_consumable("uma_ccs", "c_uma_pedigree", true)
            UmaX.refresh_v3_shop_rates()
        end)
    end,
})

-- ============================================================================
-- 6. 6 Reworked Vouchers (3 Chains, umax_vouchers 3x2, Zero Idle Systems)
-- ============================================================================
function UmaX.is_triple_hall_eligible(card)
    if not card or card.debuff then return false end
    if not UmaX.is_uma_joker(card) then return false end
    if UmaX.is_awakened and UmaX.is_awakened(card) then return true end
    local ratio = UmaX.get_effective_top3_ratio and UmaX.get_effective_top3_ratio(card) or nil
    if ratio and ratio >= (0.75 - 1e-9) then return true end
    return false
end

-- Chain 1: Training Pass -> G1 License
SMODS.Voucher({
    key = "training_pass",
    atlas = "umax_vouchers",
    pos = { x = 0, y = 0 },
    cost = 10,
    config = { extra = { extra_choose = 1 } },
    loc_vars = function(self, info_queue, card)
        local ex = (card and card.ability and card.ability.extra) or self.config.extra
        return { vars = { ex.extra_choose or 1 } }
    end,
    redeem = function(self, card)
        if G and G.GAME then
            G.GAME.used_vouchers = G.GAME.used_vouchers or {}
            G.GAME.used_vouchers.v_umax_training_pass = true
        end
        if UmaX.sync_training_pack_choose and G and G.shop_booster and G.shop_booster.cards then
            for _, pack in ipairs(G.shop_booster.cards) do
                UmaX.sync_training_pack_choose(pack)
            end
        end
        UmaX.refresh_v3_shop_rates()
    end,
})

SMODS.Voucher({
    key = "g1_license",
    atlas = "umax_vouchers",
    pos = { x = 0, y = 1 },
    cost = 10,
    requires = { "v_umax_training_pass" },
    config = { extra = { req_reduce = 1, eor_dollars = 2 } },
    loc_vars = function(self, info_queue, card)
        local ex = (card and card.ability and card.ability.extra) or self.config.extra
        return { vars = { ex.req_reduce or 1, ex.eor_dollars or 2 } }
    end,
    redeem = function(self, card)
        if G and G.GAME then
            G.GAME.used_vouchers = G.GAME.used_vouchers or {}
            G.GAME.used_vouchers.v_umax_g1_license = true
        end
        -- Immediately awaken any owned Uma that now meets the reduced requirement
        if G and G.jokers and G.jokers.cards and UmaX.get_awakening_progress and UmaX.trigger_awakening then
            for _, j in ipairs(G.jokers.cards) do
                if j and not UmaX.is_awakened(j) and UmaX.get_awakening_def(j) then
                    local prog, req = UmaX.get_awakening_progress(j)
                    if req > 0 and prog >= req then
                        UmaX.trigger_awakening(j)
                    end
                end
            end
        end
    end,
})

-- Chain 2: Groundskeeper -> All-Weather Turf
SMODS.Voucher({
    key = "groundskeeper",
    atlas = "umax_vouchers",
    pos = { x = 1, y = 0 },
    cost = 10,
    config = { extra = { extra_convert = 1 } },
    loc_vars = function(self, info_queue, card)
        local ex = (card and card.ability and card.ability.extra) or self.config.extra
        return { vars = { ex.extra_convert or 1 } }
    end,
    redeem = function(self, card)
        if G and G.GAME then
            G.GAME.used_vouchers = G.GAME.used_vouchers or {}
            G.GAME.used_vouchers.v_umax_groundskeeper = true
        end
        UmaX.wrap_base_turf_pack_weights()
        UmaX.refresh_v3_shop_rates()
    end,
})

SMODS.Voucher({
    key = "all_weather",
    atlas = "umax_vouchers",
    pos = { x = 1, y = 1 },
    cost = 10,
    requires = { "v_umax_groundskeeper" },
    config = {},
    loc_vars = function(self, info_queue, card)
        return { vars = {} }
    end,
    redeem = function(self, card)
        if G and G.GAME then
            G.GAME.used_vouchers = G.GAME.used_vouchers or {}
            G.GAME.used_vouchers.v_umax_all_weather = true
        end
        local st = UmaX.ensure_state()
        if st then
            st.weather_scope = "ante"
        end
        if UmaX.restore_heatwave_hand_penalty then
            UmaX.restore_heatwave_hand_penalty()
        end
    end,
})

-- Chain 3: Bloodline Book -> Triple Crown Hall
SMODS.Voucher({
    key = "bloodline_book",
    atlas = "umax_vouchers",
    pos = { x = 2, y = 0 },
    cost = 10,
    config = { extra = { per_destroy = 1, round_cap = 5 } },
    loc_vars = function(self, info_queue, card)
        local ex = (card and card.ability and card.ability.extra) or self.config.extra
        return { vars = { ex.per_destroy or 1, ex.round_cap or 5 } }
    end,
    redeem = function(self, card)
        if G and G.GAME then
            G.GAME.used_vouchers = G.GAME.used_vouchers or {}
            G.GAME.used_vouchers.v_umax_bloodline_book = true
            G.GAME.family_tree_subset = true
        end
        UmaX.refresh_v3_shop_rates()
    end,
})

SMODS.Voucher({
    key = "triple_hall",
    atlas = "umax_vouchers",
    pos = { x = 2, y = 1 },
    cost = 10,
    requires = { "v_umax_bloodline_book" },
    config = { extra = { ratio_pct = 75, xmult = 1.2 } },
    loc_vars = function(self, info_queue, card)
        local ex = (card and card.ability and card.ability.extra) or self.config.extra
        local cnt = 0
        if G and G.jokers and G.jokers.cards then
            for _, j in ipairs(G.jokers.cards) do
                if UmaX.is_triple_hall_eligible(j) then cnt = cnt + 1 end
            end
        end
        if UmaX.append_top3_roster_tooltip then
            UmaX.append_top3_roster_tooltip(info_queue, card, "v_umax_triple_hall")
        end
        return { vars = { ex.ratio_pct or 75, ex.xmult or 1.2, cnt } }
    end,
    redeem = function(self, card)
        if G and G.GAME then
            G.GAME.used_vouchers = G.GAME.used_vouchers or {}
            G.GAME.used_vouchers.v_umax_triple_hall = true
            G.GAME.uma_placing_req = (G.GAME.uma_placing_req or 0) + 1
            G.GAME.show_placings = true
        end
    end,
})

-- Global Calculator for V3 Vouchers
UmaX.register_global_calculator("v3_vouchers_engine", function(context)
    if not context then return nil end
    local st = UmaX.ensure_state()

    -- v_umax_groundskeeper: first Turf/Dirt hand each round converts 1 unenhanced scoring card
    if context.after and not seen_groundskeeper_after[context] and st and not st.round_groundskeeper_used
        and UmaX.has_voucher("v_umax_groundskeeper") and type(context.scoring_hand) == "table"
    then
        seen_groundskeeper_after[context] = true
        local has_turf, has_dirt = false, false
        for _, c in ipairs(context.scoring_hand) do
            if c and not c.debuff then
                if UmaX.is_turf_or_blossom(c) then has_turf = true end
                if UmaX.has_enhancement(c, "m_uma_dirt") then has_dirt = true end
            end
        end
        if has_turf then
            if UmaX.spread_one_in_hand(context.scoring_hand, "umax_groundskeeper_spread") then
                st.round_groundskeeper_used = true
            end
        elseif has_dirt then
            local plain = {}
            for _, c in ipairs(context.scoring_hand) do
                if c and UmaX.is_unenhanced(c) then plain[#plain + 1] = c end
            end
            if #plain > 0 then
                local idx = 1
                if #plain > 1 and type(pseudorandom) == "function" then
                    idx = pseudorandom("umax_groundskeeper_dirt", 1, #plain)
                end
                local t = plain[idx] or plain[1]
                if t and set_enh_safe_v3(t, "m_uma_dirt") then
                    st.round_groundskeeper_used = true
                end
            end
        end
    end

    -- v_umax_bloodline_book: +$1 per playing card destroyed (max $5/round)
    if context.remove_playing_cards and type(context.removed) == "table" and st
        and UmaX.has_voucher("v_umax_bloodline_book")
    then
        local cap = 5
        local used = tonumber(st.round_bloodline_destroy_dollars) or 0
        if used < cap then
            local room = cap - used
            local gain = math.min(room, #context.removed)
            if gain > 0 then
                st.round_bloodline_destroy_dollars = used + gain
                UmaX.give_dollars(gain)
            end
        end
    end

    -- v_umax_triple_hall: each awakened or >=75% top-3 Uma grants X1.2 Mult
    if context.other_joker and UmaX.has_voucher("v_umax_triple_hall") then
        if UmaX.is_triple_hall_eligible(context.other_joker) then
            return {
                xmult = 1.2,
                message_card = context.other_joker,
                colour = G.C.UMAX.GOLD_PEARL,
            }
        end
    end

    -- v_umax_g1_license: EOR +$2 per awakened Uma on board
    if UmaX.is_end_of_round_main(context) and not seen_voucher_eor[context] then
        seen_voucher_eor[context] = true
        if UmaX.has_voucher("v_umax_g1_license") and G and G.jokers and G.jokers.cards then
            local awake_cnt = 0
            for _, j in ipairs(G.jokers.cards) do
                if j and not j.debuff and UmaX.is_uma_joker(j) and UmaX.is_awakened(j) then
                    awake_cnt = awake_cnt + 1
                end
            end
            if awake_cnt > 0 then
                UmaX.give_dollars(awake_cnt * 2)
            end
        end
    end

    return nil
end)

-- ============================================================================
-- 7. 4 Reworked Skip Tags (SMODS.Tag, umax_tags 4x1, Zero Idle Systems)
-- ============================================================================
local function run_tag_yep(tag, msg, colour, fn)
    if tag and type(tag.yep) == "function" then
        tag:yep(msg, colour, function()
            fn()
            return true
        end)
        tag.triggered = true
    else
        fn()
        if tag then tag.triggered = true end
    end
end

local function open_free_booster_from_tag(tag, pack_key, extra_fn)
    local lock = (tag and tag.ID) or "umax_tag_lock"
    if G and G.CONTROLLER and G.CONTROLLER.locks then
        G.CONTROLLER.locks[lock] = true
    end
    run_tag_yep(tag, "+", G.C.UMAX.PINK, function()
        pcall(function()
            if type(extra_fn) == "function" then extra_fn() end
            local center = G and G.P_CENTERS and G.P_CENTERS[pack_key] or nil
            if center and Card and G and G.play and G.play.T and G.FUNCS and G.FUNCS.use_card then
                local card = Card(
                    G.play.T.x + G.play.T.w / 2 - (G.CARD_W or 1) * 1.27 / 2,
                    G.play.T.y + G.play.T.h / 2 - (G.CARD_H or 1) * 1.27 / 2,
                    (G.CARD_W or 1) * 1.27,
                    (G.CARD_H or 1) * 1.27,
                    G.P_CARDS.empty,
                    center,
                    { bypass_discovery_center = true, bypass_discovery_ui = true }
                )
                card.cost = 0
                card.from_tag = true
                if UmaX.sync_training_pack_choose then
                    UmaX.sync_training_pack_choose(card)
                end
                G.FUNCS.use_card({ config = { ref_table = card } })
                if type(card.start_materialize) == "function" then
                    pcall(card.start_materialize, card)
                end
            end
        end)
        if G and G.CONTROLLER and G.CONTROLLER.locks then
            G.CONTROLLER.locks[lock] = nil
        end
    end)
end

-- 1. Onsen Trip Tag (tag_umax_onsen): Tracen restores stamina & heals injury; all decks +$8 & +1 awakening prog
SMODS.Tag({
    key = "onsen",
    atlas = "umax_tags",
    pos = { x = 0, y = 0 },
    config = { type = "immediate", extra = { dollars = 8, prog = 1 } },
    loc_vars = function(self, info_queue, tag)
        local ex = (tag and tag.config and tag.config.extra) or self.config.extra
        return { vars = { ex.dollars or 8, ex.prog or 1 } }
    end,
    apply = function(self, tag, context)
        if context and context.type == "immediate" and not (tag and tag.triggered) then
            run_tag_yep(tag, "+$8", G.C.UMAX.GOLD_PEARL, function()
                if UmaX.is_tracen_deck and UmaX.is_tracen_deck() then
                    UmaX.recover_stamina("tag_onsen")
                end
                UmaX.give_dollars(8)
                local target_uma = UmaX.find_leftmost_unawakened_uma and UmaX.find_leftmost_unawakened_uma()
                if target_uma then
                    UmaX.advance_awakening(target_uma, 1)
                end
            end)
            return true
        end
    end,
})

-- 2. Summer Camp Tag (tag_umax_summer_camp): free Mega Training Pack at next shop
SMODS.Tag({
    key = "summer_camp",
    atlas = "umax_tags",
    pos = { x = 1, y = 0 },
    config = { type = "new_blind_choice" },
    loc_vars = function(self, info_queue, tag)
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.p_umax_training_mega then
            info_queue[#info_queue + 1] = G.P_CENTERS.p_umax_training_mega
        end
        return { vars = {} }
    end,
    apply = function(self, tag, context)
        if context and (context.type == "new_blind_choice" or context.type == "shop_start") and not (tag and tag.triggered) then
            open_free_booster_from_tag(tag, "p_umax_training_mega")
            return true
        end
    end,
})

-- 3. Reseed Track Tag (tag_umax_reseed_track): free Mega Turf Pack + 1 random weather card if room
SMODS.Tag({
    key = "reseed_track",
    atlas = "umax_tags",
    pos = { x = 2, y = 0 },
    config = { type = "new_blind_choice" },
    loc_vars = function(self, info_queue, tag)
        if info_queue and G and G.P_CENTERS and G.P_CENTERS.p_uma_turf_mega then
            info_queue[#info_queue + 1] = G.P_CENTERS.p_uma_turf_mega
        end
        return { vars = {} }
    end,
    apply = function(self, tag, context)
        if context and (context.type == "new_blind_choice" or context.type == "shop_start") and not (tag and tag.triggered) then
            open_free_booster_from_tag(tag, "p_uma_turf_mega", function()
                if UmaX.can_spawn_consumable() then
                    local wkey = "c_umax_weather_sunny"
                    if type(pseudorandom) == "function" and pseudorandom("umax_reseed_w", 1, 2) == 2 then
                        wkey = "c_umax_weather_rain"
                    end
                    UmaX.spawn_consumable("umax_track", wkey, nil, "umax_tag_reseed")
                end
            end)
            return true
        end
    end,
})

-- 4. Bloodline Gift Tag (tag_umax_bloodline_gift): 1 Posterity/Pedigree (or $8 if full) + 2 random 1* spark seals in deck
SMODS.Tag({
    key = "bloodline_gift",
    atlas = "umax_tags",
    pos = { x = 3, y = 0 },
    config = { type = "immediate", extra = { seals = 2, fallback_dollars = 8 } },
    loc_vars = function(self, info_queue, tag)
        local ex = (tag and tag.config and tag.config.extra) or self.config.extra
        return { vars = { ex.seals or 2, ex.fallback_dollars or 8 } }
    end,
    apply = function(self, tag, context)
        if context and context.type == "immediate" and not (tag and tag.triggered) then
            run_tag_yep(tag, "+", G.C.UMAX.PINK, function()
                if UmaX.can_spawn_consumable() then
                    local key = "c_uma_posterity"
                    if type(pseudorandom) == "function" and pseudorandom("umax_bl_gift_card", 1, 2) == 2 then
                        key = "c_uma_pedigree"
                    end
                    local spawned = UmaX.spawn_consumable("uma_ccs", key, nil, "umax_tag_bl_gift")
                    if not spawned then
                        UmaX.give_dollars(8)
                    end
                else
                    UmaX.give_dollars(8)
                end

                -- Stamp 2 seal-less cards in deck with random 1* spark seals
                if G and G.playing_cards then
                    local no_seal = {}
                    for _, pc in ipairs(G.playing_cards) do
                        if pc and not pc.seal then no_seal[#no_seal + 1] = pc end
                    end
                    local count = math.min(2, #no_seal)
                    for i = 1, count do
                        local idx = 1
                        if #no_seal > 1 and type(pseudorandom) == "function" then
                            idx = pseudorandom("umax_bl_gift_seal_" .. tostring(i), 1, #no_seal)
                        end
                        local target = table.remove(no_seal, idx)
                        if target then
                            UmaX.set_spark_seal(target, UmaX.random_spark_seal("umax_bl_gift_type_" .. tostring(i)), 1)
                        end
                    end
                end
            end)
            return true
        end
    end,
})

-- Ensure V3 shop rates & non-destructive wrappers refresh at run start
if Game and Game.start_run and not UmaX._v3_start_run_hooked then
    UmaX._v3_start_run_hooked = true
    local prev_start_run = Game.start_run
    function Game:start_run(args)
        local ret = prev_start_run(self, args)
        wrap_family_tree_consumables()
        UmaX.wrap_base_turf_pack_weights()
        if UmaX.hook_training_pack_open then UmaX.hook_training_pack_open() end
        UmaX.refresh_v3_shop_rates()
        return ret
    end
end
