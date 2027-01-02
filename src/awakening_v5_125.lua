-- UmaSeasonExpanded V5: 125 Full-Roster Tactical Awakenings (Slots 40..164 -> 165/165 Total)
-- Covers all remaining 38 base CallMeJoel-UmaJokers (j_uma_*) + 87 expansion jokers (j_umax_*).
-- Strictly primitive persistence, Blueprint/Retrigger safe, two-phase Steamodded post-inject safe.

UmaX = UmaX or {}
UmaX.AWAKENING_DEFS = UmaX.AWAKENING_DEFS or {}

local V5_DEFS = {
    j_uma_helios = { id = "helios", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 4 } },
    j_uma_daiwa = { id = "daiwa", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 4 } },
    j_uma_agnes = { id = "agnes", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 4 } },
    j_uma_turbo = { id = "turbo", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 4 } },
    j_uma_mambo = { id = "mambo", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 4 } },
    j_uma_norn = { id = "norn", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 4 } },
    j_uma_obey = { id = "obey", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 4 } },
    j_uma_fuku = { id = "fuku", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 4 } },
    j_uma_love = { id = "love", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 4 } },
    j_uma_lilac = { id = "lilac", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 4 } },
    j_uma_neo = { id = "neo", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 5 } },
    j_uma_mini = { id = "mini", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 5 } },
    j_uma_maruzensky = { id = "maruzensky", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 5 } },
    j_uma_ebeyan = { id = "ebeyan", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 5 } },
    j_uma_vivlos = { id = "vivlos", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 5 } },
    j_uma_tact = { id = "tact", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 5 } },
    j_uma_opera = { id = "opera", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 5 } },
    j_uma_aruvu = { id = "aruvu", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 5 } },
    j_uma_belno = { id = "belno", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 5 } },
    j_uma_tachyon = { id = "tachyon", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 5 } },
    j_uma_mayano = { id = "mayano", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 6 } },
    j_uma_festa = { id = "festa", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 6 } },
    j_uma_dober = { id = "dober", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 6 } },
    j_uma_orfevre = { id = "orfevre", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 6 } },
    j_uma_rudolf = { id = "rudolf", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 6 } },
    j_uma_g_city = { id = "g_city", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 6 } },
    j_uma_nature = { id = "nature", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 6 } },
    j_uma_air = { id = "air", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 6 } },
    j_uma_feno = { id = "feno", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 6 } },
    j_uma_almond = { id = "almond", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 6 } },
    j_uma_donna = { id = "donna", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 7 } },
    j_uma_casino = { id = "casino", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 7 } },
    j_uma_rickey = { id = "rickey", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 7 } },
    j_uma_desire = { id = "desire", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 7 } },
    j_uma_creek = { id = "creek", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 7 } },
    j_uma_bouquetd = { id = "bouquetd", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 7 } },
    j_uma_transcend = { id = "transcend", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 7 } },
    j_uma_curren = { id = "curren", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 7 } },
    j_umax_nishino = { id = "nishino", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 7 } },
    j_umax_laurel = { id = "laurel", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 7 } },
    j_umax_inari = { id = "inari", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 8 } },
    j_umax_seiun = { id = "seiun", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 8 } },
    j_umax_cafe = { id = "cafe", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 8 } },
    j_umax_cb = { id = "cb", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 8 } },
    j_umax_fuji = { id = "fuji", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 8 } },
    j_umax_bamboo = { id = "bamboo", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 8 } },
    j_umax_akebono = { id = "akebono", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 8 } },
    j_umax_tarumae = { id = "tarumae", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 8 } },
    j_umax_taiki = { id = "taiki", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 8 } },
    j_umax_biko = { id = "biko", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 8 } },
    j_umax_biwa = { id = "biwa", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 9 } },
    j_umax_sweep = { id = "sweep", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 9 } },
    j_umax_fine = { id = "fine", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 9 } },
    j_umax_sirius = { id = "sirius", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 9 } },
    j_umax_ramonu = { id = "ramonu", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 9 } },
    j_umax_katsuragi = { id = "katsuragi", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 9 } },
    j_umax_ikuno = { id = "ikuno", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 9 } },
    j_umax_ryan = { id = "ryan", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 9 } },
    j_umax_ayabe = { id = "ayabe", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 9 } },
    j_umax_kitasan = { id = "kitasan", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 9 } },
    j_umax_shakur = { id = "shakur", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 10 } },
    j_umax_palmer = { id = "palmer", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 10 } },
    j_umax_cheval = { id = "cheval", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 10 } },
    j_umax_bright = { id = "bright", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 10 } },
    j_umax_ardan = { id = "ardan", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 10 } },
    j_umax_dream = { id = "dream", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 10 } },
    j_umax_jordan = { id = "jordan", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 10 } },
    j_umax_yukino = { id = "yukino", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 10 } },
    j_umax_yaeno = { id = "yaeno", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 10 } },
    j_umax_crown = { id = "crown", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 10 } },
    j_umax_kriss = { id = "kriss", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 11 } },
    j_umax_duramente = { id = "duramente", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 11 } },
    j_umax_marvelous = { id = "marvelous", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 11 } },
    j_umax_messiah = { id = "messiah", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 11 } },
    j_umax_ksmiracle = { id = "ksmiracle", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 11 } },
    j_umax_chrono = { id = "chrono", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 11 } },
    j_umax_brian = { id = "brian", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 11 } },
    j_umax_calstone = { id = "calstone", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 11 } },
    j_umax_durandal = { id = "durandal", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 11 } },
    j_umax_gimlet = { id = "gimlet", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 11 } },
    j_umax_tapdance = { id = "tapdance", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 12 } },
    j_umax_noreason = { id = "noreason", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 12 } },
    j_umax_lovesonly = { id = "lovesonly", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 12 } },
    j_umax_cesario = { id = "cesario", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 12 } },
    j_umax_pandora = { id = "pandora", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 12 } },
    j_umax_espoir = { id = "espoir", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 12 } },
    j_umax_furioso = { id = "furioso", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 12 } },
    j_umax_winvar = { id = "winvar", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 12 } },
    j_umax_zephyr = { id = "zephyr", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 12 } },
    j_umax_chitose = { id = "chitose", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 12 } },
    j_umax_blast = { id = "blast", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 13 } },
    j_umax_believe = { id = "believe", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 13 } },
    j_umax_genuine = { id = "genuine", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 13 } },
    j_umax_daringheart = { id = "daringheart", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 13 } },
    j_umax_meek = { id = "meek", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 13 } },
    j_umax_glasse = { id = "glasse", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 13 } },
    j_umax_cocon = { id = "cocon", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 13 } },
    j_umax_rigantona = { id = "rigantona", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 13 } },
    j_umax_sonon = { id = "sonon", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 13 } },
    j_umax_sugarlights = { id = "sugarlights", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 13 } },
    j_umax_saintlite = { id = "saintlite", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 14 } },
    j_umax_speedsymboli = { id = "speedsymboli", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 14 } },
    j_umax_northflight = { id = "northflight", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 14 } },
    j_umax_ruby = { id = "ruby", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 14 } },
    j_umax_royce = { id = "royce", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 14 } },
    j_umax_bubblegum = { id = "bubblegum", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 14 } },
    j_umax_kiseki = { id = "kiseki", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 14 } },
    j_umax_marche = { id = "marche", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 14 } },
    j_umax_logotype = { id = "logotype", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 14 } },
    j_umax_rosekingdom = { id = "rosekingdom", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 14 } },
    j_umax_rulership = { id = "rulership", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 15 } },
    j_umax_phala = { id = "phala", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 15 } },
    j_umax_marilyn = { id = "marilyn", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 15 } },
    j_umax_venus = { id = "venus", base_req = 2, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 15 } },
    j_umax_godolphin = { id = "godolphin", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 15 } },
    j_umax_byerley = { id = "byerley", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 5, y = 15 } },
    j_umax_samson = { id = "samson", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 6, y = 15 } },
    j_umax_gran = { id = "gran", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 7, y = 15 } },
    j_umax_epiphaneia = { id = "epiphaneia", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 8, y = 15 } },
    j_umax_victoire = { id = "victoire", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 9, y = 15 } },
    j_umax_efforia = { id = "efforia", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 0, y = 16 } },
    j_umax_titleholder = { id = "titleholder", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 1, y = 16 } },
    j_umax_haiseiko = { id = "haiseiko", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 2, y = 16 } },
    j_umax_maurice = { id = "maurice", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 3, y = 16 } },
    j_umax_darley = { id = "darley", base_req = 4, awake_atlas = "umax_awakened", awake_pos = { x = 4, y = 16 } },
}

