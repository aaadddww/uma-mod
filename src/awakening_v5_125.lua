-- UmaSeasonExpanded V5.1: 125 Handcrafted Bespoke Awakenings (Slots 40..164 -> 165/165 Total)
-- Every single Uma has a true mechanic-linked condition & mechanic-evolving awakened effect.
-- Strictly primitive persistence, Blueprint/Retrigger safe, two-phase post-inject safe.

UmaX = UmaX or {}
UmaX.AWAKENING_DEFS = UmaX.AWAKENING_DEFS or {}

local V5_DEFS = {
    j_uma_helios = { id = "helios", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 4 } },
    j_uma_daiwa = { id = "daiwa", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 4 } },
    j_uma_agnes = { id = "agnes", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 4 } },
    j_uma_turbo = { id = "turbo", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 4 } },
    j_uma_mambo = { id = "mambo", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 4 } },
    j_uma_norn = { id = "norn", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 4 } },
    j_uma_obey = { id = "obey", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 4 } },
    j_uma_fuku = { id = "fuku", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 4 } },
    j_uma_love = { id = "love", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 4 } },
    j_uma_lilac = { id = "lilac", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 4 } },
    j_uma_neo = { id = "neo", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 5 } },
    j_uma_mini = { id = "mini", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 5 } },
    j_uma_maruzensky = { id = "maruzensky", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 5 } },
    j_uma_ebeyan = { id = "ebeyan", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 5 } },
    j_uma_vivlos = { id = "vivlos", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 5 } },
    j_uma_tact = { id = "tact", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 5 } },
    j_uma_opera = { id = "opera", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 5 } },
    j_uma_aruvu = { id = "aruvu", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 5 } },
    j_uma_belno = { id = "belno", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 5 } },
    j_uma_tachyon = { id = "tachyon", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 5 } },
    j_uma_mayano = { id = "mayano", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 6 } },
    j_uma_festa = { id = "festa", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 6 } },
    j_uma_dober = { id = "dober", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 6 } },
    j_uma_orfevre = { id = "orfevre", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 6 } },
    j_uma_rudolf = { id = "rudolf", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 6 } },
    j_uma_g_city = { id = "g_city", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 6 } },
    j_uma_nature = { id = "nature", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 6 } },
    j_uma_air = { id = "air", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 6 } },
    j_uma_feno = { id = "feno", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 6 } },
    j_uma_almond = { id = "almond", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 6 } },
    j_uma_donna = { id = "donna", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 7 } },
    j_uma_casino = { id = "casino", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 7 } },
    j_uma_rickey = { id = "rickey", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 7 } },
    j_uma_desire = { id = "desire", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 7 } },
    j_uma_creek = { id = "creek", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 7 } },
    j_uma_bouquetd = { id = "bouquetd", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 7 } },
    j_uma_transcend = { id = "transcend", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 7 } },
    j_uma_curren = { id = "curren", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 7 } },
    j_umax_nishino = { id = "nishino", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 7 } },
    j_umax_laurel = { id = "laurel", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 7 } },
    j_umax_inari = { id = "inari", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 8 } },
    j_umax_seiun = { id = "seiun", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 8 } },
    j_umax_cafe = { id = "cafe", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 8 } },
    j_umax_cb = { id = "cb", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 8 } },
    j_umax_fuji = { id = "fuji", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 8 } },
    j_umax_bamboo = { id = "bamboo", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 8 } },
    j_umax_akebono = { id = "akebono", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 8 } },
    j_umax_tarumae = { id = "tarumae", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 8 } },
    j_umax_taiki = { id = "taiki", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 8 } },
    j_umax_biko = { id = "biko", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 8 } },
    j_umax_biwa = { id = "biwa", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 9 } },
    j_umax_sweep = { id = "sweep", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 9 } },
    j_umax_fine = { id = "fine", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 9 } },
    j_umax_sirius = { id = "sirius", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 9 } },
    j_umax_ramonu = { id = "ramonu", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 9 } },
    j_umax_katsuragi = { id = "katsuragi", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 9 } },
    j_umax_ikuno = { id = "ikuno", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 9 } },
    j_umax_ryan = { id = "ryan", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 9 } },
    j_umax_ayabe = { id = "ayabe", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 9 } },
    j_umax_kitasan = { id = "kitasan", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 9 } },
    j_umax_shakur = { id = "shakur", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 10 } },
    j_umax_palmer = { id = "palmer", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 10 } },
    j_umax_cheval = { id = "cheval", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 10 } },
    j_umax_bright = { id = "bright", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 10 } },
    j_umax_ardan = { id = "ardan", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 10 } },
    j_umax_dream = { id = "dream", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 10 } },
    j_umax_jordan = { id = "jordan", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 10 } },
    j_umax_yukino = { id = "yukino", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 10 } },
    j_umax_yaeno = { id = "yaeno", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 10 } },
    j_umax_crown = { id = "crown", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 10 } },
    j_umax_kriss = { id = "kriss", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 11 } },
    j_umax_duramente = { id = "duramente", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 11 } },
    j_umax_marvelous = { id = "marvelous", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 11 } },
    j_umax_messiah = { id = "messiah", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 11 } },
    j_umax_ksmiracle = { id = "ksmiracle", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 11 } },
    j_umax_chrono = { id = "chrono", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 11 } },
    j_umax_brian = { id = "brian", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 11 } },
    j_umax_calstone = { id = "calstone", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 11 } },
    j_umax_durandal = { id = "durandal", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 11 } },
    j_umax_gimlet = { id = "gimlet", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 11 } },
    j_umax_tapdance = { id = "tapdance", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 12 } },
    j_umax_noreason = { id = "noreason", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 12 } },
    j_umax_lovesonly = { id = "lovesonly", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 12 } },
    j_umax_cesario = { id = "cesario", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 12 } },
    j_umax_pandora = { id = "pandora", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 12 } },
    j_umax_espoir = { id = "espoir", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 12 } },
    j_umax_furioso = { id = "furioso", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 12 } },
    j_umax_winvar = { id = "winvar", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 12 } },
    j_umax_zephyr = { id = "zephyr", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 12 } },
    j_umax_chitose = { id = "chitose", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 12 } },
    j_umax_blast = { id = "blast", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 13 } },
    j_umax_believe = { id = "believe", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 13 } },
    j_umax_genuine = { id = "genuine", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 13 } },
    j_umax_daringheart = { id = "daringheart", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 13 } },
    j_umax_meek = { id = "meek", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 13 } },
    j_umax_glasse = { id = "glasse", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 13 } },
    j_umax_cocon = { id = "cocon", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 13 } },
    j_umax_rigantona = { id = "rigantona", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 13 } },
    j_umax_sonon = { id = "sonon", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 13 } },
    j_umax_sugarlights = { id = "sugarlights", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 13 } },
    j_umax_saintlite = { id = "saintlite", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 14 } },
    j_umax_speedsymboli = { id = "speedsymboli", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 14 } },
    j_umax_northflight = { id = "northflight", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 14 } },
    j_umax_ruby = { id = "ruby", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 14 } },
    j_umax_royce = { id = "royce", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 14 } },
    j_umax_bubblegum = { id = "bubblegum", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 14 } },
    j_umax_kiseki = { id = "kiseki", base_req = 5, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 14 } },
    j_umax_marche = { id = "marche", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 14 } },
    j_umax_logotype = { id = "logotype", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 14 } },
    j_umax_rosekingdom = { id = "rosekingdom", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 14 } },
    j_umax_rulership = { id = "rulership", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 15 } },
    j_umax_phala = { id = "phala", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 15 } },
    j_umax_marilyn = { id = "marilyn", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 15 } },
    j_umax_venus = { id = "venus", base_req = 3, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 15 } },
    j_umax_godolphin = { id = "godolphin", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 15 } },
    j_umax_byerley = { id = "byerley", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 15 } },
    j_umax_samson = { id = "samson", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 15 } },
    j_umax_gran = { id = "gran", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 15 } },
    j_umax_epiphaneia = { id = "epiphaneia", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 15 } },
    j_umax_victoire = { id = "victoire", base_req = 7, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 15 } },
    j_umax_efforia = { id = "efforia", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 16 } },
    j_umax_titleholder = { id = "titleholder", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 16 } },
    j_umax_haiseiko = { id = "haiseiko", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 16 } },
    j_umax_maurice = { id = "maurice", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 16 } },
    j_umax_darley = { id = "darley", base_req = 9, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 16 } },
}

for k, def in pairs(V5_DEFS) do
    UmaX.AWAKENING_DEFS[k] = def
end

