-- UmaSeasonExpanded V5 (v5.0.0)
-- Pure 165-Uma Joker Ecosystem + 165/165 Full-Roster Tactical Awakenings (HD SSR + 16-Frame Anim + Official CV)
-- + 4 Reworked V3 Decks (Dual Track Weather, Tracen Raising, Bloodline Spark, Tactical Bounty)
-- + 5-Weather Stacking Engine, Star-Scaling Spark Seals, Training Packs, 6 Vouchers & 4 Skip Tags
-- Companion expansion for CallMeJoel-UmaJokers (read-only base mod)

SMODS.current_mod.optional_features = function()
    return {
        retrigger_joker = true,
    }
end

local module_files = {
    "src/core.lua",
    "src/base_reworks.lua",
    "src/jokers_legacy_13.lua",
    "src/jokers_p1_p4.lua",
    "src/jokers_p5_p8.lua",
    "src/jokers_v4_37.lua",
    "src/awakening_engine.lua",
    "src/awakening_v5_125.lua",
    "src/awakening_media.lua",
    "src/v3_weather_track.lua",
    "src/v3_training_seals.lua",
    "src/v3_decks_peripherals.lua",
}

for _, path in ipairs(module_files) do
    local chunk, err = SMODS.load_file(path)
    assert(chunk, "[UmaSeasonExpanded] Failed to load " .. path .. ": " .. tostring(err))
    chunk()
end