for k, def in pairs(V5_DEFS) do
    UmaX.AWAKENING_DEFS[k] = def
end

local V5_SPECS = {
    j_uma_helios = { ctype = "score_suits_any", carg = "Clubs,Diamonds", etype = "play_suits_bonus", earg = "Clubs,Diamonds,14,1.07" },
    j_uma_daiwa = { ctype = "score_rank", carg = "12", etype = "play_rank_bonus", earg = "12,18,1.12" },
    j_uma_agnes = { ctype = "score_face_n", carg = "2", etype = "retrig_rank", earg = "12,1" },
    j_uma_turbo = { ctype = "win_blind", carg = "1", etype = "main_scale_mult", earg = "3,1.18" },
    j_uma_mambo = { ctype = "use_cons_or_blind", carg = "1", etype = "main_flat_x", earg = "20,5,1.23" },
    j_uma_norn = { ctype = "win_blind", carg = "1", etype = "eor_uma_dollars_and_x", earg = "1,1.2" },
    j_uma_obey = { ctype = "play_hand_n", carg = "4", etype = "play_perma_mult", earg = "1,10" },
    j_uma_fuku = { ctype = "win_blind", carg = "1", etype = "boss_cons_and_x", earg = "1.3,Tarot" },
    j_uma_love = { ctype = "score_suits_any", carg = "Hearts", etype = "play_suits_bonus", earg = "Hearts,11,1.09" },
    j_uma_lilac = { ctype = "score_enh_or_blind", carg = "m_lucky", etype = "play_enh_or_main", earg = "m_lucky,25,1.14,1.18" },
    j_uma_neo = { ctype = "use_cons_or_blind", carg = "1", etype = "main_planet_x", earg = "0.08,1.7" },
    j_uma_mini = { ctype = "play_last_or_blind", carg = "1", etype = "main_clutch_x", earg = "1.23,1.66" },
    j_uma_maruzensky = { ctype = "win_first_or_blind", carg = "1", etype = "first_hand_x_retrig", earg = "1.45,1" },
    j_uma_ebeyan = { ctype = "score_ace_or_dirt", carg = "1", etype = "play_ace_dirt_x", earg = "1.1,15" },
    j_uma_vivlos = { ctype = "win_blind", carg = "1", etype = "main_money_x", earg = "15,0.12,1.6" },
    j_uma_tact = { ctype = "score_enh_or_blind", carg = "m_uma_turf,m_uma_blossom", etype = "play_enh_or_main", earg = "m_uma_turf,m_uma_blossom,15,1.11,1.2" },
    j_uma_opera = { ctype = "win_boss", carg = "1", etype = "boss_x_dollars", earg = "1.41,3" },
    j_uma_aruvu = { ctype = "score_suits_any", carg = "Clubs", etype = "play_suits_bonus", earg = "Clubs,14,1.07" },
    j_uma_belno = { ctype = "win_blind", carg = "1", etype = "main_uma_x", earg = "0.1,1.6" },
    j_uma_tachyon = { ctype = "prob_or_blind", carg = "1", etype = "main_flat_x", earg = "20,7,1.23" },
    j_uma_mayano = { ctype = "discard_or_blind", carg = "1", etype = "main_disc_x", earg = "1.3,20" },
    j_uma_festa = { ctype = "win_boss", carg = "1", etype = "main_flat_x", earg = "20,5,1.27" },
    j_uma_dober = { ctype = "win_blind", carg = "1", etype = "main_flat_x", earg = "25,7,1.16" },
    j_uma_orfevre = { ctype = "win_boss_or_blind", carg = "1", etype = "main_flat_x", earg = "20,5,1.16" },
    j_uma_rudolf = { ctype = "win_boss", carg = "1", etype = "boss_x_dollars", earg = "1.36,2" },
    j_uma_g_city = { ctype = "win_blind", carg = "1", etype = "main_money_x", earg = "20,0.12,1.5" },
    j_uma_nature = { ctype = "win_blind", carg = "1", etype = "main_flat_x", earg = "25,6,1.2" },
    j_uma_air = { ctype = "score_enh_any_or_blind", carg = "1", etype = "play_any_enh_bonus", earg = "15,2,1.06" },
    j_uma_feno = { ctype = "win_blind", carg = "1", etype = "main_uma_x", earg = "0.09,1.55" },
    j_uma_almond = { ctype = "play_hand_n", carg = "5", etype = "main_flat_x", earg = "25,5,1.29" },
    j_uma_donna = { ctype = "win_blind", carg = "1", etype = "main_flat_x", earg = "20,4,1.23" },
    j_uma_casino = { ctype = "win_blind", carg = "1", etype = "main_flat_x", earg = "20,5,1.25" },
    j_uma_rickey = { ctype = "score_enh_or_blind", carg = "m_lucky,m_gold", etype = "play_enh_or_main", earg = "m_lucky,m_gold,20,1.11,1.2" },
    j_uma_desire = { ctype = "win_blind", carg = "1", etype = "main_flat_x", earg = "25,6,1.23" },
    j_uma_creek = { ctype = "win_blind", carg = "1", etype = "main_common_x", earg = "0.11,1.7" },
    j_uma_bouquetd = { ctype = "score_face_n", carg = "2", etype = "play_face_bonus", earg = "15,3,1.07" },
    j_uma_transcend = { ctype = "score_face_n", carg = "2", etype = "play_enh_or_main", earg = "m_glass,20,1.11,1.23" },
    j_uma_curren = { ctype = "score_face_n", carg = "2", etype = "play_face_bonus", earg = "12,2,1.09" },
    j_umax_nishino = { ctype = "score_enh_or_blind", carg = "m_uma_turf,m_uma_blossom", etype = "play_enh_or_main", earg = "m_uma_turf,m_uma_blossom,15,1.1,1.23" },
    j_umax_laurel = { ctype = "score_enh_or_blind", carg = "m_uma_blossom,m_uma_turf", etype = "play_enh_or_main", earg = "m_uma_blossom,m_uma_turf,20,1.12,1.25" },
    j_umax_inari = { ctype = "score_enh_or_blind", carg = "m_uma_dirt,m_uma_mossy", etype = "play_enh_or_main", earg = "m_uma_dirt,m_uma_mossy,20,1.11,1.23" },
    j_umax_seiun = { ctype = "win_first_or_blind", carg = "1", etype = "first_hand_x_retrig", earg = "1.34,1" },
    j_umax_cafe = { ctype = "discard_or_blind", carg = "1", etype = "play_suits_bonus", earg = "Spades,Clubs,11,1.07" },
    j_umax_cb = { ctype = "play_last_or_blind", carg = "1", etype = "main_clutch_x", earg = "1.23,1.69" },
    j_umax_fuji = { ctype = "score_enh_or_blind", carg = "m_uma_turf,m_uma_blossom", etype = "first_hand_x_retrig", earg = "1.29,1" },
    j_umax_bamboo = { ctype = "score_enh_or_blind", carg = "m_uma_dirt,m_stone,m_uma_mossy", etype = "play_enh_or_main", earg = "m_uma_dirt,m_stone,m_uma_mossy,20,1.11,1.2" },
    j_umax_akebono = { ctype = "play_hand_n", carg = "5", etype = "main_flat_x", earg = "35,6,1.23" },
    j_umax_tarumae = { ctype = "score_enh_or_blind", carg = "m_uma_dirt", etype = "play_enh_or_main", earg = "m_uma_dirt,15,1.12,1.23" },
    j_umax_taiki = { ctype = "score_enh_any_or_blind", carg = "1", etype = "play_any_enh_bonus", earg = "15,3,1.07" },
    j_umax_biko = { ctype = "score_enh_or_blind", carg = "m_uma_turf,m_uma_blossom", etype = "play_perma_chips", earg = "7,1.2" },
    j_umax_biwa = { ctype = "score_face_n", carg = "1", etype = "main_flat_x", earg = "30,6,1.2" },
    j_umax_sweep = { ctype = "use_cons_or_blind", carg = "1", etype = "boss_cons_and_x", earg = "1.27,Tarot" },
    j_umax_fine = { ctype = "score_rank", carg = "12,13", etype = "play_rank_bonus", earg = "12,13,15,1.1" },
    j_umax_sirius = { ctype = "play_exact_or_blind", carg = "3", etype = "main_flat_x", earg = "20,5,1.27" },
    j_umax_ramonu = { ctype = "score_rank", carg = "12", etype = "retrig_rank", earg = "12,1" },
    j_umax_katsuragi = { ctype = "win_first_or_blind", carg = "1", etype = "first_hand_x_retrig", earg = "1.31,1" },
    j_umax_ikuno = { ctype = "win_blind", carg = "1", etype = "main_scale_chips", earg = "12,1.23" },
    j_umax_ryan = { ctype = "play_hand_n", carg = "4", etype = "main_scale_mult", earg = "3,1.23" },
    j_umax_ayabe = { ctype = "win_blind", carg = "1", etype = "main_clutch_x", earg = "1.25,1.6" },
    j_umax_kitasan = { ctype = "win_boss_or_blind", carg = "1", etype = "main_flat_x", earg = "25,7,1.23" },
    j_umax_shakur = { ctype = "play_hand_n", carg = "3", etype = "main_flat_x", earg = "30,5,1.23" },
    j_umax_palmer = { ctype = "score_suits_any", carg = "Hearts,Diamonds", etype = "play_suits_bonus", earg = "Hearts,Diamonds,12,1.07" },
    j_umax_cheval = { ctype = "score_suits_any", carg = "Spades", etype = "play_suits_bonus", earg = "Spades,14,1.08" },
    j_umax_bright = { ctype = "play_small_or_blind", carg = "2", etype = "held_bonus_and_x", earg = "10,1.2" },
    j_umax_ardan = { ctype = "score_suits_any", carg = "Hearts", etype = "play_suits_bonus", earg = "Hearts,13,1.08" },
    j_umax_dream = { ctype = "win_blind", carg = "1", etype = "retrig_first_two", earg = "1,1.18" },
    j_umax_jordan = { ctype = "reroll_or_blind", carg = "1", etype = "main_scale_chips", earg = "12,1.23" },
    j_umax_yukino = { ctype = "win_blind", carg = "1", etype = "main_common_x", earg = "0.12,1.65" },
    j_umax_yaeno = { ctype = "win_blind", carg = "1", etype = "main_flat_x", earg = "30,6,1.2" },
    j_umax_crown = { ctype = "win_blind", carg = "1", etype = "main_money_x", earg = "15,0.11,1.6" },
    j_umax_kriss = { ctype = "win_boss_or_blind", carg = "1", etype = "main_flat_x", earg = "20,4,1.16" },
    j_umax_duramente = { ctype = "win_boss_or_blind", carg = "1", etype = "main_flat_x", earg = "25,6,1.18" },
    j_umax_marvelous = { ctype = "prob_or_blind", carg = "1", etype = "main_flat_x", earg = "25,6,1.23" },
    j_umax_messiah = { ctype = "win_boss", carg = "1", etype = "boss_x_dollars", earg = "1.39,2" },
    j_umax_ksmiracle = { ctype = "win_blind", carg = "1", etype = "main_flat_x", earg = "25,5,1.27" },
    j_umax_chrono = { ctype = "prob_or_blind", carg = "1", etype = "main_flat_x", earg = "20,6,1.25" },
    j_umax_brian = { ctype = "win_boss_or_blind", carg = "1", etype = "main_flat_x", earg = "30,7,1.2" },
    j_umax_calstone = { ctype = "play_hand_n", carg = "3", etype = "main_flat_x", earg = "30,6,1.23" },
    j_umax_durandal = { ctype = "score_low_rank", carg = "6", etype = "play_low_bonus", earg = "6,15,1.08" },
    j_umax_gimlet = { ctype = "play_hand_n", carg = "4", etype = "main_scale_mult", earg = "4,1.27" },
    j_umax_tapdance = { ctype = "play_hand_n", carg = "4", etype = "main_flat_x", earg = "25,5,1.27" },
    j_umax_noreason = { ctype = "play_hand_n", carg = "3", etype = "play_perma_chips", earg = "8,1.23" },
    j_umax_lovesonly = { ctype = "play_hand_n", carg = "5", etype = "main_flat_x", earg = "30,6,1.27" },
    j_umax_cesario = { ctype = "use_cons_or_blind", carg = "1", etype = "main_scale_chips", earg = "10,1.18" },
    j_umax_pandora = { ctype = "use_cons_or_blind", carg = "1", etype = "play_perma_chips", earg = "7,1.2" },
    j_umax_espoir = { ctype = "use_cons_or_blind", carg = "1", etype = "boss_cons_and_x", earg = "1.3,umax_track" },
    j_umax_furioso = { ctype = "win_blind", carg = "1", etype = "held_bonus_and_x", earg = "12,1.25" },
    j_umax_winvar = { ctype = "use_cons_or_blind", carg = "1", etype = "boss_cons_and_x", earg = "1.32,Tarot" },
    j_umax_zephyr = { ctype = "weather_or_blind", carg = "1", etype = "main_flat_x", earg = "30,6,1.25" },
    j_umax_chitose = { ctype = "score_enh_or_blind", carg = "m_uma_blossom,m_uma_turf", etype = "play_enh_or_main", earg = "m_uma_blossom,m_uma_turf,20,1.11,1.25" },
    j_umax_blast = { ctype = "score_enh_or_blind", carg = "m_uma_dirt,m_uma_mossy", etype = "play_enh_or_main", earg = "m_uma_dirt,m_uma_mossy,20,1.11,1.25" },
    j_umax_believe = { ctype = "play_hand_n", carg = "4", etype = "main_flat_x", earg = "35,7,1.27" },
    j_umax_genuine = { ctype = "score_suits_any", carg = "Hearts", etype = "play_suits_bonus", earg = "Hearts,15,1.09" },
    j_umax_daringheart = { ctype = "play_hand_n", carg = "4", etype = "main_flat_x", earg = "35,7,1.25" },
    j_umax_meek = { ctype = "score_seal_or_blind", carg = "1", etype = "play_seal_or_main", earg = "20,1.1,1.23" },
    j_umax_glasse = { ctype = "win_blind", carg = "1", etype = "main_scale_chips", earg = "18,1.25" },
    j_umax_cocon = { ctype = "score_seal_or_blind", carg = "1", etype = "play_seal_or_main", earg = "20,1.11,1.23" },
    j_umax_rigantona = { ctype = "play_small_or_blind", carg = "2", etype = "held_bonus_and_x", earg = "11,1.25" },
    j_umax_sonon = { ctype = "discard_or_blind", carg = "1", etype = "first_hand_x_retrig", earg = "1.29,1" },
    j_umax_sugarlights = { ctype = "use_cons_or_blind", carg = "1", etype = "boss_cons_and_x", earg = "1.27,umax_training" },
    j_umax_saintlite = { ctype = "use_cons_or_blind", carg = "1", etype = "main_scale_chips", earg = "10,1.18" },
    j_umax_speedsymboli = { ctype = "win_first_or_blind", carg = "1", etype = "first_hand_x_retrig", earg = "1.31,1" },
    j_umax_northflight = { ctype = "weather_or_blind", carg = "1", etype = "play_enh_or_main", earg = "m_uma_turf,m_uma_blossom,20,1.12,1.27" },
    j_umax_ruby = { ctype = "score_suits_any", carg = "Hearts,Diamonds", etype = "play_suits_bonus", earg = "Hearts,Diamonds,14,1.09" },
    j_umax_royce = { ctype = "play_hand_n", carg = "3", etype = "main_flat_x", earg = "30,6,1.27" },
    j_umax_bubblegum = { ctype = "score_seal_or_blind", carg = "1", etype = "play_seal_or_main", earg = "25,1.11,1.25" },
    j_umax_kiseki = { ctype = "weather_or_blind", carg = "1", etype = "play_enh_or_main", earg = "m_uma_dirt,m_uma_mossy,20,1.12,1.27" },
    j_umax_marche = { ctype = "score_enh_or_blind", carg = "m_uma_dirt", etype = "play_enh_or_main", earg = "m_uma_dirt,20,1.14,1.27" },
    j_umax_logotype = { ctype = "play_hand_n", carg = "5", etype = "main_flat_x", earg = "35,7,1.29" },
    j_umax_rosekingdom = { ctype = "score_suits_any", carg = "Hearts", etype = "play_suits_bonus", earg = "Hearts,16,1.09" },
    j_umax_rulership = { ctype = "score_seal_or_blind", carg = "1", etype = "play_seal_or_main", earg = "20,1.12,1.25" },
    j_umax_phala = { ctype = "score_enh_or_blind", carg = "m_uma_blossom,m_uma_turf", etype = "held_bonus_and_x", earg = "12,1.25" },
    j_umax_marilyn = { ctype = "use_cons_or_blind", carg = "1", etype = "play_face_bonus", earg = "15,3,1.09" },
    j_umax_venus = { ctype = "win_boss", carg = "1", etype = "boss_x_dollars", earg = "1.44,3" },
    j_umax_godolphin = { ctype = "win_blind", carg = "1", etype = "held_bonus_and_x", earg = "15,1.27" },
    j_umax_byerley = { ctype = "win_blind", carg = "1", etype = "main_uma_x", earg = "0.11,1.7" },
    j_umax_samson = { ctype = "score_enh_or_blind", carg = "m_uma_mossy,m_stone", etype = "play_enh_or_main", earg = "m_uma_mossy,m_stone,25,1.14,1.3" },
    j_umax_gran = { ctype = "weather_or_blind", carg = "1", etype = "retrig_first_two", earg = "1,1.24" },
    j_umax_epiphaneia = { ctype = "score_seal_or_blind", carg = "1", etype = "play_seal_or_main", earg = "25,1.12,1.29" },
    j_umax_victoire = { ctype = "play_hand_n", carg = "4", etype = "play_perma_chips", earg = "10,1.29" },
    j_umax_efforia = { ctype = "win_blind", carg = "1", etype = "main_flat_x", earg = "30,7,1.29" },
    j_umax_titleholder = { ctype = "win_first_or_blind", carg = "1", etype = "first_hand_x_retrig", earg = "1.38,1" },
    j_umax_haiseiko = { ctype = "use_cons_or_blind", carg = "1", etype = "boss_x_dollars", earg = "1.41,4" },
    j_umax_maurice = { ctype = "play_hand_n", carg = "5", etype = "retrig_first_two", earg = "1,1.3" },
    j_umax_darley = { ctype = "score_seal_or_blind", carg = "1", etype = "play_seal_or_main", earg = "25,1.12,1.34" },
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

local function check_v5_progress(card, context, spec)
    if not (card and context and spec) then return end
    if context.blueprint or context.retrigger_joker then return end
    if type(card.ability) ~= "table" then return end
    if type(card.ability.extra) ~= "table" then card.ability.extra = {} end
    local extra = card.ability.extra
    local cur_round = (G and G.GAME and tonumber(G.GAME.round)) or 0
    local cur_ante = (G and G.GAME and G.GAME.round_resets and tonumber(G.GAME.round_resets.ante)) or 1
    if cur_round > 0 and extra._v5_prog_round == cur_round then return end

    local function adv(amt)
        extra._v5_prog_round = cur_round
        UmaX.advance_awakening(card, amt or 1)
    end

    local ctype = spec.ctype
    local carg = spec.carg

    if ctype == "score_suits_any" then
        if context.after and type(context.scoring_hand) == "table" then
            local suits = split_csv(carg)
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and card_matches_any_suit(c, suits) then
                    adv(1)
                    return
                end
            end
        end
    elseif ctype == "score_rank" then
        if context.after and type(context.scoring_hand) == "table" then
            local ranks = split_csv(carg)
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and card_matches_any_rank(c, ranks) then
                    adv(1)
                    return
                end
            end
        end
    elseif ctype == "score_face_n" then
        if context.after and type(context.scoring_hand) == "table" then
            local need = tonumber(carg) or 1
            local cnt = 0
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and c.is_face and c:is_face() then cnt = cnt + 1 end
            end
            if cnt >= need then adv(1) end
        end
    elseif ctype == "score_low_rank" then
        if context.after and type(context.scoring_hand) == "table" then
            local mx = tonumber(carg) or 6
            for _, c in ipairs(context.scoring_hand) do
                local id = c and not c.debuff and UmaX.get_card_rank_id and UmaX.get_card_rank_id(c) or nil
                if id and id <= mx then
                    adv(1)
                    return
                end
            end
        end
    elseif ctype == "score_ace_or_dirt" then
        if context.after and type(context.scoring_hand) == "table" then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff then
                    local id = UmaX.get_card_rank_id and UmaX.get_card_rank_id(c) or nil
                    if id == 14 or (UmaX.has_enhancement and UmaX.has_enhancement(c, "m_uma_dirt")) then
                        adv(1)
                        return
                    end
                end
            end
        end
    elseif ctype == "play_hand_n" then
        if context.after and type(context.scoring_hand) == "table" then
            if #context.scoring_hand >= (tonumber(carg) or 4) then
                adv(1)
            end
        end
    elseif ctype == "play_exact_or_blind" then
        if context.after and type(context.scoring_hand) == "table" and #context.scoring_hand == (tonumber(carg) or 3) then
            adv(1)
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "play_small_or_blind" then
        if context.after and type(context.scoring_hand) == "table" and #context.scoring_hand >= 1 and #context.scoring_hand <= (tonumber(carg) or 2) then
            adv(1)
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "win_blind" then
        if UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "win_boss" then
        if UmaX.is_end_of_round_main(context) and G and G.GAME and G.GAME.blind and G.GAME.blind.boss then
            adv(1)
        end
    elseif ctype == "win_boss_or_blind" then
        if UmaX.is_end_of_round_main(context) then
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            adv((is_boss and cur_ante >= 2) and 2 or 1)
        end
    elseif ctype == "win_first_or_blind" then
        if UmaX.is_end_of_round_main(context) then
            local used = UmaX.get_round_hands_used and UmaX.get_round_hands_used() or 99
            adv((used == 1 and cur_ante >= 2) and 2 or 1)
        end
    elseif ctype == "play_last_or_blind" then
        if context.after and UmaX.is_last_hand and UmaX.is_last_hand() then
            adv(1)
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "use_cons_or_blind" then
        if context.using_consumeable then
            adv(1)
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "score_enh_or_blind" then
        if context.after and type(context.scoring_hand) == "table" then
            local enhs = split_csv(carg)
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and card_matches_any_enh(c, enhs) then
                    adv(1)
                    return
                end
            end
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "score_enh_any_or_blind" then
        if context.after and type(context.scoring_hand) == "table" then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and UmaX.is_enhanced and UmaX.is_enhanced(c) then
                    adv(1)
                    return
                end
            end
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "score_seal_or_blind" then
        if context.after and type(context.scoring_hand) == "table" then
            for _, c in ipairs(context.scoring_hand) do
                if c and not c.debuff and c.seal then
                    adv(1)
                    return
                end
            end
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "discard_or_blind" then
        if context.pre_discard then
            adv(1)
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "reroll_or_blind" then
        if context.reroll_shop then
            adv(1)
        elseif UmaX.is_end_of_round_main(context) then
            adv(1)
        end
    elseif ctype == "prob_or_blind" then
        if UmaX.is_end_of_round_main(context) then
            local st = UmaX.ensure_state()
            local probs = st and ((st.round_prob_successes or 0) + (st.round_prob_fails or 0)) or 0
            adv((probs > 0 and cur_ante >= 2) and 2 or 1)
        end
    elseif ctype == "weather_or_blind" then
        if UmaX.is_end_of_round_main(context) then
            local w = UmaX.get_active_weather and UmaX.get_active_weather() or nil
            adv((w and cur_ante >= 2) and 2 or 1)
        end
    end
end

local function apply_v5_awakened_effect(card, context, spec)
    if not (card and context and spec) then return nil end
    local etype = spec.etype
    local parts = split_csv(spec.earg)
    local extra = card.ability and card.ability.extra
    if type(extra) ~= "table" then
        card.ability = card.ability or {}
        card.ability.extra = {}
        extra = card.ability.extra
    end

    if etype == "play_suits_bonus" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local n = #parts
            local xm = tonumber(parts[n]) or 1.15
            local ch = tonumber(parts[n - 1]) or 20
            local suits = {}
            for i = 1, n - 2 do suits[#suits + 1] = parts[i] end
            if card_matches_any_suit(context.other_card, suits) then
                return { chips = ch, xmult = xm, colour = G.C.UMAX.AWAKE }
            end
        end
    elseif etype == "play_rank_bonus" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local n = #parts
            local xm = tonumber(parts[n]) or 1.2
            local ch = tonumber(parts[n - 1]) or 25
            local ranks = {}
            for i = 1, n - 2 do ranks[#ranks + 1] = parts[i] end
            if card_matches_any_rank(context.other_card, ranks) then
                return { chips = ch, xmult = xm, colour = G.C.UMAX.AWAKE }
            end
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if UmaX.get_card_key(card) == "j_umax_fine" then
                UmaX.give_dollars(2)
            end
        end
    elseif etype == "play_face_bonus" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if context.other_card.is_face and context.other_card:is_face() then
                return {
                    chips = tonumber(parts[1]) or 20,
                    mult = tonumber(parts[2]) or 4,
                    xmult = tonumber(parts[3]) or 1.15,
                    colour = G.C.UMAX.AWAKE,
                }
            end
        end
    elseif etype == "play_low_bonus" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local id = UmaX.get_card_rank_id and UmaX.get_card_rank_id(context.other_card) or nil
            if id and id <= (tonumber(parts[1]) or 6) then
                return { chips = tonumber(parts[2]) or 25, xmult = tonumber(parts[3]) or 1.15, colour = G.C.UMAX.AWAKE }
            end
        end
    elseif etype == "play_ace_dirt_x" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local id = UmaX.get_card_rank_id and UmaX.get_card_rank_id(context.other_card) or nil
            if id == 14 or (UmaX.has_enhancement and UmaX.has_enhancement(context.other_card, "m_uma_dirt")) then
                return { xmult = tonumber(parts[1]) or 1.18, chips = tonumber(parts[2]) or 25, colour = G.C.UMAX.AWAKE }
            end
        end
    elseif etype == "retrig_rank" then
        local target_r = tonumber(parts[1]) or 12
        local reps = tonumber(parts[2]) or 1
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            local id = UmaX.get_card_rank_id and UmaX.get_card_rank_id(context.other_card) or nil
            if id == target_r then
                return { message = localize("k_again_ex"), repetitions = reps, card = context.blueprint_card or card }
            end
        elseif context.joker_main and UmaX.get_card_key(card) == "j_umax_ramonu" then
            return { xmult = 1.5, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "retrig_first_two" then
        local reps = tonumber(parts[1]) or 1
        local xm = tonumber(parts[2]) or 1.5
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and type(context.scoring_hand) == "table"
        then
            if context.other_card == context.scoring_hand[1] or context.other_card == context.scoring_hand[2] then
                return { message = localize("k_again_ex"), repetitions = reps, card = context.blueprint_card or card }
            end
        elseif context.joker_main then
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "first_hand_x_retrig" then
        local xm = tonumber(parts[1]) or 1.7
        local reps = tonumber(parts[2]) or 1
        if context.repetition and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and UmaX.is_first_hand and UmaX.is_first_hand() and type(context.scoring_hand) == "table"
            and context.other_card == context.scoring_hand[1]
        then
            return { message = localize("k_again_ex"), repetitions = reps, card = context.blueprint_card or card }
        elseif context.joker_main and UmaX.is_first_hand and UmaX.is_first_hand() then
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "main_flat_x" then
        if context.joker_main then
            return {
                chips = tonumber(parts[1]) or 50,
                mult = tonumber(parts[2]) or 12,
                xmult = tonumber(parts[3]) or 1.5,
                colour = G.C.UMAX.AWAKE,
            }
        end
    elseif etype == "main_scale_mult" then
        local gain = tonumber(parts[1]) or 6
        local xm = tonumber(parts[2]) or 1.45
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            extra.umax_v5_mult = math.min(120, (tonumber(extra.umax_v5_mult) or 0) + gain)
        elseif context.joker_main then
            local m = (tonumber(extra.umax_v5_mult) or 0) + gain
            return { mult = m, xmult = xm, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "main_scale_chips" then
        local gain = tonumber(parts[1]) or 25
        local xm = tonumber(parts[2]) or 1.45
        if UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            extra.umax_v5_chips = math.min(400, (tonumber(extra.umax_v5_chips) or 0) + gain)
        elseif context.joker_main then
            local ch = (tonumber(extra.umax_v5_chips) or 0) + gain
            return { chips = ch, xmult = xm, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "eor_uma_dollars_and_x" then
        local per_d = tonumber(parts[1]) or 1
        local xm = tonumber(parts[2]) or 1.35
        if context.joker_main then
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local cnt = 0
            if G and G.jokers and G.jokers.cards then
                for _, j in ipairs(G.jokers.cards) do
                    if j and UmaX.is_uma_joker(j) then cnt = cnt + 1 end
                end
            end
            if cnt > 0 then UmaX.give_dollars(cnt * per_d) end
        end
    elseif etype == "play_perma_mult" then
        local pm = tonumber(parts[1]) or 2
        local ch = tonumber(parts[2]) or 15
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if not context.blueprint and not context.retrigger_joker then
                context.other_card.ability = context.other_card.ability or {}
                context.other_card.ability.perma_mult = (tonumber(context.other_card.ability.perma_mult) or 0) + pm
            end
            return { chips = ch, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "play_perma_chips" then
        local pc = tonumber(parts[1]) or 12
        local xm = tonumber(parts[2]) or 1.45
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff
            and not context.blueprint and not context.retrigger_joker
        then
            context.other_card.ability = context.other_card.ability or {}
            context.other_card.ability.perma_bonus = (tonumber(context.other_card.ability.perma_bonus) or 0) + pc
        elseif context.joker_main then
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "boss_cons_and_x" then
        local xm = tonumber(parts[1]) or 1.55
        local cset = parts[2] or "Tarot"
        if context.joker_main then
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            if G and G.GAME and G.GAME.blind and G.GAME.blind.boss and UmaX.can_spawn_consumable and UmaX.can_spawn_consumable() then
                UmaX.spawn_consumable(cset, nil, nil, "umax_v5_boss_cons")
            end
        end
    elseif etype == "boss_x_dollars" then
        local bxm = tonumber(parts[1]) or 1.7
        local dol = tonumber(parts[2]) or 3
        if context.joker_main then
            local is_boss = G and G.GAME and G.GAME.blind and G.GAME.blind.boss
            return { xmult = is_boss and bxm or math.max(1.35, bxm - 0.3), colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            UmaX.give_dollars(dol)
        end
    elseif etype == "play_enh_or_main" then
        local n = #parts
        local main_x = tonumber(parts[n]) or 1.4
        local card_x = tonumber(parts[n - 1]) or 1.2
        local card_ch = tonumber(parts[n - 2]) or 30
        local enhs = {}
        for i = 1, n - 3 do enhs[#enhs + 1] = parts[i] end
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if card_matches_any_enh(context.other_card, enhs) then
                return { chips = card_ch, xmult = card_x, colour = G.C.UMAX.AWAKE }
            end
        elseif context.joker_main then
            return { xmult = main_x, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            local jk = UmaX.get_card_key(card)
            if jk == "j_uma_rickey" or jk == "j_umax_tarumae" then
                UmaX.give_dollars(2)
            end
        end
    elseif etype == "play_any_enh_bonus" then
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if UmaX.is_enhanced and UmaX.is_enhanced(context.other_card) then
                return {
                    chips = tonumber(parts[1]) or 25,
                    mult = tonumber(parts[2]) or 4,
                    xmult = tonumber(parts[3]) or 1.12,
                    colour = G.C.UMAX.AWAKE,
                }
            end
        end
    elseif etype == "play_seal_or_main" then
        local ch = tonumber(parts[1]) or 35
        local cx = tonumber(parts[2]) or 1.2
        local mx = tonumber(parts[3]) or 1.5
        if context.individual and context.cardarea == G.play and context.other_card and not context.other_card.debuff then
            if context.other_card.seal then
                return { chips = ch, xmult = cx, colour = G.C.UMAX.AWAKE }
            end
        elseif context.joker_main then
            return { xmult = mx, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "main_planet_x" then
        local step = tonumber(parts[1]) or 0.12
        local cap = tonumber(parts[2]) or 2.5
        if context.joker_main and context.scoring_name then
            local h = G and G.GAME and G.GAME.hands and G.GAME.hands[context.scoring_name]
            local lvl = (h and tonumber(h.level)) or 1
            local xm = math.min(cap, 1.2 + lvl * step)
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "main_clutch_x" then
        local base_x = tonumber(parts[1]) or 1.45
        local last_x = tonumber(parts[2]) or 2.2
        if context.joker_main then
            local is_last = UmaX.is_last_hand and UmaX.is_last_hand()
            return { xmult = is_last and last_x or base_x, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "main_money_x" then
        local div = tonumber(parts[1]) or 15
        local step = tonumber(parts[2]) or 0.2
        local cap = tonumber(parts[3]) or 2.2
        if context.joker_main then
            local d = math.max(0, (G and G.GAME and tonumber(G.GAME.dollars)) or 0)
            local xm = math.min(cap, 1.25 + math.floor(d / div) * step)
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        elseif UmaX.is_end_of_round_main(context) and not context.blueprint and not context.retrigger_joker then
            UmaX.give_dollars(2)
        end
    elseif etype == "main_uma_x" then
        local step = tonumber(parts[1]) or 0.18
        local cap = tonumber(parts[2]) or 2.2
        if context.joker_main and G and G.jokers and G.jokers.cards then
            local cnt = 0
            for _, j in ipairs(G.jokers.cards) do
                if j and not j.debuff and UmaX.is_uma_joker(j) then cnt = cnt + 1 end
            end
            local xm = math.min(cap, 1.15 + cnt * step)
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "main_common_x" then
        local step = tonumber(parts[1]) or 0.2
        local cap = tonumber(parts[2]) or 2.3
        if context.joker_main and G and G.jokers and G.jokers.cards then
            local cnt = 0
            for _, j in ipairs(G.jokers.cards) do
                local rar = j and j.config and j.config.center and tonumber(j.config.center.rarity) or 0
                if j and not j.debuff and rar == 1 then cnt = cnt + 1 end
            end
            local xm = math.min(cap, 1.25 + cnt * step)
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "main_disc_x" then
        if context.joker_main then
            return { xmult = tonumber(parts[1]) or 1.55, chips = tonumber(parts[2]) or 35, colour = G.C.UMAX.AWAKE }
        end
    elseif etype == "held_bonus_and_x" then
        local ch = tonumber(parts[1]) or 20
        local xm = tonumber(parts[2]) or 1.5
        if context.individual and context.cardarea == G.hand and not context.end_of_round and context.other_card and not context.other_card.debuff then
            return { chips = ch, colour = G.C.UMAX.AWAKE }
        elseif context.joker_main then
            return { xmult = xm, colour = G.C.UMAX.AWAKE }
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