local V5_SPECS = {
    j_uma_helios = { ctype = "suit_combo", carg = "Clubs,Diamonds", etype = "retrig_suit_and_chips", earg = "Clubs,Diamonds,12,1.10" },
    j_uma_daiwa = { ctype = "rank_cnt", carg = "12,1,2", etype = "daiwa_q_empire", earg = "12,3" },
    j_uma_agnes = { ctype = "face_cnt", carg = "2", etype = "agnes_q_bless", earg = "2" },
    j_uma_turbo = { ctype = "first_hand_win", carg = "4", etype = "turbo_overdrive", earg = "1.30,4" },
    j_uma_mambo = { ctype = "cons_mech", carg = "1", etype = "mambo_lost_found", earg = "8,2,0.06" },
    j_uma_norn = { ctype = "uma_squad", carg = "3,0", etype = "norn_squad_fund", earg = "1,0.06,1.36" },
    j_uma_obey = { ctype = "unique_ranks", carg = "4", etype = "obey_double_brand", earg = "1,10" },
    j_uma_fuku = { ctype = "cons_mech", carg = "1", etype = "fuku_great_fortune", earg = "0.10,1.40" },
    j_uma_love = { ctype = "suit_cnt", carg = "Hearts,3,5", etype = "retrig_suit_and_chips", earg = "Hearts,12,1.08" },
    j_uma_lilac = { ctype = "prob_mech", carg = "m_lucky", etype = "lilac_lucky_bloom", earg = "15,12" },
    j_uma_neo = { ctype = "cons_mech", carg = "1", etype = "neo_cosmic_orbit", earg = "0.05,1.50" },
    j_uma_mini = { ctype = "clutch_hand", carg = "1", etype = "mini_giant_slayer", earg = "1.18,1.45" },
    j_uma_maruzensky = { ctype = "first_hand_win", carg = "5", etype = "maruzensky_redline", earg = "1,5" },
    j_uma_ebeyan = { ctype = "rank_or_enh", carg = "14,m_uma_dirt", etype = "ebeyan_world_dirt", earg = "20" },
    j_uma_vivlos = { ctype = "econ_milestone", carg = "15", etype = "vivlos_wealth_mint", earg = "15,1" },
    j_uma_tact = { ctype = "terrain_or_theme", carg = "m_uma_turf,m_uma_blossom|Flush,Straight", etype = "tact_triple_tiara", earg = "0.02,1.50" },
    j_uma_opera = { ctype = "boss_trial", carg = "1", etype = "opera_centurial_king", earg = "3,0.10,1.60" },
    j_uma_aruvu = { ctype = "suit_cnt", carg = "Clubs,3,5", etype = "aruvu_pure_clubs", earg = "15,1.08" },
    j_uma_belno = { ctype = "uma_squad", carg = "3,0", etype = "belno_fast_relay", earg = "2,1.25" },
    j_uma_tachyon = { ctype = "prob_mech", carg = "any", etype = "tachyon_hyper_lab", earg = "3,10,2" },
    j_uma_mayano = { ctype = "discard_mech", carg = "any", etype = "mayano_top_gun", earg = "15,3,1.22" },
    j_uma_festa = { ctype = "boss_trial", carg = "1", etype = "festa_high_roller", earg = "4,0.12,1.60" },
    j_uma_dober = { ctype = "uma_squad", carg = "3,0", etype = "dober_all_uma_pride", earg = "0.08,1.40" },
    j_uma_orfevre = { ctype = "boss_trial", carg = "1", etype = "orfevre_tyrant_crown", earg = "0.10,1.40" },
    j_uma_rudolf = { ctype = "boss_trial", carg = "1", etype = "rudolf_emperor_decree", earg = "650,1.28" },
    j_uma_g_city = { ctype = "econ_milestone", carg = "15", etype = "g_city_runway", earg = "12,2" },
    j_uma_nature = { ctype = "hand_kind", carg = "Two Pair,Three of a Kind,Pair", etype = "nature_bronze_grit", earg = "4,2" },
    j_uma_air = { ctype = "enh_any_or_theme", carg = "1", etype = "air_empress_polish", earg = "12,1.06" },
    j_uma_feno = { ctype = "uma_squad", carg = "3,0", etype = "feno_iron_discipline", earg = "12,0.06,1.36" },
    j_uma_almond = { ctype = "hand_kind", carg = "Flush,Full House,Four of a Kind,Straight Flush", etype = "almond_nine_crowns", earg = "0.18" },
    j_uma_donna = { ctype = "boss_trial", carg = "1", etype = "donna_iron_queen", earg = "2,0.08,1.50" },
    j_uma_casino = { ctype = "unique_ranks", carg = "4", etype = "casino_jackpot", earg = "25,1.25" },
    j_uma_rickey = { ctype = "prob_mech", carg = "m_lucky,m_gold", etype = "rickey_fengshui_all", earg = "2" },
    j_uma_desire = { ctype = "hand_kind", carg = "Flush,Full House,Straight,Three of a Kind", etype = "desire_scarlet_clone", earg = "25,1.22" },
    j_uma_creek = { ctype = "uma_squad", carg = "2,1", etype = "creek_motherly_aura", earg = "20,4" },
    j_uma_bouquetd = { ctype = "face_cnt", carg = "3", etype = "bouquetd_royal_retrig", earg = "15" },
    j_uma_transcend = { ctype = "face_cnt", carg = "2", etype = "transcend_glass_forge", earg = "20,1.12" },
    j_uma_curren = { ctype = "face_cnt", carg = "2", etype = "curren_cute_eternal", earg = "10,1.10" },
    j_umax_nishino = { ctype = "terrain_or_theme", carg = "m_uma_turf,m_uma_blossom|Flush", etype = "nishino_meadow_bloom", earg = "15,1.08" },
    j_umax_laurel = { ctype = "terrain_or_theme", carg = "m_uma_blossom,m_uma_turf|Hearts", etype = "laurel_full_bloom", earg = "1.14" },
    j_umax_inari = { ctype = "terrain_or_theme", carg = "m_uma_dirt,m_uma_mossy|Full House,Three of a Kind", etype = "inari_mud_tide", earg = "15,1.08" },
    j_umax_seiun = { ctype = "first_hand_win", carg = "4", etype = "seiun_sky_escape", earg = "0.10,1.40" },
    j_umax_cafe = { ctype = "discard_mech", carg = "black", etype = "cafe_midnight_brew", earg = "6,1.15" },
    j_umax_cb = { ctype = "clutch_hand", carg = "1", etype = "cb_phantom_sprint", earg = "1.35" },
    j_umax_fuji = { ctype = "terrain_or_theme", carg = "m_uma_turf,m_uma_blossom|first_hand", etype = "fuji_turf_leader", earg = "1.15" },
    j_umax_bamboo = { ctype = "terrain_or_theme", carg = "m_uma_dirt,m_stone|Two Pair,Full House,Three of a Kind", etype = "bamboo_stone_oath", earg = "15" },
    j_umax_akebono = { ctype = "unique_ranks", carg = "5", etype = "akebono_grand_sumo", earg = "15" },
    j_umax_tarumae = { ctype = "terrain_or_theme", carg = "m_uma_dirt|Flush,Straight", etype = "tarumae_tomakomai", earg = "2,1.10" },
    j_umax_taiki = { ctype = "enh_any_or_theme", carg = "1", etype = "taiki_mile_king", earg = "1.15" },
    j_umax_biko = { ctype = "hand_kind", carg = "Straight,Flush", etype = "biko_carrot_ranger", earg = "8" },
    j_umax_biwa = { ctype = "face_num_mix", carg = "1", etype = "biwa_perfect_ratio", earg = "1.30" },
    j_umax_sweep = { ctype = "cons_mech", carg = "1", etype = "sweep_witch_brew", earg = "3,1.22" },
    j_umax_fine = { ctype = "rank_cnt", carg = "12,13,1", etype = "fine_royal_ramen", earg = "1.10,1" },
    j_umax_sirius = { ctype = "exact_3_cards", carg = "3", etype = "sirius_star_devour", earg = "1.28" },
    j_umax_ramonu = { ctype = "rank_cnt", carg = "12,1,2", etype = "ramonu_queen_elegance", earg = "20" },
    j_umax_katsuragi = { ctype = "first_hand_win", carg = "4", etype = "katsuragi_ace_sprint", earg = "1.25" },
    j_umax_ikuno = { ctype = "mid_hand_win", carg = "1", etype = "ikuno_iron_schedule", earg = "20,2" },
    j_umax_ryan = { ctype = "hand_size_n", carg = "4", etype = "ryan_iron_pumping", earg = "2,1.20" },
    j_umax_ayabe = { ctype = "same_len_hands", carg = "1", etype = "ayabe_twin_stars", earg = "1.20,1.42" },
    j_umax_kitasan = { ctype = "beat3_mech", carg = "1", etype = "kitasan_grand_matsuri", earg = "3,15,1.28" },
    j_umax_shakur = { ctype = "alt_suits", carg = "3", etype = "shakur_logic_weave", earg = "15,1.35" },
    j_umax_palmer = { ctype = "suit_cnt", carg = "Hearts,Diamonds,4", etype = "palmer_crimson_run", earg = "1.18" },
    j_umax_cheval = { ctype = "discard_mech", carg = "red_then_spade", etype = "cheval_grand_blue", earg = "8,1.08" },
    j_umax_bright = { ctype = "held_check", carg = "2,4", etype = "bright_slow_glow", earg = "12,1.25" },
    j_umax_ardan = { ctype = "suit_cnt", carg = "Hearts,3,5", etype = "ardan_crystal_heart", earg = "2,1.08" },
    j_umax_dream = { ctype = "hand_kind", carg = "Flush,Straight,Two Pair,Full House", etype = "dream_voyage", earg = "1.22" },
    j_umax_jordan = { ctype = "econ_milestone", carg = "reroll_or_15", etype = "jordan_shop_sprint", earg = "0.06,1.36" },
    j_umax_yukino = { ctype = "uma_squad", carg = "2,1", etype = "yukino_snow_flower", earg = "0.08,1.40,2" },
    j_umax_yaeno = { ctype = "hand_size_n", carg = "4", etype = "yaeno_triple_stance", earg = "40,8,1.18" },
    j_umax_crown = { ctype = "econ_milestone", carg = "sell_or_18", etype = "crown_royal_vault", earg = "2,1.22" },
    j_umax_kriss = { ctype = "uma_squad", carg = "2,75", etype = "kriss_jet_black", earg = "1.12" },
    j_umax_duramente = { ctype = "boss_trial", carg = "1", etype = "duramente_twin_wings", earg = "1.28" },
    j_umax_marvelous = { ctype = "prob_mech", carg = "any", etype = "marvelous_sunday_world", earg = "5,1,1.15" },
    j_umax_messiah = { ctype = "boss_trial", carg = "1", etype = "messiah_boss_savior", earg = "1.30,2" },
    j_umax_ksmiracle = { ctype = "clutch_hand", carg = "1", etype = "ksmiracle_last_hope", earg = "1.20,1.40" },
    j_umax_chrono = { ctype = "prob_mech", carg = "any", etype = "chrono_genesis_loop", earg = "12,1.18" },
    j_umax_brian = { ctype = "boss_trial", carg = "1", etype = "brian_shadow_crown", earg = "1.22" },
    j_umax_calstone = { ctype = "consec_ranks", carg = "3", etype = "calstone_light_streak", earg = "12,1.32" },
    j_umax_durandal = { ctype = "rank_cnt", carg = "2,3,4,5,6,2", etype = "durandal_holy_blade", earg = "8,1.08" },
    j_umax_gimlet = { ctype = "hand_kind", carg = "Straight,Full House,Two Pair,Three of a Kind", etype = "gimlet_smash_fence", earg = "2,1.22" },
    j_umax_tapdance = { ctype = "consec_ranks", carg = "3", etype = "tapdance_jazz_step", earg = "20" },
    j_umax_noreason = { ctype = "rank_spread", carg = "8", etype = "noreason_extremes", earg = "0.30,8" },
    j_umax_lovesonly = { ctype = "hand_kind", carg = "Straight,Full House,Flush,Four of a Kind", etype = "lovesonly_world_love", earg = "6,1.25" },
    j_umax_cesario = { ctype = "cons_mech", carg = "1", etype = "cesario_oaks_study", earg = "2,2" },
    j_umax_pandora = { ctype = "cons_mech", carg = "1", etype = "pandora_gift_box", earg = "10" },
    j_umax_espoir = { ctype = "cons_mech", carg = "1", etype = "espoir_city_flame", earg = "1.18" },
    j_umax_furioso = { ctype = "held_check", carg = "3,5", etype = "furioso_iron_hold", earg = "8,1.18" },
    j_umax_winvar = { ctype = "cons_mech", carg = "1", etype = "winvar_silver_crest", earg = "0.08,1.32" },
    j_umax_zephyr = { ctype = "weather_or_theme", carg = "1", etype = "zephyr_gale_wing", earg = "1.25" },
    j_umax_chitose = { ctype = "terrain_or_theme", carg = "m_uma_blossom,m_uma_turf|Hearts,Diamonds", etype = "chitose_petal_carpet", earg = "4,1.10" },
    j_umax_blast = { ctype = "terrain_or_theme", carg = "m_uma_dirt,m_uma_mossy|Spades,Clubs", etype = "blast_heavy_turf", earg = "12,1.10" },
    j_umax_believe = { ctype = "consec_ranks", carg = "3", etype = "believe_sprint_faith", earg = "3,1.08" },
    j_umax_genuine = { ctype = "suit_cnt", carg = "Hearts,3,5", etype = "genuine_unbroken", earg = "2,1.08" },
    j_umax_daringheart = { ctype = "red_black_eq", carg = "1", etype = "daringheart_harmony", earg = "10,1.32" },
    j_umax_meek = { ctype = "seal_or_theme", carg = "1", etype = "meek_happy_seal", earg = "10,1.10" },
    j_umax_glasse = { ctype = "hand_kind", carg = "Pair,Two Pair,Three of a Kind,Full House", etype = "glasse_bitter_edge", earg = "0.05,1.40" },
    j_umax_cocon = { ctype = "seal_or_theme", carg = "1", etype = "cocon_star_resonance", earg = "1.06,1.18" },
    j_umax_rigantona = { ctype = "held_check", carg = "2,4", etype = "rigantona_composed", earg = "10,1.25" },
    j_umax_sonon = { ctype = "discard_mech", carg = "any", etype = "sonon_elastic_charge", earg = "1.24" },
    j_umax_sugarlights = { ctype = "cons_mech", carg = "1", etype = "sugarlights_ai_boost", earg = "2,1.22" },
    j_umax_saintlite = { ctype = "cons_mech", carg = "1", etype = "saintlite_founder_torch", earg = "2,1.18" },
    j_umax_speedsymboli = { ctype = "first_hand_win", carg = "4", etype = "speedsymboli_pioneer", earg = "2,1.25" },
    j_umax_northflight = { ctype = "weather_or_theme", carg = "1", etype = "northflight_sun_queen", earg = "1.10" },
    j_umax_ruby = { ctype = "suit_cnt", carg = "Hearts,Diamonds,3", etype = "ruby_jewel_sprint", earg = "2,1.10" },
    j_umax_royce = { ctype = "edge_match", carg = "1", etype = "royce_bookend_duo", earg = "12" },
    j_umax_bubblegum = { ctype = "seal_or_theme", carg = "1", etype = "bubblegum_spark_pop", earg = "15,1.10" },
    j_umax_kiseki = { ctype = "weather_or_theme", carg = "1", etype = "kiseki_miracle_rain", earg = "15,1.18" },
    j_umax_marche = { ctype = "terrain_or_theme", carg = "m_uma_dirt|clutch", etype = "marche_bc_distaff", earg = "1,1.12" },
    j_umax_logotype = { ctype = "consec_ranks", carg = "4", etype = "logotype_asahi_record", earg = "1.25" },
    j_umax_rosekingdom = { ctype = "suit_cnt", carg = "Hearts,3,5", etype = "rosekingdom_glass_rose", earg = "4,1.10" },
    j_umax_rulership = { ctype = "seal_or_theme", carg = "1", etype = "rulership_sovereign", earg = "1.12" },
    j_umax_phala = { ctype = "terrain_or_theme", carg = "m_uma_blossom,m_uma_turf|held_4", etype = "phala_orchid_garden", earg = "15,1.18" },
    j_umax_marilyn = { ctype = "face_cnt", carg = "2", etype = "marilyn_velvet_stage", earg = "1.10" },
    j_umax_venus = { ctype = "boss_trial", carg = "1", etype = "venus_arc_de_triomphe", earg = "1.30,3" },
    j_umax_godolphin = { ctype = "held_check", carg = "3,5", etype = "godolphin_progenitor", earg = "10,1.12" },
    j_umax_byerley = { ctype = "uma_squad", carg = "3,0", etype = "byerley_progenitor", earg = "0.10,1.50" },
    j_umax_samson = { ctype = "terrain_or_theme", carg = "m_uma_mossy,m_stone|Full House,Four of a Kind", etype = "samson_monolith", earg = "15,1.12" },
    j_umax_gran = { ctype = "weather_or_theme", carg = "1", etype = "gran_thunder_mile", earg = "1.18" },
    j_umax_epiphaneia = { ctype = "seal_or_theme", carg = "1", etype = "epiphaneia_star_echo", earg = "1.12" },
    j_umax_victoire = { ctype = "multi_suits", carg = "3", etype = "victoire_dubai_gold", earg = "10" },
    j_umax_efforia = { ctype = "hand_variety", carg = "2", etype = "efforia_triple_form", earg = "15,4,1.22" },
    j_umax_titleholder = { ctype = "first_hand_win", carg = "5", etype = "titleholder_front_king", earg = "0.08,1.22" },
    j_umax_haiseiko = { ctype = "cons_mech", carg = "1", etype = "haiseiko_people_idol", earg = "3,1.24" },
    j_umax_maurice = { ctype = "unique_ranks", carg = "5", etype = "maurice_asian_beast", earg = "10" },
    j_umax_darley = { ctype = "seal_or_theme", carg = "1", etype = "darley_progenitor", earg = "1.08" },
}
local split_cache = {}
local function split_csv(s)
    if split_cache[s] then return split_cache[s] end
    local out = {}
    for part in string.gmatch(tostring(s or ""), "[^,]+") do
        out[#out + 1] = part
    end
    split_cache[s] = out
    return out
end

local function card_matches_any_suit(card, suits)
    if not card then return false end
    for _, st in ipairs(suits) do
        if UmaX.card_matches_suit and UmaX.card_matches_suit(card, st) then
            return true
        end
    end
    return false
end

local function card_matches_any_enh(card, enhs)
    if not card then return false end
    for _, en in ipairs(enhs) do
        if UmaX.has_enhancement and UmaX.has_enhancement(card, en) then
            return true
        end
    end
    return false
end

local function card_matches_any_rank(card, ranks)
    if not card then return false end
    local id = UmaX.get_card_rank_id and UmaX.get_card_rank_id(card) or nil
    if not id then return false end
    for _, rs in ipairs(ranks) do
        if tonumber(rs) == id then return true end
    end
    return false
end

local function count_consec_chain(scoring_hand)
    if type(scoring_hand) ~= "table" or #scoring_hand == 0 then return 0 end
    local seen, arr = {}, {}
    for _, c in ipairs(scoring_hand) do
        local id = c and not c.debuff and UmaX.get_card_rank_id and UmaX.get_card_rank_id(c) or nil
        if id and not seen[id] then
            seen[id] = true
            arr[#arr + 1] = id
            if id == 14 and not seen[1] then seen[1] = true; arr[#arr + 1] = 1 end
        end
    end
    table.sort(arr)
    local best, cur = 1, 1
    for i = 2, #arr do
        if arr[i] == arr[i - 1] + 1 then
            cur = cur + 1
            if cur > best then best = cur end
        else
            cur = 1
        end
    end
    return #arr == 0 and 0 or best
end

local function is_pure_hand_name(context, names_csv)
    if not context then return false end
    local sn = context.scoring_name or ""
    for _, nm in ipairs(split_csv(names_csv)) do
        if sn == nm then return true end
        if context.poker_hands and type(context.poker_hands[nm]) == "table" and next(context.poker_hands[nm]) ~= nil then
            return true
        end
    end
    return false
end

local function is_hidden_hand(context)
    local sn = context and context.scoring_name or ""
    return sn == "Five of a Kind" or sn == "Flush House" or sn == "Flush Five"
        or sn == "uma_perfect_pair" or sn == "Flush Two Pair"
end

local function count_deck_spark_colors()
    local cols = {}
    if G and G.playing_cards then
        for _, c in ipairs(G.playing_cards) do
            if c and c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) then
                cols[c.seal] = true
            end
        end
    end
    local n = 0
    for _ in pairs(cols) do n = n + 1 end
    return n
end

local function add_perma_chips_safe(c, amt)
    if not c or (amt or 0) <= 0 then return end
    c.ability = c.ability or {}
    c.ability.perma_bonus = (tonumber(c.ability.perma_bonus) or 0) + amt
end

local function add_perma_mult_safe(c, amt)
    if not c or (amt or 0) <= 0 then return end
    c.ability = c.ability or {}
    c.ability.perma_mult = (tonumber(c.ability.perma_mult) or 0) + amt
end

local function convert_plain_hand_card(enh_key, prefer_rank_id)
    if not (G and G.hand and G.hand.cards) then return false end
    local target = nil
    if prefer_rank_id then
        for _, hc in ipairs(G.hand.cards) do
            if hc and UmaX.is_unenhanced(hc) and UmaX.get_card_rank_id and UmaX.get_card_rank_id(hc) == prefer_rank_id then
                target = hc
                break
            end
        end
    end
    if not target then
        for _, hc in ipairs(G.hand.cards) do
            if hc and UmaX.is_unenhanced(hc) then target = hc; break end
        end
    end
    if target and target.set_ability then
        pcall(target.set_ability, target, enh_key, nil, true)
        if type(target.juice_up) == "function" then pcall(target.juice_up, target, 0.3, 0.3) end
        return true
    end
    return false
end

-- ============================================================================
-- One-Time On-Awaken Rule Upgrades (Idempotent, Primitive State Only)
-- ============================================================================
local V5_ON_AWAKEN = {
    j_uma_aruvu = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.subtractmult = 0
        end
    end,
    j_uma_belno = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.round_reset = 2
            if (tonumber(card.ability.extra.rounds) or 4) > 2 then
                card.ability.extra.rounds = 2
            end
        end
    end,
    j_uma_feno = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.odds = 12
        end
    end,
    j_uma_g_city = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.cost = math.max(1, math.floor((tonumber(card.ability.extra.cost) or 10) / 2))
        end
    end,
    j_uma_donna = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.odds = 2
        end
    end,
    j_umax_laurel = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.odds = 1
        end
    end,
    j_umax_espoir = function(card)
        if G and G.consumeables and G.consumeables.config and not card.ability.extra._aw_slot_given then
            card.ability.extra._aw_slot_given = true
            G.consumeables.config.card_limit = (G.consumeables.config.card_limit or 2) + 1
        end
    end,
    j_umax_samson = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.copy_pct = 50
            card.ability.extra.copy_cap = 80
        end
    end,
    j_umax_dream = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.max_deck = 48
        end
    end,
    j_umax_rosekingdom = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.save_odds = 1.5
        end
    end,
    j_umax_haiseiko = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.step_req = 2
        end
    end,
    j_umax_bubblegum = function(card)
        if card and card.ability and type(card.ability.extra) == "table" then
            card.ability.extra.white_mult_pct = 100
        end
    end,
}

-- ============================================================================
-- Bespoke Mechanic-Linked Awakening Condition Engine (Zero Fake win_blind!)
-- ============================================================================
local function check_v5_progress(card, context, spec)
    if not (card and context and spec) then return end
    if context.blueprint or context.retrigger_joker then return end
    if type(card.ability) ~= "table" then return end
    if type(card.ability.extra) ~= "table" then card.ability.extra = {} end
    local extra = card.ability.extra
    local cur_round = (G and G.GAME and tonumber(G.GAME.round)) or 0

    local function adv(amt)
        if cur_round > 0 and extra._v5_prog_round == cur_round then return end
        extra._v5_prog_round = cur_round
        UmaX.advance_awakening(card, amt or 1)
    end

    local ctype = spec.ctype
    local carg = spec.carg or ""

    if ctype == "suit_combo" then
        if context.after and type(context.scoring_hand) == "table" then
            local ss = split_csv(carg)
            local h1, h2, tot = false, false, 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    local m1 = UmaX.card_matches_suit(c, ss[1])
                    local m2 = UmaX.card_matches_suit(c, ss[2])
                    if m1 then h1 = true end
                    if m2 then h2 = true end
                    if m1 or m2 then tot = tot + 1 end
                end
            end
            if h1 and h2 then adv(2)
            elseif tot >= 2 then adv(1) end
        end

    elseif ctype == "suit_cnt" then
        if context.after and type(context.scoring_hand) == "table" then
            local parts = split_csv(carg)
            local last_n = tonumber(parts[#parts])
            local prev_n = tonumber(parts[#parts - 1])
            local suits, req1, req2 = {}, 3, 5
            if prev_n then
                req1, req2 = prev_n, last_n
                for i = 1, #parts - 2 do suits[#suits + 1] = parts[i] end
            else
                req1, req2 = last_n or 3, 5
                for i = 1, #parts - 1 do suits[#suits + 1] = parts[i] end
            end
            local cnt, all_match, has_spec = 0, (#context.scoring_hand >= 3), false
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if card_matches_any_suit(c, suits) then
                        cnt = cnt + 1
                        if (c.is_face and c:is_face()) or c.seal or UmaX.has_enhancement(c, "m_glass") then
                            has_spec = true
                        end
                    else
                        all_match = false
                    end
                end
            end
            local jk = UmaX.get_card_key(card)
            if (jk == "j_umax_palmer" or jk == "j_umax_ruby") and all_match and cnt >= 3 then
                adv(2)
            elseif (jk == "j_umax_ardan" or jk == "j_umax_rosekingdom" or jk == "j_umax_genuine") and has_spec and cnt >= 1 and (UmaX.has_enhancement and (function() for _, c in ipairs(context.scoring_hand) do if c and (UmaX.has_enhancement(c, "m_glass") or c.seal) then return true end end return false end)()) then
                adv(2)
            elseif cnt >= req2 then
                adv(2)
            elseif cnt >= req1 then
                adv(1)
            end
        end

    elseif ctype == "rank_cnt" then
        if context.after and type(context.scoring_hand) == "table" then
            local parts = split_csv(carg)
            local ranks = {}
            local r1, r2 = 1, 2
            -- Format: rank1,[rank2,...],need1,need2 OR rank1,rank2,need1
            if #parts >= 3 then
                -- last is bonus threshold if ==2 and second-last is 1, else treat trailing small ints carefully
                local jk = UmaX.get_card_key(card)
                if jk == "j_uma_daiwa" or jk == "j_umax_ramonu" then
                    ranks = { 12 }; r1 = 1; r2 = 2
                elseif jk == "j_umax_fine" then
                    ranks = { 12, 13 }; r1 = 1; r2 = 2
                elseif jk == "j_umax_durandal" then
                    ranks = { 2, 3, 4, 5, 6 }; r1 = 2; r2 = 99
                end
            end
            local cnt, has_a2, has_q, has_k = 0, false, false, false
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    local id = UmaX.get_card_rank_id(c)
                    if id == 14 or id == 2 then has_a2 = true end
                    if id == 12 then has_q = true end
                    if id == 13 then has_k = true end
                    for _, rr in ipairs(ranks) do
                        if id == rr then cnt = cnt + 1; break end
                    end
                end
            end
            local jk = UmaX.get_card_key(card)
            if jk == "j_umax_durandal" then
                if cnt >= 1 and has_a2 then adv(2)
                elseif cnt >= 2 then adv(1) end
            elseif jk == "j_umax_fine" then
                if has_q and has_k then adv(2)
                elseif cnt >= 1 then adv(1) end
            else
                if cnt >= r2 then adv(2)
                elseif cnt >= r1 then adv(1) end
            end
        elseif UmaX.is_end_of_round_main(context) and UmaX.get_card_key(card) == "j_umax_fine" then
            if G and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    local id = hc and not hc.debuff and UmaX.get_card_rank_id(hc)
                    if id == 12 or id == 13 then adv(1); return end
                end
            end
        elseif context.remove_playing_cards and context.removed and UmaX.get_card_key(card) == "j_umax_ramonu" then
            for _, rc in ipairs(context.removed) do
                if rc and (rc.glass_trigger or rc.shattered) then adv(1); return end
            end
        end

    elseif ctype == "rank_or_enh" then
        if context.after and type(context.scoring_hand) == "table" then
            local parts = split_csv(carg)
            local rid = tonumber(parts[1]) or 14
            local enh = parts[2] or "m_uma_dirt"
            local has_r, has_e = false, false
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if UmaX.get_card_rank_id(c) == rid then has_r = true end
                    if UmaX.has_enhancement(c, enh) then has_e = true end
                end
            end
            if has_r and has_e then adv(2)
            elseif has_r or has_e then adv(1) end
        end

    elseif ctype == "face_cnt" then
        if context.remove_playing_cards and context.removed and UmaX.get_card_key(card) == "j_uma_curren" then
            for _, rc in ipairs(context.removed) do
                if rc and (rc.glass_trigger or rc.shattered) then adv(2); return end
            end
        elseif context.after and type(context.scoring_hand) == "table" then
            local need = tonumber(carg) or 2
            local cnt, glass_f = 0, 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and c.is_face and c:is_face() then
                    cnt = cnt + 1
                    if UmaX.has_enhancement(c, "m_glass") then glass_f = glass_f + 1 end
                end
            end
            local jk = UmaX.get_card_key(card)
            if jk == "j_umax_marilyn" then
                local st = UmaX.ensure_state()
                local held_f = false
                if G and G.hand and G.hand.cards then
                    for _, hc in ipairs(G.hand.cards) do
                        if hc and not hc.debuff and hc.is_face and hc:is_face() then held_f = true; break end
                    end
                end
                if st and (st.round_consumables_used or 0) > 0 and held_f then adv(2); return end
            end
            if glass_f >= 1 and (jk == "j_uma_transcend" or jk == "j_uma_curren") then
                adv(2)
            elseif cnt >= need then
                adv(1)
            end
        end

    elseif ctype == "face_num_mix" then
        if context.after and type(context.scoring_hand) == "table" then
            local hf, hn = 0, 0
            if G and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    if hc and not hc.debuff then
                        if hc.is_face and hc:is_face() then hf = hf + 1
                        elseif UmaX.is_number_card(hc) then hn = hn + 1 end
                    end
                end
            end
            if hf > 0 and hf == hn then
                adv(2)
                return
            end
            local sf, sn = false, false
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if c.is_face and c:is_face() then sf = true
                    elseif UmaX.is_number_card(c) then sn = true end
                end
            end
            if sf and sn then adv(1) end
        end

    elseif ctype == "unique_ranks" then
        if context.after and type(context.scoring_hand) == "table" then
            local need = tonumber(carg) or 4
            local seen, uniq = {}, 0
            local has_terr = false
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    local id = UmaX.get_card_rank_id(c)
                    if id and not seen[id] then seen[id] = true; uniq = uniq + 1 end
                    if UmaX.is_terrain_enhanced and UmaX.is_terrain_enhanced(c) then has_terr = true end
                end
            end
            local jk = UmaX.get_card_key(card)
            if jk == "j_umax_maurice" then
                if uniq >= 5 then adv(2)
                elseif #context.scoring_hand >= 5 then adv(1) end
            elseif jk == "j_umax_akebono" then
                if #context.scoring_hand >= 5 then adv(has_terr and 2 or 1) end
            else
                if uniq >= need then adv(1) end
            end
        end

    elseif ctype == "hand_size_n" then
        if context.after and type(context.scoring_hand) == "table" then
            local need = tonumber(carg) or 4
            if #context.scoring_hand >= need then
                local jk = UmaX.get_card_key(card)
                if jk == "j_umax_ryan" and not UmaX.did_hand_beat_blind(context) then
                    adv(2)
                else
                    adv(1)
                end
            end
        end

    elseif ctype == "exact_3_cards" then
        if context.after and type(context.scoring_hand) == "table" then
            local flen = (type(context.full_hand) == "table") and #context.full_hand or #context.scoring_hand
            if flen == 3 then adv(2)
            elseif #context.scoring_hand <= 3 then adv(1) end
        end

    elseif ctype == "consec_ranks" then
        if context.after and type(context.scoring_hand) == "table" then
            local need = tonumber(carg) or 3
            local chain = count_consec_chain(context.scoring_hand)
            local is_str = is_pure_hand_name(context, "Straight,Straight Flush")
            local jk = UmaX.get_card_key(card)
            if is_str and (jk == "j_umax_tapdance" or jk == "j_umax_logotype") then
                adv(2)
            elseif jk == "j_umax_believe" and chain >= need and UmaX.was_hand_first and UmaX.was_hand_first() then
                adv(2)
            elseif chain >= need then
                adv(1)
            end
        end

    elseif ctype == "alt_suits" then
        if context.after and type(context.scoring_hand) == "table" and #context.scoring_hand >= 3 then
            local ok = true
            local prev_s = nil
            for _, c in ipairs(context.scoring_hand) do
                local s = c and UmaX.get_card_primary_suit and UmaX.get_card_primary_suit(c) or nil
                if s and prev_s and s == prev_s then ok = false; break end
                prev_s = s
            end
            if ok then adv(1) end
        end

    elseif ctype == "red_black_eq" then
        if context.after and type(context.scoring_hand) == "table" then
            local r, b = 0, 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if UmaX.card_matches_suit(c, "Hearts") or UmaX.card_matches_suit(c, "Diamonds") then r = r + 1
                    elseif UmaX.card_matches_suit(c, "Spades") or UmaX.card_matches_suit(c, "Clubs") then b = b + 1 end
                end
            end
            if r > 0 and r == b then adv(2) elseif r >= 1 and b >= 1 then adv(1) end
        end

    elseif ctype == "edge_match" then
        if context.after and type(context.scoring_hand) == "table" then
            local n = #context.scoring_hand
            if n >= 3 and n <= 5 then
                local c1, c2 = context.scoring_hand[1], context.scoring_hand[n]
                if c1 and c2 and not c1.debuff and not c2.debuff then
                    local s1 = UmaX.get_card_primary_suit and UmaX.get_card_primary_suit(c1)
                    local s2 = UmaX.get_card_primary_suit and UmaX.get_card_primary_suit(c2)
                    local r1 = UmaX.get_card_rank_id(c1)
                    local r2 = UmaX.get_card_rank_id(c2)
                    if (s1 and s1 == s2) or (r1 and r1 == r2) then adv(1) end
                end
            end
        end

    elseif ctype == "rank_spread" then
        if context.after and type(context.scoring_hand) == "table" and #context.scoring_hand >= 2 then
            local mn, mx = 99, -1
            for _, c in ipairs(context.scoring_hand) do
                local id = c and not c.debuff and UmaX.get_card_rank_id(c)
                if id then
                    if id < mn then mn = id end
                    if id > mx then mx = id end
                end
            end
            if mx >= mn and ((mx - mn) >= (tonumber(carg) or 8) or (mx - mn) == 0) then
                adv(1)
            end
        end

    elseif ctype == "multi_suits" then
        if context.after and type(context.scoring_hand) == "table" then
            local seen, cnt = {}, 0
            for _, c in ipairs(context.scoring_hand) do
                local s = c and not c.debuff and UmaX.get_card_primary_suit and UmaX.get_card_primary_suit(c)
                if s and not seen[s] then seen[s] = true; cnt = cnt + 1 end
            end
            if cnt >= 4 then adv(2)
            elseif cnt >= (tonumber(carg) or 3) then adv(1) end
        end

    elseif ctype == "hand_variety" then
        if context.setting_blind then
            extra._v5_ht_seen = ""
            extra._v5_ht_cnt = 0
        elseif context.after and context.scoring_name then
            local tag = "|" .. tostring(context.scoring_name) .. "|"
            local s = tostring(extra._v5_ht_seen or "")
            if not string.find(s, tag, 1, true) then
                extra._v5_ht_seen = s .. tag
                extra._v5_ht_cnt = (tonumber(extra._v5_ht_cnt) or 0) + 1
            end
        elseif UmaX.is_end_of_round_main(context) then
            local cnt = tonumber(extra._v5_ht_cnt) or 0
            if cnt >= 3 then adv(2)
            elseif cnt >= (tonumber(carg) or 2) then adv(1) end
        end

    elseif ctype == "hand_kind" then
        if context.remove_playing_cards and context.removed and #context.removed > 0 then
            local jk = UmaX.get_card_key(card)
            if jk == "j_uma_desire" or jk == "j_umax_glasse" then adv(2); return end
        end
        if context.after then
            local jk = UmaX.get_card_key(card)
            if is_hidden_hand(context) and (jk == "j_uma_almond" or jk == "j_umax_dream" or jk == "j_umax_lovesonly") then
                adv(2)
            elseif (jk == "j_umax_gimlet" or jk == "j_umax_lovesonly") and is_pure_hand_name(context, "Straight,Full House") then
                adv(2)
            elseif jk == "j_uma_nature" or jk == "j_uma_desire" or jk == "j_umax_glasse" or jk == "j_umax_dream" then
                if UmaX.did_hand_beat_blind(context) and is_pure_hand_name(context, carg) then adv(1) end
            elseif is_pure_hand_name(context, carg) then
                adv(1)
            end
        end

    elseif ctype == "held_check" then
        if context.after and type(context.scoring_hand) == "table" then
            local parts = split_csv(carg)
            local max_play = tonumber(parts[1]) or 2
            local min_held = tonumber(parts[2]) or 4
            local flen = (type(context.full_hand) == "table") and #context.full_hand or #context.scoring_hand
            local held = (G and G.hand and G.hand.cards) and #G.hand.cards or 0
            local jk = UmaX.get_card_key(card)
            if jk == "j_umax_bright" then
                if flen <= max_play then adv(2)
                elseif held >= min_held then adv(1) end
            elseif jk == "j_umax_rigantona" then
                local hn = context.scoring_name or ""
                if (hn == "High Card" or hn == "Pair") and held >= min_held then adv(2)
                elseif held >= min_held then adv(1) end
            else
                -- furioso / godolphin: held enhanced/seal triggers (+2) or >=5 held cards (+1)
                local has_hs = false
                if G and G.hand and G.hand.cards then
                    for _, hc in ipairs(G.hand.cards) do
                        if hc and not hc.debuff and (hc.seal or UmaX.is_enhanced(hc)) then has_hs = true; break end
                    end
                end
                if has_hs then adv(2)
                elseif held >= min_held then adv(1) end
            end
        end

    elseif ctype == "first_hand_win" then
        if context.after and type(context.scoring_hand) == "table" then
            local need_n = tonumber(carg) or 4
            local was_first = (UmaX.was_hand_first and UmaX.was_hand_first()) or (UmaX.get_round_hands_used and UmaX.get_round_hands_used() == 1)
            local beat = UmaX.did_hand_beat_blind(context)
            local jk = UmaX.get_card_key(card)
            if jk == "j_uma_maruzensky" then
                if beat and was_first then adv(1) end
            elseif beat and was_first then
                adv(2)
            elseif was_first and #context.scoring_hand >= need_n then
                if jk == "j_umax_seiun" or jk == "j_umax_katsuragi" then
                    if not (UmaX.has_discarded_this_round and UmaX.has_discarded_this_round()) then adv(1) end
                else
                    adv(1)
                end
            end
        end

    elseif ctype == "mid_hand_win" then
        if UmaX.is_end_of_round_main(context) then
            local used = UmaX.get_round_hands_used and UmaX.get_round_hands_used() or 1
            local left = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.hands_left)) or 0
            if used >= 2 and left >= 1 then adv(2)
            elseif used >= 2 then adv(1) end
        end

    elseif ctype == "clutch_hand" then
        if context.after then
            if UmaX.is_last_hand and UmaX.is_last_hand() then
                adv(2)
            elseif UmaX.did_hand_beat_blind(context) then
                local left = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.hands_left)) or 9
                local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
                if left <= 2 or is_boss then adv(1) end
            end
        end

    elseif ctype == "same_len_hands" then
        if context.setting_blind then
            extra._v5_prev_len = 0
        elseif context.after and type(context.full_hand) == "table" then
            local n = #context.full_hand
            if (tonumber(extra._v5_prev_len) or 0) > 0 and n == tonumber(extra._v5_prev_len) then
                adv(2)
            elseif UmaX.is_last_hand and UmaX.is_last_hand() and UmaX.did_hand_beat_blind(context) then
                adv(1)
            end
            extra._v5_prev_len = n
        end

    elseif ctype == "beat3_mech" then
        local st = UmaX.ensure_state()
        if context.after and extra._climax_play then
            UmaX.advance_awakening(card, 1)
        elseif context.pre_discard and st and (tonumber(st.kitasan_beat) or -1) == 0 then
            UmaX.advance_awakening(card, 1)
        end

    elseif ctype == "discard_mech" then
        if carg == "black" then
            if context.setting_blind then extra._v5_blk_disc = 0
            elseif context.discard and context.other_card then
                if UmaX.card_matches_suit(context.other_card, "Spades") or UmaX.card_matches_suit(context.other_card, "Clubs") then
                    extra._v5_blk_disc = (tonumber(extra._v5_blk_disc) or 0) + 1
                end
            elseif UmaX.is_end_of_round_main(context) then
                local bd = tonumber(extra._v5_blk_disc) or 0
                if bd >= 3 then adv(2)
                elseif bd >= 1 then adv(1) end
            end
        elseif carg == "red_then_spade" then
            if context.after and type(context.scoring_hand) == "table" then
                local st = UmaX.ensure_state()
                local sp = 0
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and UmaX.card_matches_suit(c, "Spades") then sp = sp + 1 end
                end
                if st and st.round_warm_discarded and sp >= 1 then adv(2)
                elseif sp >= 3 then adv(1) end
            end
        else
            if UmaX.is_end_of_round_main(context) then
                local had_disc = UmaX.has_discarded_this_round and UmaX.has_discarded_this_round()
                local left_h = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.hands_left)) or 9
                local left_d = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.discards_left)) or 9
                if UmaX.get_card_key(card) == "j_uma_mayano" and (left_h <= 1 or left_d == 0) then
                    adv(2)
                elseif had_disc then
                    adv(1)
                end
            end
        end

    elseif ctype == "boss_trial" then
        if UmaX.is_end_of_round_main(context) then
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            if is_boss then
                adv(1)
            elseif UmaX.get_card_key(card) == "j_umax_messiah" then
                if G and G.jokers and G.jokers.cards then
                    for _, j in ipairs(G.jokers.cards) do
                        if j and j.debuff then adv(1); return end
                    end
                end
            end
        end

    elseif ctype == "uma_squad" then
        if UmaX.is_end_of_round_main(context) and G and G.jokers and G.jokers.cards then
            local parts = split_csv(carg)
            local req_n = tonumber(parts[1]) or 3
            local sub = tonumber(parts[2]) or 0
            local umas, commons, high75, has_awk, all_uma, has_deb = 0, 0, 0, false, true, false
            for _, j in ipairs(G.jokers.cards) do
                if j then
                    if j.debuff then has_deb = true end
                    if UmaX.is_uma_joker(j) then
                        umas = umas + 1
                        if UmaX.is_awakened(j) then has_awk = true end
                        local r = UmaX.get_effective_top3_ratio and UmaX.get_effective_top3_ratio(j) or nil
                        if r and r >= 0.75 then high75 = high75 + 1 end
                    else
                        all_uma = false
                    end
                    local rar = j.config and j.config.center and tonumber(j.config.center.rarity) or 0
                    if rar == 1 then commons = commons + 1 end
                end
            end
            local jk = UmaX.get_card_key(card)
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            if sub == 1 then
                if commons >= req_n then adv(2)
                elseif commons >= 1 then adv(1) end
            elseif sub == 75 then
                if high75 >= req_n or has_deb then adv(2)
                elseif high75 >= 1 and is_boss then adv(1) end
            elseif jk == "j_uma_dober" then
                if all_uma and umas >= 2 then adv(2)
                elseif umas >= req_n then adv(1) end
            elseif jk == "j_umax_byerley" then
                if has_awk or umas >= req_n then adv(2)
                elseif umas >= 2 and is_boss then adv(1) end
            elseif jk == "j_uma_norn" then
                local dol = (G and G.GAME and tonumber(G.GAME.dollars)) or 0
                if umas >= req_n then adv(2)
                elseif umas >= 2 and dol >= 12 then adv(1) end
            elseif jk == "j_uma_feno" then
                if umas >= req_n or (umas >= 2 and is_boss) then adv(2) end
            else
                if umas >= req_n then adv(2)
                elseif umas >= 2 and is_boss then adv(1) end
            end
        elseif context.round_eval and UmaX.get_card_key(card) == "j_uma_belno" then
            if (tonumber(extra.rounds) or 99) <= 1 then adv(2) end
        end

    elseif ctype == "econ_milestone" then
        if context.reroll_shop and carg == "reroll_or_15" then
            adv(2)
        elseif context.selling_card and context.card and carg == "sell_or_18" and UmaX.is_uma_joker(context.card) then
            adv(2)
        elseif UmaX.is_end_of_round_main(context) then
            local dol = (G and G.GAME and tonumber(G.GAME.dollars)) or 0
            local thr = tonumber(carg) or (carg == "sell_or_18" and 18 or 15)
            if UmaX.get_card_key(card) == "j_uma_g_city" and dol >= 25 then
                adv(2)
            elseif dol >= thr then
                adv(1)
            end
        elseif context.after and UmaX.get_card_key(card) == "j_uma_vivlos" and type(context.scoring_hand) == "table" then
            for _, c in ipairs(context.scoring_hand) do
                if c and c.ability and c.ability.uma_wealth then adv(1); return end
            end
        end

    elseif ctype == "cons_mech" then
        if context.using_consumeable then
            adv(2)
        elseif context.reroll_shop and UmaX.get_card_key(card) == "j_umax_haiseiko" then
            adv(2)
        elseif context.remove_playing_cards and context.removed and #context.removed > 0 and UmaX.get_card_key(card) == "j_umax_sweep" then
            adv(2)
        elseif context.after and type(context.scoring_hand) == "table" then
            local jk = UmaX.get_card_key(card)
            if jk == "j_uma_neo" or jk == "j_umax_cesario" then
                local h = context.scoring_name and G and G.GAME and G.GAME.hands and G.GAME.hands[context.scoring_name]
                if h and (tonumber(h.level) or 1) >= 2 then adv(1) end
            elseif jk == "j_umax_sweep" then
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and c.is_face and c:is_face() then adv(1); return end
                end
            elseif (jk == "j_uma_mambo" or jk == "j_umax_saintlite") and UmaX.did_hand_beat_blind(context) and #context.scoring_hand >= 4 then
                adv(1)
            end
        elseif UmaX.is_end_of_round_main(context) then
            local jk = UmaX.get_card_key(card)
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            local ccnt = (UmaX.count_real_consumables and UmaX.count_real_consumables()) or (G and G.consumeables and G.consumeables.cards and #G.consumeables.cards) or 0
            local clim = (G and G.consumeables and G.consumeables.config and G.consumeables.config.card_limit) or 2
            if jk == "j_umax_winvar" and G and G.consumeables and G.consumeables.cards then
                for _, cc in ipairs(G.consumeables.cards) do
                    if cc and cc.edition and cc.edition.negative then adv(2); return end
                end
            end
            if jk == "j_umax_espoir" and ccnt >= clim then adv(1)
            elseif (jk == "j_uma_fuku" or jk == "j_umax_pandora" or jk == "j_umax_winvar") and ccnt >= 1 then adv(1)
            elseif (jk == "j_umax_sugarlights" or jk == "j_umax_haiseiko") and is_boss then adv(jk == "j_umax_haiseiko" and 2 or 1) end
        end

    elseif ctype == "prob_mech" then
        if context.after and type(context.scoring_hand) == "table" then
            local jk = UmaX.get_card_key(card)
            if carg ~= "any" then
                local enhs = split_csv(carg)
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and card_matches_any_enh(c, enhs) then adv(2); return end
                end
            else
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and (UmaX.has_enhancement(c, "m_lucky") or UmaX.has_enhancement(c, "m_glass")) then
                        adv(1); return
                    end
                end
            end
            if jk == "j_uma_lilac" and UmaX.did_hand_beat_blind(context) and is_pure_hand_name(context, "Two Pair,Full House") then
                adv(1); return
            end
        elseif UmaX.is_end_of_round_main(context) then
            local st = UmaX.ensure_state()
            local succ = st and tonumber(st.round_prob_successes) or 0
            local fail = st and tonumber(st.round_prob_fails) or 0
            local tot = succ + fail
            local jk = UmaX.get_card_key(card)
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            if jk == "j_umax_chrono" then
                if fail >= 1 then adv(2)
                elseif tot >= 1 or is_boss then adv(1) end
            elseif jk == "j_uma_tachyon" then
                if tot >= 2 then adv(2)
                elseif tot >= 1 then adv(1) end
            elseif jk == "j_umax_marvelous" then
                -- Marvelous triggers EITHER on prob success OR on its zero-success bounty
                if succ >= 1 or (G and G.GAME and G.GAME.round_resets and (G.GAME.round_resets.ante or 1) >= 2) then
                    adv(1)
                end
            elseif jk == "j_uma_rickey" then
                local dol = (G and G.GAME and tonumber(G.GAME.dollars)) or 0
                if tot >= 1 or dol >= 15 then adv(1) end
            elseif tot >= 1 then
                adv(1)
            end
        end

    elseif ctype == "enh_any_or_theme" then
        if context.after and type(context.scoring_hand) == "table" then
            local has_enh, has_t, has_d = false, false, false
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if UmaX.is_enhanced(c) then has_enh = true end
                    if UmaX.is_turf_or_blossom(c) then has_t = true end
                    if UmaX.has_enhancement(c, "m_uma_dirt") then has_d = true end
                end
            end
            local jk = UmaX.get_card_key(card)
            if jk == "j_umax_taiki" and has_t and has_d then adv(2)
            elseif has_enh then adv(jk == "j_uma_air" and 2 or 1)
            elseif is_pure_hand_name(context, jk == "j_uma_air" and "Flush" or "Straight") then adv(1) end
        end

    elseif ctype == "terrain_or_theme" then
        local sep = string.find(carg, "|", 1, true)
        local enh_csv = sep and string.sub(carg, 1, sep - 1) or carg
        local theme_csv = sep and string.sub(carg, sep + 1) or ""
        local enhs = split_csv(enh_csv)
        if context.after and type(context.scoring_hand) == "table" then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and card_matches_any_enh(c, enhs) then
                    adv(2); return
                end
            end
            if theme_csv == "first_hand" then
                if UmaX.was_hand_first and UmaX.was_hand_first() then adv(1) end
            elseif theme_csv == "clutch" then
                local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
                if UmaX.did_hand_beat_blind(context) and (is_boss or (UmaX.is_last_hand and UmaX.is_last_hand())) then
                    adv(1)
                end
            elseif theme_csv == "held_4" then
                local has_ht = false
                if G and G.hand and G.hand.cards then
                    for _, hc in ipairs(G.hand.cards) do
                        if hc and not hc.debuff and card_matches_any_enh(hc, enhs) then has_ht = true; break end
                    end
                end
                if has_ht then adv(2)
                elseif G and G.hand and G.hand.cards and #G.hand.cards >= 4 then adv(1) end
            elseif theme_csv == "Hearts" or theme_csv == "Hearts,Diamonds" or theme_csv == "Spades,Clubs" then
                local ss = split_csv(theme_csv)
                local cnt = 0
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and card_matches_any_suit(c, ss) then cnt = cnt + 1 end
                end
                if cnt >= 3 then adv(1) end
            elseif theme_csv ~= "" and is_pure_hand_name(context, theme_csv) then
                adv(1)
            end
        end

    elseif ctype == "weather_or_theme" then
        if context.after and type(context.scoring_hand) == "table" then
            local jk = UmaX.get_card_key(card)
            local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
            if jk == "j_umax_gran" then
                local has_t, has_d = false, false
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff then
                        if UmaX.is_turf_or_blossom(c) then has_t = true end
                        if UmaX.is_dirt_or_mossy(c) then has_d = true end
                    end
                end
                if (has_t and has_d) or w == "sunshower" then adv(2); return end
            elseif jk == "j_umax_northflight" then
                if w == "sunny" or w == "heatwave" or w == "sunshower" then adv(2); return end
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and UmaX.is_turf_or_blossom(c) then adv(1); return end
                end
            elseif jk == "j_umax_kiseki" then
                if w == "rain" or w == "typhoon" or w == "sunshower" then adv(2); return end
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and UmaX.is_dirt_or_mossy(c) then adv(1); return end
                end
            elseif w then
                adv(2); return
            end
            if is_pure_hand_name(context, "Flush,Straight") then adv(1) end
        end

    elseif ctype == "seal_or_theme" then
        if context.after and type(context.scoring_hand) == "table" then
            local jk = UmaX.get_card_key(card)
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and c.seal then adv(2); return end
            end
            if jk == "j_umax_darley" and count_deck_spark_colors() >= 2 then adv(2); return end
            if jk == "j_umax_meek" then
                local flen = (type(context.full_hand) == "table") and #context.full_hand or #context.scoring_hand
                if UmaX.was_hand_first and UmaX.was_hand_first() and flen >= 4 then adv(1); return end
            elseif jk == "j_umax_cocon" then
                if UmaX.has_owned_joker("j_umax_glasse") or is_pure_hand_name(context, "Flush") then adv(1); return end
            end
        elseif UmaX.is_end_of_round_main(context) then
            local jk = UmaX.get_card_key(card)
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            if (jk == "j_umax_rulership" or jk == "j_umax_epiphaneia") and is_boss then
                adv(2)
            elseif jk == "j_umax_bubblegum" and G and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    if hc and hc.seal then adv(2); return end
                end
                if #G.hand.cards >= 5 then adv(1) end
            end
        end
    end
end

-- ============================================================================
-- Bespoke Mechanic-Evolving Awakened Effect Engine (Zero Hidden sx/sc Nerf!)
-- ============================================================================
local function apply_v5_awakened_effect(card, context, spec)
    if not (card and context and spec) then return nil end
    local etype = spec.etype
    local parts = split_csv(spec.earg or "")
    local extra = card.ability and card.ability.extra
    if type(extra) ~= "table" then
        card.ability = card.ability or {}
        card.ability.extra = {}
        extra = card.ability.extra
    end

    if not extra._v5_on_aw_applied then
        extra._v5_on_aw_applied = true
        local fn = V5_ON_AWAKEN[UmaX.get_card_key(card)]
        if fn then pcall(fn, card) end
    end

    -- 1. Retrigger 1st matching suit + bonus on suit cards (Helios, Love)
    if etype == "retrig_suit_and_chips" then
        local n = #parts
        local xm = tonumber(parts[n]) or 1.08
        local ch = tonumber(parts[n - 1]) or 12
        local suits = {}
        for i = 1, n - 2 do suits[#suits + 1] = parts[i] end
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and type(context.scoring_hand) == "table" and card_matches_any_suit(context.other_card, suits)
        then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and card_matches_any_suit(c, suits) then
                    if c == context.other_card then
                        return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
                    end
                    break
                end
            end
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and card_matches_any_suit(context.other_card, suits)
        then
            if #suits >= 2 and type(context.scoring_hand) == "table" then
                local h1, h2 = false, false
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff then
                        if UmaX.card_matches_suit(c, suits[1]) then h1 = true end
                        if UmaX.card_matches_suit(c, suits[2]) then h2 = true end
                    end
                end
                if h1 and h2 then return { chips = ch, xmult = xm, colour = G.C.UMAX.AWAKE } end
                return { chips = ch, colour = G.C.UMAX.AWAKE }
            end
            return { chips = ch, xmult = xm, colour = G.C.UMAX.AWAKE }
        end

    -- 2. Daiwa Scarlet: +12 Chips per deck Q + 1/3 retrigger on Q
    elseif etype == "daiwa_q_empire" then
        local ch_per = tonumber(parts[1]) or 12
        local odds = tonumber(parts[2]) or 3
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.get_card_rank_id(context.other_card) == 12
        then
            if SMODS and SMODS.pseudorandom_probability(card, "umax_aw_daiwa", 1, odds, "umax_aw_daiwa") then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        elseif context.joker_main and G and G.playing_cards then
            local qcnt = 0
            for _, c in ipairs(G.playing_cards) do
                if c and UmaX.get_card_rank_id(c) == 12 then qcnt = qcnt + 1 end
            end
            if qcnt > 0 then return { chips = qcnt * ch_per, colour = G.C.UMAX.AWAKE } end
        end

    -- 3. Agnes Digital: Retrigger Qs + 1/2 enhance newly converted Qs
    elseif etype == "agnes_q_bless" then
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.get_card_rank_id(context.other_card) == 12
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            local pool = { "m_bonus", "m_mult", "m_lucky" }
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.get_card_rank_id(c) == 12 and UmaX.is_unenhanced(c) and c.set_ability then
                    if SMODS and SMODS.pseudorandom_probability(card, "umax_aw_agnes", 1, tonumber(parts[1]) or 2) then
                        local pick = pool[(pseudorandom and pseudorandom("umax_aw_agp", 1, 3)) or 1] or "m_bonus"
                        pcall(c.set_ability, c, pick, nil, true)
                    end
                end
            end
        end

    -- 4. Twin Turbo: 1st hand X1.30 + extra +4 perm Mult & extra hand level on trigger
    elseif etype == "turbo_overdrive" then
        if context.joker_main and UmaX.is_first_hand and UmaX.is_first_hand() then
            return { xmult = tonumber(parts[1]) or 1.30, colour = G.C.UMAX.AWAKE }
        elseif context.before and not context.blueprint and not context.retrigger_joker and context.scoring_name then
            if is_pure_hand_name(context, "Two Pair,Flush House,uma_perfect_pair") then
                extra.mult = (tonumber(extra.mult) or 0) + (tonumber(parts[2]) or 4)
                local h = G and G.GAME and G.GAME.hands and G.GAME.hands[context.scoring_name]
                if h then
                    h.level = (tonumber(h.level) or 1) + 1
                    h.chips = (tonumber(h.chips) or 20) + (tonumber(h.l_chips) or 15)
                    h.mult = (tonumber(h.mult) or 2) + (tonumber(h.l_mult) or 2)
                end
            end
        end

    -- 5. Mambo: Permanent base stat growth on consumable use or Boss clear
    elseif etype == "mambo_lost_found" then
        if (context.using_consumeable or (UmaX.is_end_of_round_main(context) and G and G.GAME and G.GAME.blind and G.GAME.blind.boss))
            and not context.blueprint and not context.retrigger_joker
        then
            extra._aw_mambo_c = math.min(120, (tonumber(extra._aw_mambo_c) or 0) + (tonumber(parts[1]) or 8))
            extra._aw_mambo_m = math.min(30, (tonumber(extra._aw_mambo_m) or 0) + (tonumber(parts[2]) or 2))
            extra._aw_mambo_x = math.min(0.60, math.floor(((tonumber(extra._aw_mambo_x) or 0) + (tonumber(parts[3]) or 0.06)) * 100 + 0.5) / 100)
        elseif context.joker_main then
            local c = (tonumber(extra._aw_mambo_c) or 0) + (tonumber(parts[1]) or 8)
            local m = (tonumber(extra._aw_mambo_m) or 0) + (tonumber(parts[2]) or 2)
            local x = 1 + (tonumber(extra._aw_mambo_x) or 0) + (tonumber(parts[3]) or 0.06)
            return { chips = c, mult = m, xmult = x, colour = G.C.UMAX.AWAKE }
        end

    -- 6. Norn Ace / Fenomeno / Dober / Byerley: Uma squad scaling
    elseif etype == "norn_squad_fund" or etype == "feno_iron_discipline" or etype == "dober_all_uma_pride" or etype == "byerley_progenitor" then
        if context.joker_main and G and G.jokers and G.jokers.cards then
            local umas, awks = 0, 0
            for _, j in ipairs(G.jokers.cards) do
                if j and not j.debuff and UmaX.is_uma_joker(j) then
                    umas = umas + 1
                    if UmaX.is_awakened(j) then awks = awks + 1 end
                end
            end
            if etype == "norn_squad_fund" then
                local step, cap = tonumber(parts[2]) or 0.06, tonumber(parts[3]) or 1.36
                return { xmult = math.min(cap, 1 + umas * step), colour = G.C.UMAX.AWAKE }
            elseif etype == "feno_iron_discipline" then
                local step, cap = tonumber(parts[2]) or 0.06, tonumber(parts[3]) or 1.36
                return { xmult = math.min(cap, 1 + umas * step), colour = G.C.UMAX.AWAKE }
            elseif etype == "dober_all_uma_pride" then
                local step, cap = tonumber(parts[1]) or 0.08, tonumber(parts[2]) or 1.40
                return { chips = umas * 12, xmult = math.min(cap, 1 + umas * step), colour = G.C.UMAX.AWAKE }
            else
                local step, cap = tonumber(parts[1]) or 0.10, tonumber(parts[2]) or 1.50
                return { xmult = math.min(cap, 1 + awks * step), colour = G.C.UMAX.AWAKE }
            end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if etype == "norn_squad_fund" and G and G.jokers and G.jokers.cards then
                local umas = 0
                for _, j in ipairs(G.jokers.cards) do if j and UmaX.is_uma_joker(j) then umas = umas + 1 end end
                if umas > 0 then UmaX.give_dollars(umas * (tonumber(parts[1]) or 1)) end
            elseif etype == "byerley_progenitor" and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                local u = UmaX.find_leftmost_unawakened_uma and UmaX.find_leftmost_unawakened_uma()
                if u then UmaX.advance_awakening(u, 1) end
            end
        end

    -- 7. Obey Your Master: Extra +1 perm Mult + +10 Chips per scoring card
    elseif etype == "obey_double_brand" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if not context.blueprint and not context.retrigger_joker then
                add_perma_mult_safe(context.other_card, tonumber(parts[1]) or 1)
            end
            return { chips = tonumber(parts[2]) or 10, colour = G.C.UMAX.AWAKE }
        end

    -- 8. Fukukitaru / Win Variation: Consumable count X-mult + Boss Tarot
    elseif etype == "fuku_great_fortune" or etype == "winvar_silver_crest" then
        local step, cap = tonumber(parts[1]) or 0.08, tonumber(parts[2]) or 1.35
        if context.joker_main then
            local cnt = (UmaX.count_real_consumables and UmaX.count_real_consumables()) or (G and G.consumeables and G.consumeables.cards and #G.consumeables.cards) or 0
            if cnt > 0 then return { xmult = math.min(cap, 1 + cnt * step), colour = G.C.UMAX.AWAKE } end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                UmaX.spawn_consumable("Tarot", nil, nil, "umax_aw_tarot")
            end
        end

    -- 9. Lilac: Lucky perm +15 chips + +12 chips; Two Pair/Full House X1.25
    elseif etype == "lilac_lucky_bloom" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.has_enhancement(context.other_card, "m_lucky")
        then
            if not context.blueprint and not context.retrigger_joker then
                add_perma_chips_safe(context.other_card, tonumber(parts[1]) or 15)
            end
            return { chips = tonumber(parts[2]) or 12, colour = G.C.UMAX.AWAKE }
        elseif context.joker_main and is_pure_hand_name(context, "Two Pair,Full House") then
            return { xmult = 1.25, colour = G.C.UMAX.AWAKE }
        end

    -- 10. Neo Universe: Boss Planet + hand-level X-mult
    elseif etype == "neo_cosmic_orbit" then
        local step, cap = tonumber(parts[1]) or 0.05, tonumber(parts[2]) or 1.50
        if context.joker_main and context.scoring_name then
            local h = G and G.GAME and G.GAME.hands and G.GAME.hands[context.scoring_name]
            local lvl = (h and tonumber(h.level)) or 1
            return { xmult = math.min(cap, 1.10 + lvl * step), colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                UmaX.spawn_consumable("Planet", nil, nil, "umax_aw_neo")
            end
        end

    -- 11. Clutch X-mult (Mini / K.S. Miracle / Ayabe)
    elseif etype == "mini_giant_slayer" or etype == "ksmiracle_last_hope" or etype == "ayabe_twin_stars" then
        local bx, lx = tonumber(parts[1]) or 1.18, tonumber(parts[2]) or 1.42
        if etype == "ksmiracle_last_hope" and context.setting_blind and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and G.jokers and G.jokers.cards then
                for _, j in ipairs(G.jokers.cards) do
                    if j and j.debuff then
                        if SMODS and SMODS.debuff_card then pcall(SMODS.debuff_card, j, false, "umax_ksm_cleanse") end
                        j.debuff = false
                    end
                end
            end
        elseif etype == "ayabe_twin_stars" then
            if context.setting_blind then extra._aw_ay_len = 0
            elseif context.joker_main and type(context.full_hand) == "table" then
                local n = #context.full_hand
                local prev = tonumber(extra._aw_ay_len) or 0
                if prev > 0 and math.abs(n - prev) <= 1 then
                    local is_last = UmaX.is_last_hand and UmaX.is_last_hand()
                    return { xmult = is_last and lx or bx, colour = G.C.UMAX.AWAKE }
                end
            elseif context.after and type(context.full_hand) == "table" then
                extra._aw_ay_len = #context.full_hand
            end
        elseif context.joker_main then
            local is_last = UmaX.is_last_hand and UmaX.is_last_hand()
            return { xmult = is_last and lx or bx, colour = G.C.UMAX.AWAKE }
        end

    -- 12. Maruzensky: Retrigger 1st card + $1 per held card (cap $5)
    elseif etype == "maruzensky_redline" then
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and type(context.scoring_hand) == "table" and context.other_card == context.scoring_hand[1]
        then
            return { message = localize("k_again_ex"), repetitions = tonumber(parts[1]) or 1, card = context.blueprint_card or card }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local h = (G and G.hand and G.hand.cards) and #G.hand.cards or 0
            local pay = math.min(tonumber(parts[2]) or 5, h)
            if pay > 0 then UmaX.give_dollars(pay) end
        end

    -- 13. Forever Young (Ebeyan): Held A/Dirt +20 Chips + EOR turns 1 plain Ace (or card) to Dirt
    elseif etype == "ebeyan_world_dirt" then
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
            if UmaX.get_card_rank_id(context.other_card) == 14 or UmaX.has_enhancement(context.other_card, "m_uma_dirt") then
                return { chips = tonumber(parts[1]) or 20, colour = G.C.UMAX.AWAKE }
            end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            convert_plain_hand_card("m_uma_dirt", 14)
        end

    -- 14. Vivlos: Wealth cards +15 Chips & 1st Wealth card +$1 per hand
    elseif etype == "vivlos_wealth_mint" then
        if context.before then extra._aw_viv_paid = false
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if context.other_card.ability and context.other_card.ability.uma_wealth then
                if not extra._aw_viv_paid and not context.blueprint and not context.retrigger_joker then
                    extra._aw_viv_paid = true
                    UmaX.give_dollars(tonumber(parts[2]) or 1)
                end
                return { chips = tonumber(parts[1]) or 15, colour = G.C.UMAX.AWAKE }
            end
        end

    -- 15. Daring Tact: Global spread+bloom X-mult + Turf/Blossom +15 Chips
    elseif etype == "tact_triple_tiara" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_turf_or_blossom(context.other_card)
        then
            return { chips = 15, colour = G.C.UMAX.AWAKE }
        elseif context.joker_main then
            local sb = (UmaX.get_global_sb_count and UmaX.get_global_sb_count()) or 0
            local xm = math.min(tonumber(parts[2]) or 1.50, 1 + sb * (tonumber(parts[1]) or 0.02))
            if xm > 1 then return { xmult = xm, colour = G.C.UMAX.AWAKE } end
        end

    -- 16. Boss-Clear Scaling (Opera O, Nakayama Festa, Gentildonna)
    elseif etype == "opera_centurial_king" or etype == "festa_high_roller" then
        local pay, step, cap = tonumber(parts[1]) or 3, tonumber(parts[2]) or 0.10, tonumber(parts[3]) or 1.60
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                UmaX.give_dollars(pay)
                extra._aw_boss_x = math.min(cap, math.floor(((tonumber(extra._aw_boss_x) or 1) + step) * 100 + 0.5) / 100)
            end
        elseif context.joker_main then
            local xm = tonumber(extra._aw_boss_x) or (1 + step)
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        end

    -- 17. Admire Groove (Aruvu): No penalty + Clubs +15 Chips & X1.08
    elseif etype == "aruvu_pure_clubs" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.card_matches_suit(context.other_card, "Clubs")
        then
            return { chips = tonumber(parts[1]) or 15, xmult = tonumber(parts[2]) or 1.08, colour = G.C.UMAX.AWAKE }
        end

    -- 18. Belno Light: Halved cooldown + Boss X1.25
    elseif etype == "belno_fast_relay" then
        if context.joker_main and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            return { xmult = tonumber(parts[2]) or 1.25, colour = G.C.UMAX.AWAKE }
        end

    -- 19. Agnes Tachyon: 3x probability + round momentum per prob success
    elseif etype == "tachyon_hyper_lab" then
        if context.fix_probability and not context.blueprint then
            local num = tonumber(context.numerator) or 1
            local den = tonumber(context.denominator) or 1
            return { numerator = math.min(den, math.ceil(num * 1.5)) }
        elseif context.joker_main then
            local st = UmaX.ensure_state()
            local succ = st and tonumber(st.round_prob_successes) or 0
            if succ > 0 then
                return { chips = succ * (tonumber(parts[2]) or 10), mult = succ * (tonumber(parts[3]) or 2), colour = G.C.UMAX.AWAKE }
            end
        end

    -- 20. Mayano Top Gun: Remaining discards -> +15C/+3M + final hand X1.22
    elseif etype == "mayano_top_gun" then
        if context.joker_main then
            local dl = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.discards_left)) or 0
            local res = {}
            if dl > 0 then
                res.chips = dl * (tonumber(parts[1]) or 15)
                res.mult = dl * (tonumber(parts[2]) or 3)
            end
            if UmaX.is_last_hand and UmaX.is_last_hand() then
                res.xmult = tonumber(parts[3]) or 1.22
            end
            if next(res) then res.colour = G.C.UMAX.AWAKE; return res end
        end

    -- 21. Orfevre: Top3>=75% Umas +X0.10 (cap X1.40) + Boss gilds 1st scoring card to Gold
    elseif etype == "orfevre_tyrant_crown" then
        if context.joker_main and G and G.jokers and G.jokers.cards then
            local cnt = 0
            for _, j in ipairs(G.jokers.cards) do
                local r = j and not j.debuff and UmaX.get_effective_top3_ratio and UmaX.get_effective_top3_ratio(j) or nil
                if r and r >= 0.75 then cnt = cnt + 1 end
            end
            if cnt > 0 then
                return { xmult = math.min(tonumber(parts[2]) or 1.40, 1 + cnt * (tonumber(parts[1]) or 0.10)), colour = G.C.UMAX.AWAKE }
            end
        elseif context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and UmaX.did_hand_beat_blind(context) then
                local c = context.scoring_hand[1]
                if c and UmaX.is_unenhanced(c) and c.set_ability then pcall(c.set_ability, c, "m_gold", nil, true) end
            end
        end

    -- 22. Symboli Rudolf: Cap raised to 650 + Boss Emperor Aura X1.28 + $1/Uma
    elseif etype == "rudolf_emperor_decree" then
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                local cap = tonumber(parts[1]) or 650
                extra.chips = math.min(cap, math.floor((tonumber(extra.chips) or 0) * 1.15))
                if G.jokers and G.jokers.cards then
                    local umas = 0
                    for _, j in ipairs(G.jokers.cards) do if j and UmaX.is_uma_joker(j) then umas = umas + 1 end end
                    if umas > 0 then UmaX.give_dollars(umas) end
                end
            end
        elseif context.joker_main and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            return { xmult = tonumber(parts[2]) or 1.28, colour = G.C.UMAX.AWAKE }
        end

    -- 23. Gold City: +12 Chips per held card + $2 EOR
    elseif etype == "g_city_runway" then
        if context.joker_main and G and G.hand and G.hand.cards and #G.hand.cards > 0 then
            return { chips = #G.hand.cards * (tonumber(parts[1]) or 12), colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            UmaX.give_dollars(tonumber(parts[2]) or 2)
        end

    -- 24. Nice Nature: +4 perm Mult per Blind cleared (cap +60) + $2 EOR
    elseif etype == "nature_bronze_grit" then
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            extra._aw_nat_m = math.min(60, (tonumber(extra._aw_nat_m) or 0) + (tonumber(parts[1]) or 4))
            UmaX.give_dollars(tonumber(parts[2]) or 2)
        elseif context.joker_main then
            return { mult = (tonumber(extra._aw_nat_m) or 0) + (tonumber(parts[1]) or 4), colour = G.C.UMAX.AWAKE }
        end

    -- 25. Air Groove: Boss enhances 1 plain card + scoring enhanced +12 Chips & X1.06
    elseif etype == "air_empress_polish" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_enhanced(context.other_card)
        then
            return { chips = tonumber(parts[1]) or 12, xmult = tonumber(parts[2]) or 1.06, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                local pool = { "m_bonus", "m_mult", "m_steel", "m_lucky" }
                local pick = pool[(pseudorandom and pseudorandom("umax_aw_air", 1, 4)) or 1] or "m_bonus"
                convert_plain_hand_card(pick)
            end
        end

    -- 26. Almond Eye: Halve instead of reset + Flush/Full House/4oaK +X0.18
    elseif etype == "almond_nine_crowns" then
        if context.before and not context.blueprint and not context.retrigger_joker then
            local prev = tonumber(extra._aw_alm_prev) or 1
            if (tonumber(extra.xmult) or 1) <= 1 and prev > 1.05 then
                extra.xmult = math.max(1, math.floor((1 + (prev - 1) * 0.5) * 100 + 0.5) / 100)
            end
            if is_pure_hand_name(context, "Flush,Full House,Four of a Kind") then
                extra.xmult = math.min(2.6, math.floor(((tonumber(extra.xmult) or 1) + (tonumber(parts[1]) or 0.18)) * 100 + 0.5) / 100)
            end
            extra._aw_alm_prev = tonumber(extra.xmult) or 1
        end

    -- 27. Gentildonna: Double devour odds + EOR +X0.08 fallback + +15C per ally
    elseif etype == "donna_iron_queen" then
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            extra._aw_dn_x = math.min(0.50, math.floor(((tonumber(extra._aw_dn_x) or 0) + (tonumber(parts[2]) or 0.08)) * 100 + 0.5) / 100)
        elseif context.joker_main then
            local allies = (G and G.jokers and G.jokers.cards) and math.max(0, #G.jokers.cards - 1) or 0
            return { chips = allies * 15, xmult = 1 + (tonumber(extra._aw_dn_x) or 0.08), colour = G.C.UMAX.AWAKE }
        end

    -- 28. Casino Drive: Guaranteed +1 hit bonus (+25C, X1.25) when >=16 deck cards
    elseif etype == "casino_jackpot" then
        if context.joker_main and G and G.playing_cards and #G.playing_cards >= 16 then
            return { chips = tonumber(parts[1]) or 25, xmult = tonumber(parts[2]) or 1.25, colour = G.C.UMAX.AWAKE }
        end

    -- 29. Copano Rickey: Retrigger edge Lucky/Gold cards too + $2 EOR
    elseif etype == "rickey_fengshui_all" then
        if context.repetition and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff
            and G and G.hand and G.hand.cards and #G.hand.cards >= 1
        then
            local is_edge = (context.other_card == G.hand.cards[1]) or (context.other_card == G.hand.cards[#G.hand.cards])
            if is_edge and (UmaX.has_enhancement(context.other_card, "m_lucky") or UmaX.has_enhancement(context.other_card, "m_gold")) then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            UmaX.give_dollars(tonumber(parts[1]) or 2)
        end

    -- 30. Red Desire: Destroyed card clones gain +25 perm Chips + X1.22
    elseif etype == "desire_scarlet_clone" then
        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            if G and G.playing_cards and #G.playing_cards > 0 then
                for i = math.max(1, #G.playing_cards - #context.removed + 1), #G.playing_cards do
                    add_perma_chips_safe(G.playing_cards[i], tonumber(parts[1]) or 25)
                end
            end
        elseif context.joker_main then
            return { xmult = tonumber(parts[2]) or 1.22, colour = G.C.UMAX.AWAKE }
        end

    -- 31. Super Creek / Yukino Bijin: Common Joker squad aura
    elseif etype == "creek_motherly_aura" or etype == "yukino_snow_flower" then
        if context.joker_main and G and G.jokers and G.jokers.cards then
            local cm = 0
            for _, j in ipairs(G.jokers.cards) do
                local rar = j and not j.debuff and j.config and j.config.center and tonumber(j.config.center.rarity) or 0
                if rar == 1 then cm = cm + 1 end
            end
            if cm > 0 then
                if etype == "creek_motherly_aura" then
                    return { chips = cm * (tonumber(parts[1]) or 20), mult = cm * (tonumber(parts[2]) or 4), colour = G.C.UMAX.AWAKE }
                else
                    return { xmult = math.min(tonumber(parts[2]) or 1.40, 1 + cm * (tonumber(parts[1]) or 0.08)), colour = G.C.UMAX.AWAKE }
                end
            end
        elseif etype == "yukino_snow_flower" and UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                UmaX.give_dollars(tonumber(parts[3]) or 2)
            end
        end

    -- 32. Bouquetd'or: Retrigger leftmost Face at 3+ Faces + +15 Chips per Face
    elseif etype == "bouquetd_royal_retrig" then
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and type(context.scoring_hand) == "table" and context.other_card.is_face and context.other_card:is_face()
        then
            local fcnt, first_f = 0, nil
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and c.is_face and c:is_face() then
                    fcnt = fcnt + 1
                    if not first_f then first_f = c end
                end
            end
            if fcnt >= 3 and context.other_card == first_f then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and context.other_card.is_face and context.other_card:is_face()
        then
            return { chips = tonumber(parts[1]) or 15, colour = G.C.UMAX.AWAKE }
        end

    -- 33. Transcend: Replacement Kings +20 perm Chips + Glass Face X1.12
    elseif etype == "transcend_glass_forge" then
        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            if G and G.deck and G.deck.cards and #G.deck.cards > 0 then
                add_perma_chips_safe(G.deck.cards[#G.deck.cards], tonumber(parts[1]) or 20)
            end
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if context.other_card.is_face and context.other_card:is_face() and UmaX.has_enhancement(context.other_card, "m_glass") then
                return { xmult = tonumber(parts[2]) or 1.12, colour = G.C.UMAX.AWAKE }
            end
        end

    -- 34. Curren Chan: Preserve Mult on shatter + +10 Mult + Face X1.10
    elseif etype == "curren_cute_eternal" then
        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            local sh = 0
            for _, rc in ipairs(context.removed) do
                if rc and (rc.glass_trigger or rc.shattered) then sh = sh + 1 end
            end
            if sh > 0 then
                extra.mult = (tonumber(extra.mult) or 0) * 2 + sh * (tonumber(parts[1]) or 10)
            end
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and context.other_card.is_face and context.other_card:is_face()
        then
            return { xmult = tonumber(parts[2]) or 1.10, colour = G.C.UMAX.AWAKE }
        end

    -- 35. Terrain Evolutions (Nishino, Laurel, Inari, Bamboo, Tarumae, Chitose, Blast, Marche, Phala, Samson)
    elseif etype == "nishino_meadow_bloom" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_turf_or_blossom(context.other_card)
        then
            return { chips = tonumber(parts[1]) or 15, xmult = tonumber(parts[2]) or 1.08, colour = G.C.UMAX.AWAKE }
        elseif context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            local cnt = 0
            for _, c in ipairs(context.scoring_hand) do if c and UmaX.is_turf_or_blossom(c) then cnt = cnt + 1 end end
            if cnt >= 3 then convert_plain_hand_card("m_uma_turf") end
        end

    elseif etype == "laurel_full_bloom" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.has_enhancement(context.other_card, "m_uma_blossom")
        then
            return { xmult = tonumber(parts[1]) or 1.14, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "inari_mud_tide" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.has_enhancement(context.other_card, "m_uma_dirt")
        then
            return { chips = tonumber(parts[1]) or 15, xmult = tonumber(parts[2]) or 1.08, colour = G.C.UMAX.AWAKE }
        elseif context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            if UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_dirt", true) > 0 then
                convert_plain_hand_card("m_uma_dirt")
            end
        end

    elseif etype == "bamboo_stone_oath" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and (UmaX.has_enhancement(context.other_card, "m_uma_dirt") or UmaX.has_enhancement(context.other_card, "m_stone"))
        then
            return { chips = tonumber(parts[1]) or 15, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then convert_plain_hand_card("m_stone") end
        end

    elseif etype == "tarumae_tomakomai" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.has_enhancement(context.other_card, "m_uma_dirt")
        then
            return { xmult = tonumber(parts[2]) or 1.10, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                UmaX.give_dollars(tonumber(parts[1]) or 2)
                if UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                    UmaX.spawn_consumable("umax_track", nil, nil, "umax_aw_tarumae")
                end
            end
        end

    elseif etype == "chitose_petal_carpet" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.has_enhancement(context.other_card, "m_uma_blossom")
        then
            if not context.blueprint and not context.retrigger_joker then
                add_perma_mult_safe(context.other_card, tonumber(parts[1]) or 4)
            end
            return { xmult = tonumber(parts[2]) or 1.10, colour = G.C.UMAX.AWAKE }
        elseif context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            if UmaX.count_enhancement_in_list(context.scoring_hand, "m_uma_blossom", true) > 0 then
                convert_plain_hand_card("m_uma_turf")
            end
        end

    elseif etype == "blast_heavy_turf" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_dirt_or_mossy(context.other_card)
        then
            local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
            if (w == "rain" or w == "typhoon" or w == "sunshower") and not context.blueprint and not context.retrigger_joker then
                add_perma_chips_safe(context.other_card, tonumber(parts[1]) or 12)
            end
            return { xmult = tonumber(parts[2]) or 1.10, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "marche_bc_distaff" then
        local is_cl = (G and G.GAME and G.GAME.blind and G.GAME.blind.boss) or (UmaX.is_last_hand and UmaX.is_last_hand())
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and is_cl and UmaX.has_enhancement(context.other_card, "m_uma_dirt") and type(context.scoring_hand) == "table"
        then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.has_enhancement(c, "m_uma_dirt") then
                    if c == context.other_card then
                        if not context.blueprint and not context.retrigger_joker then UmaX.give_dollars(tonumber(parts[1]) or 1) end
                        return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
                    end
                    break
                end
            end
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.has_enhancement(context.other_card, "m_uma_dirt")
        then
            return { xmult = tonumber(parts[2]) or 1.12, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "phala_orchid_garden" then
        if context.after and UmaX.was_hand_first and UmaX.was_hand_first() and not context.blueprint and not context.retrigger_joker then
            convert_plain_hand_card("m_uma_turf")
        elseif context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff
            and UmaX.is_turf_or_blossom(context.other_card)
        then
            return { chips = tonumber(parts[1]) or 15, colour = G.C.UMAX.AWAKE }
        elseif context.joker_main then
            return { xmult = tonumber(parts[2]) or 1.18, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "samson_monolith" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and (UmaX.has_enhancement(context.other_card, "m_uma_mossy") or UmaX.has_enhancement(context.other_card, "m_stone"))
        then
            return { chips = tonumber(parts[1]) or 15, xmult = tonumber(parts[2]) or 1.12, colour = G.C.UMAX.AWAKE }
        end

    -- 36. First-Hand Specialists (Seiun Sky, Fuji Kiseki, Katsuragi Ace, Speed Symboli, Titleholder)
    elseif etype == "seiun_sky_escape" then
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_first_hand and UmaX.is_first_hand() and type(context.scoring_hand) == "table" and context.other_card == context.scoring_hand[1]
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.joker_main and UmaX.is_first_hand and UmaX.is_first_hand() then
            local dl = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.discards_left)) or 0
            if dl > 0 then
                return { xmult = math.min(tonumber(parts[2]) or 1.40, 1 + dl * (tonumber(parts[1]) or 0.10)), colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "fuji_turf_leader" then
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_first_hand and UmaX.is_first_hand() and type(context.scoring_hand) == "table" and context.other_card == context.scoring_hand[1]
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.joker_main and UmaX.is_first_hand and UmaX.is_first_hand() then
            return { xmult = tonumber(parts[1]) or 1.22, colour = G.C.UMAX.AWAKE }
        elseif context.after and UmaX.was_hand_first and UmaX.was_hand_first() and not context.blueprint and not context.retrigger_joker then
            convert_plain_hand_card("m_uma_turf")
        end

    elseif etype == "katsuragi_ace_sprint" then
        if context.joker_main and UmaX.is_first_hand and UmaX.is_first_hand() then
            local bonus = { xmult = tonumber(parts[1]) or 1.25, colour = G.C.UMAX.AWAKE }
            if UmaX.has_discarded_this_round and UmaX.has_discarded_this_round() then
                local hl = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.hands_left)) or 1
                bonus.chips = math.floor(hl * (tonumber(extra.chips_per) or 20) * 0.5)
                bonus.mult = math.floor(hl * (tonumber(extra.mult_per) or 4) * 0.5)
            end
            return bonus
        end

    elseif etype == "speedsymboli_pioneer" then
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_first_hand and UmaX.is_first_hand() and type(context.scoring_hand) == "table" and #context.scoring_hand >= 4 and context.other_card == context.scoring_hand[1]
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.joker_main and UmaX.is_first_hand and UmaX.is_first_hand() and type(context.scoring_hand) == "table" and #context.scoring_hand >= 4 then
            return { xmult = tonumber(parts[2]) or 1.25, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and (st.round_prob_successes or 0) == 0 and (st.round_prob_fails or 0) == 0 then
                UmaX.give_dollars(tonumber(parts[1]) or 2)
            end
        end

    elseif etype == "titleholder_front_king" then
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_first_hand and UmaX.is_first_hand() and type(context.scoring_hand) == "table" and #context.scoring_hand >= 5 and context.other_card == context.scoring_hand[1]
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.joker_main and UmaX.is_first_hand and UmaX.is_first_hand() and type(context.scoring_hand) == "table" and #context.scoring_hand >= 5 then
            return { xmult = tonumber(parts[2]) or 1.22, colour = G.C.UMAX.AWAKE }
        elseif context.after and UmaX.was_hand_first and UmaX.was_hand_first() and type(context.scoring_hand) == "table" and #context.scoring_hand >= 5
            and not context.blueprint and not context.retrigger_joker
        then
            extra.xmult = math.min(tonumber(extra.max_xmult) or 2.8, math.floor(((tonumber(extra.xmult) or 1.6) + (tonumber(parts[1]) or 0.08)) * 100 + 0.5) / 100)
        end

    -- 37. Manhattan Cafe / Cheval Grand / Palmer / Ruby / Ardan / Genuine / Rose Kingdom
    elseif etype == "cafe_midnight_brew" then
        if context.discard and context.other_card and not context.blueprint and not context.retrigger_joker then
            if UmaX.card_matches_suit(context.other_card, "Spades") or UmaX.card_matches_suit(context.other_card, "Clubs") then
                extra._aw_cafe_c = math.min(90, (tonumber(extra._aw_cafe_c) or 0) + (tonumber(parts[1]) or 6))
            end
        elseif context.joker_main then
            local has_blk = false
            if type(context.scoring_hand) == "table" then
                for _, c in ipairs(context.scoring_hand) do
                    if c and not c.debuff and (UmaX.card_matches_suit(c, "Spades") or UmaX.card_matches_suit(c, "Clubs")) then
                        has_blk = true; break
                    end
                end
            end
            local cc = tonumber(extra._aw_cafe_c) or 0
            if cc > 0 or has_blk then
                return { chips = cc > 0 and cc or nil, xmult = has_blk and (tonumber(parts[2]) or 1.15) or nil, colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "cheval_grand_blue" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.card_matches_suit(context.other_card, "Spades")
        then
            local st = UmaX.ensure_state()
            if st and st.round_warm_discarded and not context.blueprint and not context.retrigger_joker then
                add_perma_chips_safe(context.other_card, tonumber(parts[1]) or 8)
            end
            return { xmult = tonumber(parts[2]) or 1.08, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "palmer_crimson_run" then
        if context.joker_main and type(context.scoring_hand) == "table" and #context.scoring_hand >= 3 then
            local all_r = true
            for _, c in ipairs(context.scoring_hand) do
                if not (UmaX.card_matches_suit(c, "Hearts") or UmaX.card_matches_suit(c, "Diamonds")) then all_r = false; break end
            end
            if all_r then return { xmult = tonumber(parts[1]) or 1.18, colour = G.C.UMAX.AWAKE } end
        end

    elseif etype == "ruby_jewel_sprint" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and context.other_card.is_face and context.other_card:is_face()
            and (UmaX.card_matches_suit(context.other_card, "Hearts") or UmaX.card_matches_suit(context.other_card, "Diamonds"))
        then
            return { xmult = tonumber(parts[2]) or 1.10, colour = G.C.UMAX.AWAKE }
        elseif context.after and type(context.scoring_hand) == "table" and #context.scoring_hand >= 3 and not context.blueprint and not context.retrigger_joker then
            local s0 = UmaX.get_card_primary_suit and UmaX.get_card_primary_suit(context.scoring_hand[1])
            local pure = (s0 ~= nil)
            for i = 2, #context.scoring_hand do
                if UmaX.get_card_primary_suit(context.scoring_hand[i]) ~= s0 then pure = false; break end
            end
            if pure then UmaX.give_dollars(tonumber(parts[1]) or 2) end
        end

    elseif etype == "ardan_crystal_heart" or etype == "genuine_unbroken" or etype == "rosekingdom_glass_rose" then
        if context.destroy_card and not context.blueprint and not context.retrigger_joker then
            local dc = context.destroy_card
            if dc and (dc.glass_trigger or dc.shattered) and UmaX.has_enhancement(dc, "m_glass") then
                local ok_suit = (etype == "genuine_unbroken") or UmaX.card_matches_suit(dc, "Hearts")
                local num, den = (etype == "rosekingdom_glass_rose") and 2 or 1, (etype == "rosekingdom_glass_rose") and 3 or 2
                if ok_suit and SMODS and SMODS.pseudorandom_probability(card, "umax_aw_glass_save", num, den) then
                    dc.glass_trigger = false
                    dc.shattered = false
                    return { remove = false }
                end
            end
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local c = context.other_card
            if etype == "ardan_crystal_heart" and UmaX.card_matches_suit(c, "Hearts") and UmaX.has_enhancement(c, "m_glass") then
                return { xmult = tonumber(parts[2]) or 1.08, colour = G.C.UMAX.AWAKE }
            elseif etype == "genuine_unbroken" and UmaX.card_matches_suit(c, "Hearts") then
                return { xmult = tonumber(parts[2]) or 1.08, colour = G.C.UMAX.AWAKE }
            elseif etype == "rosekingdom_glass_rose" and UmaX.card_matches_suit(c, "Hearts") and (c.seal or UmaX.has_enhancement(c, "m_glass")) then
                if not context.blueprint and not context.retrigger_joker then add_perma_mult_safe(c, tonumber(parts[1]) or 4) end
                return { xmult = tonumber(parts[2]) or 1.10, colour = G.C.UMAX.AWAKE }
            end
        end

    -- 38. Mr. C.B.: Retrigger rightmost copyable Uma + last hand X1.35
    elseif etype == "cb_phantom_sprint" then
        if context.joker_main and UmaX.is_last_hand and UmaX.is_last_hand() then
            return { xmult = tonumber(parts[1]) or 1.35, colour = G.C.UMAX.AWAKE }
        elseif context.retrigger_joker_check and not context.retrigger_joker and context.other_card
            and UmaX.is_last_hand and UmaX.is_last_hand() and G and G.jokers and G.jokers.cards
        then
            local right_u = nil
            for i = #G.jokers.cards, 1, -1 do
                local j = G.jokers.cards[i]
                if j and j ~= card and not j.debuff and UmaX.is_uma_joker(j) and j.config and j.config.center and j.config.center.blueprint_compat then
                    right_u = j; break
                end
            end
            if right_u and context.other_card == right_u and context.other_context and context.other_context.joker_main then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            end
        end

    -- 39. Hishi Akebono: Extra +15 perm Chips on 3+ terrain hand + +1 hand size when holding Stone/Dirt
    elseif etype == "akebono_grand_sumo" then
        if context.after and type(context.scoring_hand) == "table" and #context.scoring_hand >= 3 and not context.blueprint and not context.retrigger_joker then
            for _, c in ipairs(context.scoring_hand) do
                if c and UmaX.is_terrain_enhanced and UmaX.is_terrain_enhanced(c) then
                    extra.chips = (tonumber(extra.chips) or 0) + (tonumber(parts[1]) or 15)
                    break
                end
            end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    if hc and (UmaX.has_enhancement(hc, "m_stone") or UmaX.has_enhancement(hc, "m_uma_dirt")) then
                        local st = UmaX.ensure_state()
                        if st then st.next_round_hand_size_bonus = (st.next_round_hand_size_bonus or 0) + 1 end
                        break
                    end
                end
            end
        end

    -- 40. Taiki Shuttle / Biko Pegasus / Gran Alegria
    elseif etype == "taiki_mile_king" then
        local has_t, has_d = false, false
        if type(context.scoring_hand) == "table" then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if UmaX.is_turf_or_blossom(c) then has_t = true end
                    if UmaX.has_enhancement(c, "m_uma_dirt") then has_d = true end
                end
            end
        end
        if context.repetition and context.cardarea == G.play and has_t and has_d and context.other_card == context.scoring_hand[1] then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff and UmaX.is_enhanced(context.other_card) then
            return { xmult = (has_t and has_d) and (tonumber(parts[1]) or 1.15) or 1.08, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "biko_carrot_ranger" then
        if context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            local g = tonumber(parts[1]) or 8
            local is_str = is_pure_hand_name(context, "Straight,Straight Flush")
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if is_str then add_perma_chips_safe(c, g) end
                    if UmaX.is_turf_or_blossom(c) then add_perma_chips_safe(c, g) end
                end
            end
        end

    elseif etype == "gran_thunder_mile" then
        local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
        local has_t, has_d = false, false
        if type(context.scoring_hand) == "table" then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if UmaX.is_turf_or_blossom(c) then has_t = true end
                    if UmaX.is_dirt_or_mossy(c) then has_d = true end
                end
            end
        end
        local active = (has_t and has_d) or w == "sunshower"
        if context.repetition and context.cardarea == G.play and active and type(context.scoring_hand) == "table"
            and (context.other_card == context.scoring_hand[1] or context.other_card == context.scoring_hand[2])
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.joker_main and active then
            return { xmult = tonumber(parts[1]) or 1.18, colour = G.C.UMAX.AWAKE }
        end

    -- 41. Biwa / Fine / Sirius / Ramonu / Ikuno / Ryan / Kitasan / Shakur / Bright / Dream / Jordan / Yaeno / Crown
    elseif etype == "biwa_perfect_ratio" then
        if context.joker_main and G and G.hand and G.hand.cards then
            local f, n = 0, 0
            for _, hc in ipairs(G.hand.cards) do
                if hc and not hc.debuff then
                    if hc.is_face and hc:is_face() then f = f + 1
                    elseif UmaX.is_number_card(hc) then n = n + 1 end
                end
            end
            if f > 0 and math.abs(f - n) <= 1 then
                return { xmult = tonumber(parts[1]) or 1.30, colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "fine_royal_ramen" then
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
            local id = UmaX.get_card_rank_id(context.other_card)
            if id == 12 or id == 13 then return { xmult = tonumber(parts[1]) or 1.10, colour = G.C.UMAX.AWAKE } end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.hand and G.hand.cards then
                local qk = 0
                for _, hc in ipairs(G.hand.cards) do
                    local id = hc and not hc.debuff and UmaX.get_card_rank_id(hc)
                    if id == 12 or id == 13 then qk = qk + 1 end
                end
                if qk > 0 then UmaX.give_dollars(qk * (tonumber(parts[2]) or 1)) end
            end
        elseif context.ending_shop and not context.blueprint and not context.retrigger_joker then
            if ((G and G.GAME and tonumber(G.GAME.dollars)) or 0) < 15 then local st = UmaX.ensure_state(); if st then st.fine_low_cash_armed = true end end
        end

    elseif etype == "sirius_star_devour" then
        if context.joker_main and type(context.full_hand) == "table" and #context.full_hand == 3 then
            return { xmult = tonumber(parts[1]) or 1.28, colour = G.C.UMAX.AWAKE }
        elseif context.after and type(context.scoring_hand) == "table" and #context.scoring_hand >= 2 and not context.blueprint and not context.retrigger_joker then
            local flen = (type(context.full_hand) == "table") and #context.full_hand or #context.scoring_hand
            if flen == 3 then
                add_perma_chips_safe(context.scoring_hand[1], 10)
                add_perma_chips_safe(context.scoring_hand[2], 10)
            end
        end

    elseif etype == "ramonu_queen_elegance" then
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.get_card_rank_id(context.other_card) == 12
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            if G and G.hand and G.hand.cards and #G.hand.cards > 0 then
                add_perma_chips_safe(G.hand.cards[#G.hand.cards], tonumber(parts[1]) or 20)
            end
        end

    elseif etype == "ikuno_iron_schedule" then
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local used = UmaX.get_round_hands_used and UmaX.get_round_hands_used() or 1
            local left = (G and G.GAME and G.GAME.current_round and tonumber(G.GAME.current_round.hands_left)) or 0
            if used >= 2 and left >= 1 then
                extra.chips = (tonumber(extra.chips) or 0) + (tonumber(parts[1]) or 20)
                UmaX.give_dollars(tonumber(parts[2]) or 2)
            end
        end

    elseif etype == "ryan_iron_pumping" then
        if context.after and not context.blueprint and not context.retrigger_joker then
            if not (UmaX.was_hand_first and UmaX.was_hand_first()) then
                extra._aw_ry_m = math.min(30, (tonumber(extra._aw_ry_m) or 0) + (tonumber(parts[1]) or 2))
            end
        elseif context.joker_main then
            local m = tonumber(extra._aw_ry_m) or 0
            local not_first = not (UmaX.is_first_hand and UmaX.is_first_hand())
            if m > 0 or not_first then
                return { mult = m > 0 and m or nil, xmult = not_first and (tonumber(parts[2]) or 1.20) or nil, colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "kitasan_grand_matsuri" then
        local st = UmaX.ensure_state()
        if context.pre_discard and not context.blueprint and not context.retrigger_joker then
            if st and (tonumber(st.kitasan_beat) or -1) == 0 then extra._aw_kt_next = true end
        elseif context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            if extra._climax_play then
                UmaX.give_dollars(tonumber(parts[1]) or 3)
                if context.scoring_hand[1] then add_perma_chips_safe(context.scoring_hand[1], tonumber(parts[2]) or 15) end
            end
            extra._aw_kt_next = false
        elseif context.joker_main and extra._aw_kt_next then
            return { xmult = tonumber(parts[3]) or 1.28, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "shakur_logic_weave" then
        if context.joker_main and type(context.scoring_hand) == "table" and #context.scoring_hand >= 3 then
            local alts, prev_s = 0, nil
            for _, c in ipairs(context.scoring_hand) do
                local s = c and not c.debuff and UmaX.get_card_primary_suit and UmaX.get_card_primary_suit(c)
                if s and prev_s and s ~= prev_s then alts = alts + 1 end
                prev_s = s
            end
            if alts > 0 then
                return { chips = alts * (tonumber(parts[1]) or 15), xmult = (alts >= 4) and (tonumber(parts[2]) or 1.35) or nil, colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "bright_slow_glow" then
        if context.joker_main and type(context.full_hand) == "table" and #context.full_hand <= 2 then
            local held = (G and G.hand and G.hand.cards) and #G.hand.cards or 0
            return { chips = held * (tonumber(parts[1]) or 12), xmult = tonumber(parts[2]) or 1.25, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "dream_voyage" then
        if context.repetition and context.cardarea == G.play and type(context.scoring_hand) == "table" and context.other_card == context.scoring_hand[1] then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.joker_main then
            return { xmult = tonumber(parts[1]) or 1.22, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "jordan_shop_sprint" then
        if context.setting_blind and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            extra._aw_jd_rr = 0
        elseif context.reroll_shop and not context.blueprint and not context.retrigger_joker then
            extra._aw_jd_rr = (tonumber(extra._aw_jd_rr) or 0) + 1
            extra.chips = (tonumber(extra.chips) or 0) + 10
        elseif context.joker_main then
            local rr = tonumber(extra._aw_jd_rr) or 0
            if rr > 0 then
                return { xmult = math.min(tonumber(parts[2]) or 1.36, 1 + rr * (tonumber(parts[1]) or 0.06)), colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "yaeno_triple_stance" then
        if context.joker_main then
            return { chips = tonumber(parts[1]) or 40, mult = tonumber(parts[2]) or 8, xmult = tonumber(parts[3]) or 1.18, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "crown_royal_vault" then
        if context.selling_card and context.card and context.card ~= card and UmaX.is_uma_joker(context.card)
            and not context.blueprint and not context.retrigger_joker
        then
            local sv = math.floor((tonumber(context.card.sell_cost) or 2) / 2)
            if sv > 0 then extra.mult = (tonumber(extra.mult) or 0) + sv end
        elseif context.joker_main then
            return { xmult = tonumber(parts[2]) or 1.22, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then UmaX.give_dollars(tonumber(parts[1]) or 2) end
        end

    -- 42. Kris S / Duramente / Brian / Messiah / Marvelous / Chrono
    elseif etype == "kriss_jet_black" then
        if context.retrigger_joker_check and not context.retrigger_joker and context.other_card == card
            and G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            and context.other_context and context.other_context.joker_main
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = card }
        elseif context.joker_main and G and G.jokers and G.jokers.cards then
            local extra_cnt = 0
            for _, j in ipairs(G.jokers.cards) do
                local r = j and UmaX.get_effective_top3_ratio and UmaX.get_effective_top3_ratio(j) or nil
                if r and r >= 0.65 and r < 0.75 then extra_cnt = extra_cnt + 1 end
            end
            if extra_cnt > 0 then return { xmult = (tonumber(extra.xmult_per) or 1.08) ^ extra_cnt, colour = G.C.UMAX.AWAKE } end
        end

    elseif etype == "duramente_twin_wings" then
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then extra._aw_dura_burst = true end
        elseif context.joker_main then
            local res = {}
            if extra._aw_dura_burst then res.xmult = tonumber(parts[1]) or 1.28 end
            if G and G.jokers and G.jokers.cards and #G.jokers.cards >= 2 then
                res.chips = 20; res.mult = 6
            end
            if next(res) then res.colour = G.C.UMAX.AWAKE; return res end
        elseif context.after and not context.blueprint and not context.retrigger_joker then
            extra._aw_dura_burst = false
        end

    elseif etype == "brian_shadow_crown" then
        if context.setting_blind and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and (G.GAME.blind.chips or 0) > 0 then
                -- Base already multiplied by 1.5 -> pull back to 1.25 (1.25 / 1.5 = 0.8333)
                G.GAME.blind.chips = math.max(300, math.floor(G.GAME.blind.chips * 0.8333))
                if number_format then G.GAME.blind.chip_text = number_format(G.GAME.blind.chips) end
            end
        elseif context.joker_main and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            return { xmult = tonumber(parts[1]) or 1.22, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "messiah_boss_savior" then
        if context.joker_main and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            return { mult = 2 * (tonumber(extra.debuff_mult) or 10), xmult = tonumber(parts[1]) or 1.30, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then UmaX.give_dollars(tonumber(parts[2]) or 2) end
        end

    elseif etype == "marvelous_sunday_world" then
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and (st.round_prob_successes or 0) == 0 then
                extra.chips = (tonumber(extra.chips) or 0) + (tonumber(parts[1]) or 10)
                extra.mult = (tonumber(extra.mult) or 0) + (tonumber(parts[2]) or 2)
            end
        elseif context.joker_main then
            local st = UmaX.ensure_state()
            if st and (st.round_prob_successes or 0) > 0 then
                return { xmult = tonumber(parts[3]) or 1.20, colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "chrono_genesis_loop" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if (tonumber(extra.pending) or 0) > 0 and not context.blueprint and not context.retrigger_joker then
                add_perma_chips_safe(context.other_card, tonumber(parts[1]) or 12)
            end
        elseif context.joker_main and (tonumber(extra.pending) or 0) <= 0 then
            return { xmult = tonumber(parts[2]) or 1.18, colour = G.C.UMAX.AWAKE }
        end

    -- 43. Straight / Rank / Puzzle Specialists (Calstone, Believe, Durandal, Gimlet, Tapdance, NoReason, LovesOnly, DaringHeart, Royce, Logotype, Victoire, Efforia, Maurice)
    elseif etype == "calstone_light_streak" or etype == "believe_sprint_faith" then
        local chain = count_consec_chain(context.scoring_hand)
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff and chain >= 3 then
            if etype == "calstone_light_streak" then
                return { chips = tonumber(parts[1]) or 12, colour = G.C.UMAX.AWAKE }
            else
                return { xmult = tonumber(parts[2]) or 1.08, colour = G.C.UMAX.AWAKE }
            end
        elseif context.joker_main and etype == "calstone_light_streak" and is_pure_hand_name(context, "Straight,Straight Flush") then
            return { xmult = tonumber(parts[2]) or 1.32, colour = G.C.UMAX.AWAKE }
        elseif context.after and etype == "believe_sprint_faith" and chain >= 3 and UmaX.was_hand_first and UmaX.was_hand_first()
            and not context.blueprint and not context.retrigger_joker
        then
            UmaX.give_dollars(tonumber(parts[1]) or 3)
        end

    elseif etype == "durandal_holy_blade" then
        local has_a, has_2 = false, false
        if type(context.scoring_hand) == "table" then
            for _, c in ipairs(context.scoring_hand) do
                local id = c and not c.debuff and UmaX.get_card_rank_id(c)
                if id == 14 then has_a = true elseif id == 2 then has_2 = true end
            end
        end
        if context.repetition and context.cardarea == G.play and has_a and has_2 and type(context.scoring_hand) == "table" and context.other_card == context.scoring_hand[1] then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local id = UmaX.get_card_rank_id(context.other_card)
            if id and id <= 6 then
                if not context.blueprint and not context.retrigger_joker then add_perma_chips_safe(context.other_card, tonumber(parts[1]) or 8) end
                return { xmult = tonumber(parts[2]) or 1.08, colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "gimlet_smash_fence" then
        if context.joker_main then return { xmult = tonumber(parts[2]) or 1.22, colour = G.C.UMAX.AWAKE } end

    elseif etype == "tapdance_jazz_step" then
        local is_str = is_pure_hand_name(context, "Straight,Straight Flush")
        if context.repetition and context.cardarea == G.play and is_str and type(context.scoring_hand) == "table" and context.other_card == context.scoring_hand[1] then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.joker_main and is_str then
            return { chips = tonumber(parts[1]) or 20, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "noreason_extremes" then
        if context.joker_main and type(context.scoring_hand) == "table" and #context.scoring_hand >= 2 then
            local mn, mx = 99, -1
            for _, c in ipairs(context.scoring_hand) do
                local id = c and not c.debuff and UmaX.get_card_rank_id(c)
                if id then if id < mn then mn = id end; if id > mx then mx = id end end
            end
            if mx - mn >= 8 then return { xmult = 1 + (tonumber(parts[1]) or 0.30), colour = G.C.UMAX.AWAKE }
            elseif mx == mn then return { mult = tonumber(parts[2]) or 8, colour = G.C.UMAX.AWAKE } end
        elseif context.after and type(context.scoring_hand) == "table" and #context.scoring_hand >= 2 and not context.blueprint and not context.retrigger_joker then
            local mn, mx = 99, -1
            for _, c in ipairs(context.scoring_hand) do
                local id = c and not c.debuff and UmaX.get_card_rank_id(c)
                if id then if id < mn then mn = id end; if id > mx then mx = id end end
            end
            if mx == mn then
                for _, c in ipairs(context.scoring_hand) do add_perma_chips_safe(c, tonumber(extra.perma_chips) or 6) end
            end
        end

    elseif etype == "lovesonly_world_love" then
        local ok_h = is_pure_hand_name(context, "Straight,Full House,Flush Five,Flush House,Five of a Kind")
        if context.after and ok_h and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            for _, c in ipairs(context.scoring_hand) do add_perma_chips_safe(c, tonumber(parts[1]) or 6) end
        elseif context.joker_main and ok_h and ((UmaX.ensure_state() and tonumber(UmaX.ensure_state().round_lovesonly_chain)) or 0) >= 2 then
            return { xmult = tonumber(parts[2]) or 1.25, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "daringheart_harmony" then
        if type(context.scoring_hand) == "table" then
            local r, b, r1, b1 = 0, 0, nil, nil
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    if UmaX.card_matches_suit(c, "Hearts") or UmaX.card_matches_suit(c, "Diamonds") then r = r + 1; if not r1 then r1 = c end
                    elseif UmaX.card_matches_suit(c, "Spades") or UmaX.card_matches_suit(c, "Clubs") then b = b + 1; if not b1 then b1 = c end end
                end
            end
            if r >= 2 and r == b then
                if context.joker_main then return { xmult = tonumber(parts[2]) or 1.32, colour = G.C.UMAX.AWAKE }
                elseif context.after and not context.blueprint and not context.retrigger_joker then
                    add_perma_chips_safe(r1, tonumber(parts[1]) or 10)
                    add_perma_chips_safe(b1, tonumber(parts[1]) or 10)
                end
            end
        end

    elseif etype == "royce_bookend_duo" then
        if type(context.scoring_hand) == "table" and #context.scoring_hand >= 3 and #context.scoring_hand <= 5 then
            local c1, c2 = context.scoring_hand[1], context.scoring_hand[#context.scoring_hand]
            local s1, s2 = UmaX.get_card_primary_suit(c1), UmaX.get_card_primary_suit(c2)
            local r1, r2 = UmaX.get_card_rank_id(c1), UmaX.get_card_rank_id(c2)
            local sm = (s1 and s1 == s2)
            local rm = (r1 and r1 == r2)
            if (sm or rm) and context.repetition and context.cardarea == G.play and (context.other_card == c1 or context.other_card == c2) then
                return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
            elseif sm and rm and context.after and not context.blueprint and not context.retrigger_joker then
                add_perma_chips_safe(c1, tonumber(parts[1]) or 12)
                add_perma_chips_safe(c2, tonumber(parts[1]) or 12)
            end
        end

    elseif etype == "logotype_asahi_record" then
        if is_pure_hand_name(context, "Straight,Straight Flush") then
            if context.joker_main then return { xmult = tonumber(parts[1]) or 1.25, colour = G.C.UMAX.AWAKE }
            elseif context.after and not context.blueprint and not context.retrigger_joker then
                local h = G and G.GAME and G.GAME.hands and G.GAME.hands["Straight"]
                if h and (tonumber(extra.str_cnt) or 0) % 2 == 1 then
                    h.level = (tonumber(h.level) or 1) + 1
                    h.chips = (tonumber(h.chips) or 30) + 30
                    h.mult = (tonumber(h.mult) or 4) + 3
                end
            end
        end

    elseif etype == "victoire_dubai_gold" then
        if context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            local seen, cnt = {}, 0
            for _, c in ipairs(context.scoring_hand) do
                local s = c and not c.debuff and UmaX.get_card_primary_suit(c)
                if s and not seen[s] then seen[s] = true; cnt = cnt + 1 end
            end
            local g = tonumber(parts[1]) or 10
            if cnt >= 4 then
                for _, c in ipairs(context.scoring_hand) do add_perma_chips_safe(c, g) end
            elseif cnt == 3 and context.scoring_hand[1] then
                add_perma_chips_safe(context.scoring_hand[1], g)
            end
        end

    elseif etype == "efforia_triple_form" then
        local cnt = tonumber(extra.hand_types_count) or 1
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff and cnt >= 2 then
            return { chips = tonumber(parts[1]) or 15, colour = G.C.UMAX.AWAKE }
        elseif context.joker_main and cnt >= 3 then
            return { xmult = tonumber(parts[3]) or 1.22, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker and cnt >= 3 then
            UmaX.give_dollars(tonumber(parts[2]) or 4)
        end

    elseif etype == "maurice_asian_beast" then
        if type(context.scoring_hand) == "table" and #context.scoring_hand == 5 then
            local seen, uniq = {}, 0
            for _, c in ipairs(context.scoring_hand) do
                local id = c and not c.debuff and UmaX.get_card_rank_id(c)
                if id and not seen[id] then seen[id] = true; uniq = uniq + 1 end
            end
            if uniq == 5 then
                if context.repetition and context.cardarea == G.play and context.other_card == context.scoring_hand[3] then
                    return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
                elseif context.after and not context.blueprint and not context.retrigger_joker then
                    add_perma_chips_safe(context.scoring_hand[1], tonumber(parts[1]) or 10)
                    add_perma_chips_safe(context.scoring_hand[5], tonumber(parts[1]) or 10)
                end
            end
        end

    -- 44. Consumable / Held / Weather / Seal Specialists
    elseif etype == "sweep_witch_brew" or etype == "cesario_oaks_study" or etype == "saintlite_founder_torch" then
        if context.using_consumeable and not context.blueprint and not context.retrigger_joker then
            extra._aw_cm = math.min(36, (tonumber(extra._aw_cm) or 0) + (tonumber(parts[1]) or 2))
        elseif context.joker_main then
            local m = tonumber(extra._aw_cm) or 0
            local xm = (etype == "sweep_witch_brew" or etype == "saintlite_founder_torch") and (tonumber(parts[2]) or 1.20) or nil
            if m > 0 or xm then return { mult = m > 0 and m or nil, xmult = xm, colour = G.C.UMAX.AWAKE } end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if etype == "sweep_witch_brew" and G and G.GAME and G.GAME.blind and G.GAME.blind.boss and UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                UmaX.spawn_consumable("Tarot", nil, nil, "umax_aw_sweep")
            elseif etype == "saintlite_founder_torch" then
                extra.rounds_held = (tonumber(extra.rounds_held) or 0) + 1
            elseif etype == "cesario_oaks_study" and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                UmaX.give_dollars(tonumber(parts[2]) or 2)
            end
        end

    elseif etype == "pandora_gift_box" then
        if context.after and type(context.scoring_hand) == "table" and #context.scoring_hand > 0 and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and (st.round_consumables_used or 0) >= 1 and UmaX.did_hand_beat_blind(context) then
                add_perma_chips_safe(context.scoring_hand[#context.scoring_hand], tonumber(parts[1]) or 10)
            end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                UmaX.spawn_consumable("Tarot", nil, nil, "umax_aw_pandora")
            end
        end

    elseif etype == "espoir_city_flame" then
        if context.joker_main then
            local st = UmaX.ensure_state()
            if st and (st.round_consumables_used or 0) >= 1 then
                return { xmult = tonumber(parts[1]) or 1.18, colour = G.C.UMAX.AWAKE }
            end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                UmaX.spawn_consumable("umax_track", nil, nil, "umax_aw_espoir")
            end
        end

    elseif etype == "sugarlights_ai_boost" then
        if context.joker_main then
            local st = UmaX.ensure_state()
            if st and (st.round_consumables_used or 0) >= 1 then
                return { xmult = tonumber(parts[2]) or 1.22, colour = G.C.UMAX.AWAKE }
            end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local st = UmaX.ensure_state()
            if st and (st.round_consumables_used or 0) >= 1 then UmaX.give_dollars(tonumber(parts[1]) or 2) end
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                UmaX.spawn_consumable("umax_training", nil, nil, "umax_aw_sugar")
            end
        end

    elseif etype == "furioso_iron_hold" then
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
            if (context.other_card.seal or UmaX.is_enhanced(context.other_card)) and not context.blueprint and not context.retrigger_joker then
                add_perma_chips_safe(context.other_card, tonumber(parts[1]) or 8)
            end
        elseif context.joker_main and G and G.hand and G.hand.cards and #G.hand.cards >= 4 then
            return { xmult = tonumber(parts[2]) or 1.18, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "rigantona_composed" then
        if context.joker_main then
            local hn = context.scoring_name or ""
            local held = (G and G.hand and G.hand.cards) and #G.hand.cards or 0
            local res = {}
            if (hn == "High Card" or hn == "Pair" or hn == "Two Pair") and held > 0 then
                res.chips = held * (tonumber(parts[1]) or 10)
            end
            if held >= 5 then res.xmult = tonumber(parts[2]) or 1.25 end
            if next(res) then res.colour = G.C.UMAX.AWAKE; return res end
        end

    elseif etype == "sonon_elastic_charge" then
        if context.repetition and context.cardarea == G.play and (tonumber(extra.charges) or 0) >= 2
            and type(context.scoring_hand) == "table" and context.other_card == context.scoring_hand[1]
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.joker_main and (tonumber(extra.charges) or 0) >= 2 then
            return { xmult = tonumber(parts[1]) or 1.24, colour = G.C.UMAX.AWAKE }
        elseif context.before then
            extra._aw_sn_pre = tonumber(extra.charges) or 0
        elseif context.after and not context.blueprint and not context.retrigger_joker then
            local half = math.floor((tonumber(extra._aw_sn_pre) or 0) / 2)
            if half > (tonumber(extra.charges) or 0) then extra.charges = half end
        end

    elseif etype == "marilyn_velvet_stage" then
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff
            and context.other_card.is_face and context.other_card:is_face()
        then
            local st = UmaX.ensure_state()
            if st and (st.round_consumables_used or 0) >= 1 then
                return { chips = 20, colour = G.C.UMAX.AWAKE }
            else
                return { xmult = tonumber(parts[1]) or 1.10, colour = G.C.UMAX.AWAKE }
            end
        end

    elseif etype == "venus_arc_de_triomphe" then
        if context.joker_main and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            return { xmult = tonumber(parts[1]) or 1.30, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
                UmaX.give_dollars(tonumber(parts[2]) or 3)
                if SMODS and SMODS.add_card and G and G.consumeables then
                    pcall(SMODS.add_card, { set = "Tarot", area = G.consumeables, edition = "e_negative" })
                end
            end
        end

    elseif etype == "zephyr_gale_wing" then
        local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff and w then
            return { chips = 12, colour = G.C.UMAX.AWAKE }
        elseif context.joker_main and (w or is_pure_hand_name(context, "Flush,Straight")) then
            return { xmult = tonumber(parts[1]) or 1.25, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "northflight_sun_queen" then
        local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
        local sunny = (w == "sunny" or w == "heatwave" or w == "sunshower")
        if context.repetition and context.cardarea == G.play and sunny and context.other_card and not context.other_card.debuff
            and UmaX.is_turf_or_blossom(context.other_card) and type(context.scoring_hand) == "table"
        then
            local idx = 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.is_turf_or_blossom(c) then
                    idx = idx + 1
                    if c == context.other_card and idx > (tonumber(extra.max_retrig) or 3) then
                        return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
                    end
                end
            end
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_turf_or_blossom(context.other_card)
        then
            return { xmult = tonumber(parts[1]) or 1.10, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "kiseki_miracle_rain" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_dirt_or_mossy(context.other_card)
        then
            return { chips = tonumber(parts[1]) or 15, colour = G.C.UMAX.AWAKE }
        elseif context.joker_main then
            return { xmult = tonumber(parts[2]) or 1.18, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "glasse_bitter_edge" then
        if context.remove_playing_cards and context.removed and not context.blueprint and not context.retrigger_joker then
            extra._aw_gl_x = math.min(0.40, math.floor(((tonumber(extra._aw_gl_x) or 0) + #context.removed * (tonumber(parts[1]) or 0.05)) * 100 + 0.5) / 100)
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            extra.chips = (tonumber(extra.chips) or 0) + 10
        elseif context.joker_main and (tonumber(extra._aw_gl_x) or 0) > 0 then
            return { xmult = 1 + tonumber(extra._aw_gl_x), colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "meek_happy_seal" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff and context.other_card.seal then
            if not context.blueprint and not context.retrigger_joker then add_perma_chips_safe(context.other_card, tonumber(parts[1]) or 10) end
            return { xmult = tonumber(parts[2]) or 1.10, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    if hc and not hc.seal and UmaX.set_spark_seal and UmaX.random_spark_seal then
                        UmaX.set_spark_seal(hc, UmaX.random_spark_seal("umax_aw_meek"), 1)
                        break
                    end
                end
            end
        end

    elseif etype == "cocon_star_resonance" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and context.other_card.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(context.other_card.seal)
        then
            local st = UmaX.get_spark_star and UmaX.get_spark_star(context.other_card) or 1
            return { xmult = math.floor(((tonumber(parts[1]) or 1.06) ^ st) * 100 + 0.5) / 100, colour = G.C.UMAX.AWAKE }
        elseif context.joker_main and UmaX.has_owned_joker("j_umax_glasse") then
            return { xmult = tonumber(parts[2]) or 1.18, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "bubblegum_spark_pop" or etype == "rulership_sovereign" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and context.other_card.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(context.other_card.seal)
        then
            local xm = (etype == "bubblegum_spark_pop") and (tonumber(parts[2]) or 1.10) or (tonumber(parts[1]) or 1.12)
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and G.playing_cards then
                local want_star = (etype == "rulership_sovereign") and 2 or 1
                for _, pc in ipairs(G.playing_cards) do
                    if pc and pc.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(pc.seal) and UmaX.get_spark_star(pc) == want_star then
                        pc.ability = pc.ability or {}
                        pc.ability.umax_spark_star = want_star + 1
                        break
                    end
                end
            end
        end

    elseif etype == "godolphin_progenitor" then
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local rc = tonumber(extra.round_chips) or 0
            if rc > 0 then extra._aw_gd_c = math.min(120, (tonumber(extra._aw_gd_c) or 0) + math.floor(rc * 0.25)) end
            if G and G.hand and G.hand.cards then
                for _, hc in ipairs(G.hand.cards) do
                    if hc and not hc.seal and UmaX.set_spark_seal then
                        UmaX.set_spark_seal(hc, "umax_white_spark", 1)
                        break
                    end
                end
            end
        elseif context.joker_main then
            local pc = tonumber(extra._aw_gd_c) or 0
            return { chips = pc > 0 and pc or nil, xmult = tonumber(parts[2]) or 1.18, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "epiphaneia_star_echo" then
        if context.repetition and (context.cardarea == G.play or (context.cardarea == G.hand and not context.end_of_round))
            and context.other_card and not context.other_card.debuff
            and context.other_card.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(context.other_card.seal)
            and UmaX.get_spark_star(context.other_card) == 1
        then
            return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and context.other_card.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(context.other_card.seal)
        then
            return { xmult = tonumber(parts[1]) or 1.12, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "darley_progenitor" then
        if context.after and type(context.scoring_hand) == "table" and not context.blueprint and not context.retrigger_joker then
            for _, c in ipairs(context.scoring_hand) do
                if c and c.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(c.seal) and UmaX.get_spark_star(c) == 1 then
                    c.ability = c.ability or {}
                    c.ability.umax_spark_star = 2
                    break
                end
            end
        elseif context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and context.other_card.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(context.other_card.seal)
            and count_deck_spark_colors() >= 3 and type(context.scoring_hand) == "table"
        then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and c.seal and UmaX.is_spark_seal(c.seal) then
                    if c == context.other_card then
                        return { message = localize("k_again_ex"), repetitions = 1, card = context.blueprint_card or card }
                    end
                    break
                end
            end
        elseif context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and context.other_card.seal and UmaX.is_spark_seal and UmaX.is_spark_seal(context.other_card.seal)
            and count_deck_spark_colors() >= 3
        then
            return { xmult = tonumber(parts[1]) or 1.12, colour = G.C.UMAX.AWAKE }
        end

    elseif etype == "haiseiko_people_idol" then
        if context.joker_main and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            return { xmult = tonumber(parts[2]) or 1.24, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss then UmaX.give_dollars(tonumber(parts[1]) or 3) end
        end
    end

    return nil
end

for key, spec in pairs(V5_SPECS) do
    UmaX.wrap_awakening_center(key, function(self, card, context, orig_calc)
        local res = orig_calc and orig_calc(self, card, context) or nil
        if UmaX.is_awakened(card) then
            local bonus = apply_v5_awakened_effect(card, context, spec)
            if bonus then
                res = UmaX.merge_calc_res(res, bonus)
            end
        else
            check_v5_progress(card, context, spec)
        end
        return res
    end)
end

UmaX.apply_awakening_wrappers()
if UmaX.register_post_inject then
    UmaX.register_post_inject("awakening_v5_125", UmaX.apply_awakening_wrappers)
end
