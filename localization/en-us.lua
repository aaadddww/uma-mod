return {
    descriptions = {
        Joker = {
            -- ================================================================
            -- 8 Reworked Base WIP Jokers
            -- ================================================================
            j_uma_transcend = {
                name = "Transcend",
                text = {
                    "Each scoring {C:attention}J{}, {C:attention}Q{}, or {C:attention}K{}",
                    "has {C:green}X/52{} chance to",
                    "become a {C:attention}Glass{} card",
                },
            },
            j_uma_bouquetd = {
                name = "Curren Bouquetd'or",
                text = {
                    "{C:attention}Face cards{} {C:green}always{} score",
                    "Other cards {C:red}never{} score",
                },
            },
            j_uma_curren = {
                name = "Curren Chan",
                text = {
                    "Scoring {C:attention}Glass Faces{} give {C:mult}+#1#{} Mult",
                    "Shattered {C:attention}Glass{} gives {X:mult,C:white}+X#2#{} Mult",
                    "and halves stored {C:mult}+Mult{}",
                    "{C:inactive}({C:mult}+#3#{C:inactive} Mult, {X:mult,C:white}X#4#{C:inactive})",
                },
            },
            j_uma_seek = {
                name = "Seeking the Pearl",
                text = {
                    "EOR {C:green}#1#/#2#{} chance for a",
                    "{C:dark_edition}Negative{} {C:attention}Pearl{}; {C:attention}#3#{} forge a",
                    "{C:dark_edition}Negative{} {C:umax_gold}Golden Pearl{}",
                },
            },
            j_uma_donna = {
                name = "Gentildonna",
                text = {
                    "Before play {C:green}#1#/#2#{} chance to",
                    "destroy an Uma with lower",
                    "top-3 rate for {C:money}#3#x{} value & {X:mult,C:white}+X#4#{}",
                    "{C:inactive}(Currently {X:mult,C:white}X#5#{C:inactive} Mult)",
                },
            },
            j_uma_creek = {
                name = "Super Creek",
                text = {
                    "{C:dark_edition}+5{} Joker slots",
                    "Shop Jokers appear only",
                    "as {C:common}Common{} rarity",
                },
            },
            j_uma_bourbon = {
                name = "Mihono Bourbon",
                text = {
                    "Same hands as last round: +1 streak",
                    "{C:money}$#1#{}x streak (cap {C:attention}#2#{}x), {C:chips}+#3#{}",
                    "Every 2 streak spawns a consumable",
                    "{C:inactive}({C:chips}+#4#{C:inactive}, Streak #5#, Prev #6#)",
                },
            },
            j_uma_tamamo = {
                name = "Tamamo Cross",
                text = {
                    "Failed hand charges 1 Bolt",
                    "Last hand triggers {X:mult,C:white}X#1#^Bolts{}",
                    "(min 1); win gives {C:chips}+#2#{}/Bolt",
                    "{C:inactive}(#3#={X:mult,C:white}X#4#{C:inactive}, Perma {C:chips}+#5#{C:inactive})",
                },
            },

            -- ================================================================
            -- 13 Existing Expansion Jokers (10 Retained + 3 Reworked)
            -- ================================================================
            j_umax_nishino = {
                name = "Nishino Flower",
                text = {
                    "Each extra scoring Turf/Blossom",
                    "spreads 1 more; 5 scoring Turf/",
                    "Blossom give {X:mult,C:white}X#1#{} Mult",
                },
            },
            j_umax_laurel = {
                name = "Sakura Laurel",
                text = {
                    "Scoring Blossom: {C:chips}+#4#{} & {X:mult,C:white}X#3#{}",
                    "When Blossom scores/breaks,",
                    "{C:green}#1#/#2#{} to bloom 1 held Turf",
                },
            },
            j_umax_falco = {
                name = "Smart Falcon",
                text = {
                    "With {C:attention}#1#+{} scoring Dirt cards,",
                    "each gives extra Dirt ramp",
                    "Mult and {C:money}$#2#{}",
                },
            },
            j_umax_inari = {
                name = "Inari One",
                text = {
                    "Dirt hand turns last plain card",
                    "Dirt; {C:chips}+#1#{} Chips per Dirt in deck",
                    "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)",
                },
            },
            j_umax_amazon = {
                name = "Hishi Amazon",
                text = {
                    "Scoring Mossy gains {C:chips}+#1#{} Chips",
                    "At {C:attention}#2#+{}, each gives {X:mult,C:white}X#3#{} Mult",
                    "EOR turns held Stone to Mossy",
                },
            },
            j_umax_suzuka = {
                name = "Silence Suzuka",
                text = {
                    "1st hand 0 discards: retrigger",
                    "scoring cards {C:attention}#1#{}x; 1st-hand",
                    "clear gives {X:mult,C:white}+X#2#{} Mult",
                    "{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)",
                },
            },
            j_umax_seiun = {
                name = "Seiun Sky",
                text = {
                    "1st hand: {C:chips}+#1#{} & {C:mult}+#2#{} per",
                    "discard left; EOR {C:money}+$#3#{}",
                    "per remaining hand",
                    "{C:inactive}(Discards left: {C:attention}#4#{C:inactive})",
                },
            },
            j_umax_spe = {
                name = "Special Week",
                text = {
                    "Top-level hand gives {C:chips}+#1#{} & {C:mult}+#2#{}",
                    "2+ strictly rising hands clear",
                    "levels that hand up at EOR",
                    "{C:inactive}({C:chips}+#3#{C:inactive} Chips, {C:mult}+#4#{C:inactive} Mult)",
                },
            },
            j_umax_mcqueen = {
                name = "Mejiro McQueen",
                text = {
                    "Mid-hands: each held card of",
                    "{C:attention}dominant suit{} gives {X:mult,C:white}X#1#{} Mult",
                    "Scoring Mossy cards give {C:chips}+#2#{} Chips",
                },
            },
            j_umax_grass = {
                name = "Grass Wonder",
                text = {
                    "Each discard adds 1 Slipstream",
                    "Play uses all for {C:chips}+#1#{} each;",
                    "{C:attention}#2#+{} stacks give {X:mult,C:white}X#3#{} Mult",
                    "{C:inactive}(Slipstream: {C:attention}#4#{C:inactive})",
                },
            },
            j_umax_cafe = {
                name = "Manhattan Cafe",
                text = {
                    "Discard black cards: {C:mult}+#1#{} Mult",
                    "{C:attention}#2#+{} black discards this round:",
                    "2nd+ hand {X:mult,C:white}X#3#{} ({X:mult,C:white}+X#4#{}/extra)",
                    "{C:inactive}({C:mult}+#5#{C:inactive} Mult, Discards: {C:attention}#6#{C:inactive})",
                },
            },
            j_umax_taishin = {
                name = "Narita Taishin",
                text = {
                    "Last hand under {C:attention}#1#%{} of Blind:",
                    "retrigger scoring cards and",
                    "left adjacent Uma {C:attention}#2#{}x",
                },
            },
            j_umax_cb = {
                name = "Mr. C.B.",
                text = {
                    "If 1st hand under {C:attention}#1#%{} of Blind,",
                    "last hand gives {X:mult,C:white}X#2#{} Mult and",
                    "retriggers leftmost copyable Uma",
                    "{C:inactive}(Status: #3#)",
                },
            },

            -- ================================================================
            -- 66 New V2 Jokers (P1 - P8)
            -- ================================================================
            j_umax_fuji = {
                name = "Fuji Kiseki",
                text = {
                    "1st hand w/ Turf: {C:chips}+#1#{} Chips",
                    "(else {C:chips}+#2#{}); plain hand turns",
                    "leftmost scoring card Turf",
                },
            },
            j_umax_bamboo = {
                name = "Bamboo Memory",
                text = {
                    "Scoring Dirt/Stone gives {C:mult}+#1#{}",
                    "Scoring both Dirt and Stone",
                    "together adds {C:chips}+#2#{} Chips",
                },
            },
            j_umax_akebono = {
                name = "Hishi Akebono",
                text = {
                    "5 scoring cards with terrain:",
                    "{C:chips}+#1#{} Chips; held Stone at EOR",
                    "grants +1 hand size next round",
                    "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)",
                },
            },
            j_umax_acute = {
                name = "Wonder Acute",
                text = {
                    "Held Dirt cards give {C:mult}+#1#{} Mult",
                    "Every 2 discards turns next",
                    "drawn plain card into Dirt",
                },
            },
            j_umax_tarumae = {
                name = "Hokko Tarumae",
                text = {
                    "Earn {C:money}$#2#{} per {C:attention}#1#{} Dirt triggers",
                    "this round; 3+ Dirt suits",
                    "scored spawns 1 Tarot card",
                    "{C:inactive}(Dirt triggers: {C:attention}#3#{C:inactive})",
                },
            },
            j_umax_taiki = {
                name = "Taiki Shuttle",
                text = {
                    "When Turf/Blossom & Dirt score,",
                    "Dirt also spreads Turf and",
                    "Turf/Blossom boosts Dirt ramp",
                },
            },
            j_umax_biko = {
                name = "Biko Pegasus",
                text = {
                    "Each spread/bloom gives scoring",
                    "cards {C:chips}+#1#{} Chips; Turf/Blossom",
                    "Straight adds +1 extra spread",
                    "{C:inactive}(#2#x, {C:chips}+#3#{C:inactive} Chips/card)",
                },
            },
            j_umax_condor = {
                name = "El Condor Pasa",
                text = {
                    "Turf+Dirt or Blossom+Mossy:",
                    "{X:mult,C:white}+X#1#{} Mult per card of the",
                    "smaller terrain group in deck",
                    "{C:inactive}({X:mult,C:white}X#2#{C:inactive} TB #3# / DM #4#)",
                },
            },
            j_umax_kawakami = {
                name = "Kawakami Princess",
                text = {
                    "{C:mult}+#1#{} Mult if Face card scores",
                    "Each scoring Face has {C:green}#2#/#3#{}",
                    "to smash 1 plain number card",
                },
            },
            j_umax_kinghalo = {
                name = "King Halo",
                text = {
                    "Scoring Kings give {C:chips}+#1#{} Chips",
                    "If a Queen is held, all scoring",
                    "Face cards give {C:mult}+#2#{} Mult",
                },
            },
            j_umax_machan = {
                name = "Aston Machan",
                text = {
                    "First time each rank is destroyed",
                    "permanently gain {C:chips}+#1#{} & {C:mult}+#2#{}",
                    "{C:inactive}({C:chips}+#3#{C:inactive}, {C:mult}+#4#{C:inactive}, #5# ranks)",
                },
            },
            j_umax_biwa = {
                name = "Biwa Hayahide",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "If held Face & Number counts",
                    "match on play: 2x & draw 1",
                },
            },
            j_umax_sweep = {
                name = "Sweep Tosho",
                text = {
                    "Glass scoring or card destroy:",
                    "{C:green}#1#/#2#{} chance to spawn Tarot",
                    "Tarot on Face gives {C:money}+$#3#{}",
                },
            },
            j_umax_fine = {
                name = "Fine Motion",
                text = {
                    "EOR {C:money}+$#1#{} per held Q/K",
                    "Leave shop under $5: next round",
                    "scoring Q/K give {X:mult,C:white}X#2#{} Mult",
                    "{C:inactive}(Next Boost: #3#)",
                },
            },
            j_umax_sirius = {
                name = "Sirius Symboli",
                text = {
                    "Exactly 3 cards played: {X:mult,C:white}X#1#{}",
                    "Splits rightmost card's Chips",
                    "onto left two & destroys it",
                },
            },
            j_umax_ramonu = {
                name = "Mejiro Ramonu",
                text = {
                    "Shattered Glass returns to hand",
                    "as plain Heart Q (counts break)",
                    "Scoring Queens give {X:mult,C:white}X#1#{} Mult",
                },
            },
            j_umax_ines = {
                name = "Ines Fujin",
                text = {
                    "1st hand: {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                    "Landing 1st hand in 50%-99%",
                    "of Blind pays {C:money}$#3#{}",
                },
            },
            j_umax_katsuragi = {
                name = "Katsuragi Ace",
                text = {
                    "1st hand: {C:chips}+#1#{} & {C:mult}+#2#{} per",
                    "hand remaining (halved if",
                    "discarded this round)",
                },
            },
            j_umax_ticket = {
                name = "Winning Ticket",
                text = {
                    "Each discard: {C:mult}+#1#{} Mult this round",
                    "Playing at 0 discards left",
                    "gives {C:chips}+#2#{} Chips",
                    "{C:inactive}(Round Mult: {C:mult}+#3#{C:inactive})",
                },
            },
            j_umax_ikuno = {
                name = "Ikuno Dictus",
                text = {
                    "Clearing neither on 1st nor",
                    "last hand gives permanent",
                    "{C:chips}+#1#{} Chips and {C:money}$#2#{}",
                    "{C:inactive}(Currently {C:chips}+#3#{C:inactive} Chips)",
                },
            },
            j_umax_ryan = {
                name = "Mejiro Ryan",
                text = {
                    "Failed hand (4+ scoring): {C:mult}+#1#{}",
                    "Each extra hand this round",
                    "boosts Mult by +#2#%",
                    "{C:inactive}(Base {C:mult}+#3#{C:inactive} Mult)",
                },
            },
            j_umax_ayabe = {
                name = "Admire Vega",
                text = {
                    "2nd+ hand matching prev count:",
                    "{X:mult,C:white}X#1#{} Mult; on last hand",
                    "upgrades to {X:mult,C:white}X#2#{} Mult",
                    "{C:inactive}(Previous count: #3#)",
                },
            },
            j_umax_rice = {
                name = "Rice Shower",
                text = {
                    "Last hand or Boss cuts target",
                    "by {C:attention}#1#%{} & cards give {X:mult,C:white}X#2#{}",
                    "1-shot non-Boss debuffs next",
                },
            },
            j_umax_kitasan = {
                name = "Kitasan Black",
                text = {
                    "{X:mult,C:white}X#1#{} Mult; play/disc +1 beat",
                    "3rd Play: retrigger & {X:mult,C:white}X#2#{}",
                    "3rd Discard: consumable & {C:money}+$#3#{}",
                    "{C:inactive}(Beat: {C:attention}#4#/3{C:inactive})",
                },
            },
            j_umax_shakur = {
                name = "Air Shakur",
                text = {
                    "3+ scoring cards with strictly",
                    "alternating adjacent suits",
                    "give {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                },
            },
            j_umax_miracle = {
                name = "Hishi Miracle",
                text = {
                    "1st hand/round with Lucky or",
                    "Two Pair gives {C:mult}+#1#{} Mult",
                    "Missed Lucky trigger pays {C:money}$#2#{}",
                },
            },
            j_umax_palmer = {
                name = "Mejiro Palmer",
                text = {
                    "Scoring Hearts/Diamonds: {C:chips}+#1#{}",
                    "Pure single-suit Flush converts",
                    "1 off-suit card at round end",
                },
            },
            j_umax_cheval = {
                name = "Cheval Grand",
                text = {
                    "Scoring Spades give {C:mult}+#1#{} Mult",
                    "If Hearts/Diamonds discarded",
                    "this round, also {C:chips}+#2#{} Chips",
                },
            },
            j_umax_verxina = {
                name = "Verxina",
                text = {
                    "Playing your 2nd most played",
                    "poker hand grants",
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                },
            },
            j_umax_bright = {
                name = "Mejiro Bright",
                text = {
                    "Playing 1-2 cards adds 2x Chips",
                    "of leftmost & rightmost held",
                    "and permanently gains {C:chips}+#1#{}",
                    "{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)",
                },
            },
            j_umax_diamond = {
                name = "Satono Diamond",
                text = {
                    "Modified Diamonds give {X:mult,C:white}X#1#{}",
                    "Ending round on a multiple",
                    "of $10 spawns Star or Magician",
                },
            },
            j_umax_ardan = {
                name = "Mejiro Ardan",
                text = {
                    "Scoring Hearts: {C:chips}+#4#{} & {X:mult,C:white}X#1#{} Mult",
                    "Other Glass cards also give {C:chips}+#4#{}",
                    "Hearts: {C:green}#2#/#3#{} to turn Glass after",
                },
            },
            j_umax_dream = {
                name = "Dream Journey",
                text = {
                    "Deck <= {C:attention}#1#{}: 4-card Flush/Straight",
                    "Hidden hands (incl. Perfect",
                    "Pair) retrigger scoring cards",
                    "{C:inactive}(Deck size: {C:attention}#2#{C:inactive})",
                },
            },
            j_umax_jordan = {
                name = "Tosen Jordan",
                text = {
                    "Each shop reroll gives {C:chips}+#1#{}",
                    "Each reroll this Ante gives",
                    "{C:mult}+#2#{} Mult",
                    "{C:inactive}({C:chips}+#3#{C:inactive}, Ante {C:mult}+#4#{C:inactive} Mult)",
                },
            },
            j_umax_tsuyoshi = {
                name = "Tsurumaru Tsuyoshi",
                text = {
                    "{C:chips}+#1#{} Chips and {C:mult}+#2#{} Mult",
                    "per Uma with historical",
                    "top-3 rate under 60%",
                    "{C:inactive}(Matching: {C:attention}#3#{C:inactive})",
                },
            },
            j_umax_yukino = {
                name = "Yukino Bijin",
                text = {
                    "{C:chips}+#1#{} & {C:mult}+#2#{} per Common Joker",
                    "If all Jokers are Common,",
                    "earn {C:money}+$#3#{} at round end",
                    "{C:inactive}(Commons: {C:attention}#4#{C:inactive})",
                },
            },
            j_umax_yaeno = {
                name = "Yaeno Muteki",
                text = {
                    "Leftmost: {C:chips}+#1#{} / Rightmost: {C:mult}+#2#{}",
                    "Middle: {C:chips}+#3#{} Chips & {C:mult}+#4#{} Mult",
                },
            },
            j_umax_staygold = {
                name = "Stay Gold",
                text = {
                    "Clearing within 100%-120%",
                    "pays {C:money}$#1#{} and permanently",
                    "grants {X:mult,C:white}+X#2#{} Mult",
                    "{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)",
                },
            },
            j_umax_crown = {
                name = "Satono Crown",
                text = {
                    "Chips = 2x total Joker value",
                    "Selling an Uma adds half its",
                    "sell value to Mult",
                    "{C:inactive}({C:chips}+#1#{C:inactive} Chips, {C:mult}+#2#{C:inactive} Mult)",
                },
            },
            j_umax_kriss = {
                name = "Symboli Kris S",
                text = {
                    "{X:mult,C:white}X#1#{} per Uma with 75%+ top-3",
                    "Retriggers once if any",
                    "teammate is debuffed",
                    "{C:inactive}(Matching: {C:attention}#2#{C:inactive})",
                },
            },
            j_umax_duramente = {
                name = "Duramente",
                text = {
                    "Left Uma wins x2 Mult ({C:mult}+#1#{})",
                    "Right Uma races x5 Chips ({C:chips}+#2#{})",
                    "Boss win: {X:mult,C:white}+X#3#{} (first #6#: +1 slot)",
                    "{C:inactive}({X:mult,C:white}X#4#{C:inactive} Slots #5#/#6#)",
                },
            },
            j_umax_windy = {
                name = "Shinko Windy",
                text = {
                    "{C:green}#1#/#2#{} chance for {C:mult}+#3#{} Mult",
                    "on play, otherwise pays {C:money}$#4#{}",
                },
            },
            j_umax_marvelous = {
                name = "Marvelous Sunday",
                text = {
                    "Listed prob hit: {C:chips}+#1#{} & {C:mult}+#2#{}",
                    "0 prob hits in a round pays",
                    "{C:money}$#3#{} at round end",
                    "{C:inactive}({C:chips}+#4#{C:inactive} Chips, {C:mult}+#5#{C:inactive} Mult)",
                },
            },
            j_umax_flash = {
                name = "Eishin Flash",
                text = {
                    "+1 hand size if Blind not skipped",
                    "{C:money}+$#1#{} per +25% over 125%",
                    "(up to #2# tiers)",
                    "{C:inactive}(Awakened: {X:mult,C:white}X#3#{C:inactive})",
                },
            },
            j_umax_messiah = {
                name = "Air Messiah",
                text = {
                    "Boss: {C:chips}+#1#{} & {C:mult}+#2#{} (half else)",
                    "{C:mult}+#3#{} Mult per debuffed card",
                    "or Joker in play",
                },
            },
            j_umax_ksmiracle = {
                name = "K.S. Miracle",
                text = {
                    "Prevents defeat once, cures all",
                    "Joker debuffs, then self-destructs",
                    "giving right Uma {X:mult,C:white}+X#1#{} & +1 trig",
                },
            },
            j_umax_pocket = {
                name = "Jungle Pocket",
                text = {
                    "{X:mult,C:white}X#1#{} Mult on Boss Blind",
                    "Boss win adds {X:mult,C:white}+X#2#{} base Mult",
                    "and spawns a consumable",
                    "{C:inactive}(Base {X:mult,C:white}X#3#{C:inactive})",
                },
            },
            j_umax_chrono = {
                name = "Chrono Genesis",
                text = {
                    "Listed prob numerators +1",
                    "Failed prob gives next scored",
                    "card {X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}(Charges: {C:attention}#2#{C:inactive})",
                },
            },
            j_umax_brian = {
                name = "Narita Brian",
                text = {
                    "Blinds +#1#% Chips; {X:mult,C:white}+X#2#{} per",
                    "Blind won; on Boss retrigger",
                    "all other Umas 1 extra time",
                    "{C:inactive}(Currently {X:mult,C:white}X#3#{C:inactive} Mult)",
                },
            },
            j_umax_ntr = {
                name = "Narita Top Road",
                text = {
                    "Straight hands give {C:chips}+#1#{} & {C:mult}+#2#{}",
                    "and permanently increase",
                    "Straight base Chips by {C:chips}+#3#{}",
                },
            },
            j_umax_robroy = {
                name = "Zenno Rob Roy",
                text = {
                    "Odd ranks {C:chips}+#1#{}, even {C:mult}+#2#{} Mult",
                    "Triggers twice if hand is",
                    "all-odd or all-even",
                },
            },
            j_umax_calstone = {
                name = "Calstone Light O",
                text = {
                    "3+ scoring cards with strictly",
                    "ascending consecutive ranks",
                    "give {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                },
            },
            j_umax_sounds = {
                name = "Sounds of Earth",
                text = {
                    "Scoring exactly 5 distinct",
                    "ranks gives {C:chips}+#1#{} & {C:mult}+#2#{}",
                    "{C:inactive}({C:chips}+#3#{C:inactive} Chips, {C:mult}+#4#{C:inactive} Mult)",
                },
            },
            j_umax_durandal = {
                name = "Durandal",
                text = {
                    "Ranks 6 or lower: {C:chips}+#1#{} Chips",
                    "If hand has Ace & 2, all",
                    "scoring cards give {C:mult}+#2#{} Mult",
                },
            },
            j_umax_gimlet = {
                name = "Tanino Gimlet",
                text = {
                    "Straight or Full House: destroy",
                    "lowest scoring card and add",
                    "2x its rank to permanent Mult",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult)",
                },
            },
            j_umax_tapdance = {
                name = "Tap Dance City",
                text = {
                    "Straights may skip 1 rank/gap",
                    "(e.g. 2-4-6-8-10), giving",
                    "{X:mult,C:white}X#1#{} Mult per skipped gap",
                },
            },
            j_umax_noreason = {
                name = "No Reason",
                text = {
                    "Rank span {C:attention}#1#+{}: {X:mult,C:white}X#2#{} Mult",
                    "Span 0 (same rank) gives",
                    "scoring cards {C:chips}+#3#{} perma Chips",
                },
            },
            j_umax_lovesonly = {
                name = "Loves Only You",
                text = {
                    "Straight, Full House, or hidden:",
                    "scales {X:mult,C:white}X#1#{} this round & adds",
                    "2x scoring rank sum as Chips",
                    "{C:inactive}(Round chain: {C:attention}#2#{C:inactive})",
                },
            },
            j_umax_dantsu = {
                name = "Dantsu Flame",
                text = {
                    "Each enhanced card held in",
                    "hand gives {C:chips}+#1#{} & {C:mult}+#2#{} Mult",
                },
            },
            j_umax_kraft = {
                name = "Rhein Kraft",
                text = {
                    "{C:chips}+#1#{} & {C:mult}+#2#{} per held consumable",
                    "Full consumable slots at EOR",
                    "pay {C:money}$#3#{}",
                    "{C:inactive}(Held: {C:attention}#4#{C:inactive})",
                },
            },
            j_umax_cesario = {
                name = "Cesario",
                text = {
                    "Each Planet/Tarot used: {C:chips}+#1#{}",
                    "2+ consumable types used in",
                    "one shop pays {C:money}$#2#{}",
                    "{C:inactive}(Currently {C:chips}+#3#{C:inactive} Chips)",
                },
            },
            j_umax_pandora = {
                name = "Fusaichi Pandora",
                text = {
                    "If consumable used this round,",
                    "clear spawns Tarot/Planet &",
                    "last card gains {C:chips}+#1#{} Chips",
                },
            },
            j_umax_buena = {
                name = "Buena Vista",
                text = {
                    "Held Steel/Gold give {C:mult}+#1#{} Mult",
                    "After 1st hand, turns rightmost",
                    "plain held card temp Steel",
                },
            },
            j_umax_espoir = {
                name = "Espoir City",
                text = {
                    "+1 consumable slot; each used",
                    "this Blind compounds {X:mult,C:white}X#1#{}",
                    "Mult on your plays",
                    "{C:inactive}(Used: {C:attention}#2#{C:inactive})",
                },
            },
            j_umax_furioso = {
                name = "Furioso",
                text = {
                    "Retrigger all held-in-hand",
                    "effects (Steel, Gold, Blue Seal,",
                    "held Umas) {C:attention}#1#{} extra time",
                },
            },
            j_umax_winvar = {
                name = "Win Variation",
                text = {
                    "Consumable use: {C:green}#1#/#2#{} for {X:mult,C:white}+X#3#{}",
                    "Each held Negative consumable",
                    "or Pearl gives {X:mult,C:white}X#4#{} Mult",
                    "{C:inactive}(Base {X:mult,C:white}X#5#{C:inactive})",
                },
            },

            -- ================================================================
            -- 37 V4 Official Umamusume Jokers (128 -> 165 Full Roster)
            -- ================================================================
            j_umax_zephyr = {
                name = "Yamanin Zephyr",
                text = {
                    "Active weather: {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                    "Changing weather gives next hand {X:mult,C:white}X#3#{}",
                    "{C:inactive}(Weather: #5# | Tailwind: #4#)",
                },
            },
            j_umax_chitose = {
                name = "Sakura Chitose O",
                text = {
                    "Scoring {C:attention}Blossom{} cards give {C:chips}+#1#{} & {C:mult}+#2#{}",
                    "If 2+ Blossoms score, turns 1 plain",
                    "held card into {C:attention}Turf{}",
                },
            },
            j_umax_blast = {
                name = "Blast Onepiece",
                text = {
                    "Scoring {C:attention}Dirt/Mossy{} cards give {C:chips}+#1#{}",
                    "Under Rain/Typhoon/Sunshower,",
                    "scoring {C:attention}Mossy{} also gives {C:mult}+#2#{} Mult",
                },
            },
            j_umax_believe = {
                name = "Believe",
                text = {
                    "Straight or 3+ consecutive ranks",
                    "give {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                    "First hand of Blind also gives {C:money}$#3#{}",
                },
            },
            j_umax_genuine = {
                name = "Genuine",
                text = {
                    "Scoring {C:hearts}Hearts{} give {C:chips}+#1#{} Chips",
                    "Playing {C:attention}Glass{} with 0 shatters",
                    "gives {C:mult}+#2#{} Mult {C:inactive}(Now {C:mult}+#3#{C:inactive})",
                },
            },
            j_umax_daringheart = {
                name = "Daring Heart",
                text = {
                    "Equal Red & Black scoring cards:",
                    "2R+2B gives {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                    "(1R+1B gives half)",
                },
            },
            j_umax_meek = {
                name = "Happy Meek",
                text = {
                    "Each sealed card in play or hand",
                    "gives {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                    "0 sealed on 1st hand: {C:chips}+#3#{} Chips",
                },
            },
            j_umax_glasse = {
                name = "Bitter Glasse",
                text = {
                    "Each destroyed or bred card gives",
                    "perma {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                    "{C:inactive}(Now {C:chips}+#3#{C:inactive} Chips, {C:mult}+#4#{C:inactive} Mult)",
                },
            },
            j_umax_cocon = {
                name = "Little Cocon",
                text = {
                    "Scoring Spark cards: {C:chips}+#1#{} & {C:mult}+#2#{} / Star",
                    "If {C:attention}Bitter Glasse{} is owned,",
                    "main hand gives {X:mult,C:white}X#3#{} Mult",
                },
            },
            j_umax_rigantona = {
                name = "Rigantona",
                text = {
                    "High Card or Pair with at least",
                    "{C:attention}#1#{} cards remaining in hand",
                    "gives {C:chips}+#2#{} Chips & {C:mult}+#3#{} Mult",
                },
            },
            j_umax_sonon = {
                name = "Sonon Elfie",
                text = {
                    "Each discard this round adds +1 charge",
                    "Next hand's 1st scoring card gets",
                    "{C:chips}+#1#{} & {C:mult}+#2#{} / charge {C:inactive}(#3#)",
                },
            },
            j_umax_sugarlights = {
                name = "Sugar Lights",
                text = {
                    "1st Track/Training/Planet used each",
                    "Blind gives {C:money}$#2#{} & activates",
                    "{C:chips}+#1#{} Chips this Blind {C:inactive}(#3#)",
                },
            },
            j_umax_saintlite = {
                name = "Saint Lite",
                text = {
                    "Training/Planet/Tarot gives {C:chips}+#1#{} Chips",
                    "Sell after {C:attention}#2#{} rounds to advance leftmost",
                    "unawakened Uma +1 {C:inactive}(+#3# | #4# rd)",
                },
            },
            j_umax_speedsymboli = {
                name = "Speed Symboli",
                text = {
                    "1st hand with 4+ scoring cards",
                    "gives {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                    "If 0 prob events yet, also {C:money}$#3#{}",
                },
            },
            j_umax_northflight = {
                name = "North Flight",
                text = {
                    "Under Sunny/Heatwave/Sunshower,",
                    "retrigger first {C:attention}#1#{} Turf/Blossom cards",
                    "Immune to Heatwave hand size penalty",
                },
            },
            j_umax_ruby = {
                name = "Daiichi Ruby",
                text = {
                    "Scoring Hearts/Diamonds faces give",
                    "{C:chips}+#1#{} Chips & {X:mult,C:white}X#2#{} Mult",
                    "3+ single-suit hand gives {C:money}$#3#{}",
                },
            },
            j_umax_royce = {
                name = "Royce and Royce",
                text = {
                    "With 3-5 scoring cards, matching",
                    "1st & last rank or suit: {X:mult,C:white}X#1#{}",
                    "Matching both gives {X:mult,C:white}X#2#{} Mult",
                },
            },
            j_umax_bubblegum = {
                name = "Bubble Gum Fellow",
                text = {
                    "Doubles {C:umax_blue_spark}Blue Spark{} perma Chips gain",
                    "{C:attention}#1#%{} of held {C:umax_white_spark}White Spark{} Chips",
                    "also converts into {C:mult}+Mult{}",
                },
            },
            j_umax_kiseki = {
                name = "Kiseki",
                text = {
                    "Rain/Typhoon: Dirt/Moss hands stack",
                    "{X:mult,C:white}X#1#{} this Blind; Sunshower +{C:chips}#2#{}",
                    "{C:inactive}(Current Blind: {X:mult,C:white}X#3#{C:inactive})",
                },
            },
            j_umax_marche = {
                name = "Marche Lorraine",
                text = {
                    "In Boss Blinds or on your final hand,",
                    "each scoring {C:attention}Dirt{} card gives",
                    "{X:mult,C:white}X#1#{} Mult and {C:money}$#2#{}",
                },
            },
            j_umax_logotype = {
                name = "Logotype",
                text = {
                    "Straights add max rank to Chips &",
                    "min rank to Mult; every 2 upgrades Straight",
                    "{C:inactive}(+#1# Chips +#2# Mult | #3#/2)",
                },
            },
            j_umax_rosekingdom = {
                name = "Rose Kingdom",
                text = {
                    "Sealed or Glass scoring {C:hearts}Hearts{}",
                    "give {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
                    "{C:green}#3#/#4#{} chance to prevent Heart Glass break",
                },
            },
            j_umax_rulership = {
                name = "Rulership",
                text = {
                    "Deck 2* Sparks {X:mult,C:white}+X#1#{}, 3* {X:mult,C:white}+X#2#{}",
                    "Boss win upgrades one 1* Spark to 2*",
                    "{C:inactive}(Now {X:mult,C:white}X#3#{C:inactive}, cap X#4#)",
                },
            },
            j_umax_phala = {
                name = "Phalaenopsis",
                text = {
                    "When any {C:attention}Blossom{} card scores,",
                    "held Turf/Blossom cards give {X:mult,C:white}X#1#{}",
                    "{C:inactive}(Up to first #2# held cards)",
                },
            },
            j_umax_marilyn = {
                name = "Win Marilyn",
                text = {
                    "If a consumable was used this round,",
                    "held Face cards give {X:mult,C:white}X#1#{} Mult",
                    "{C:inactive}(Max #2# | #3#)",
                },
            },
            j_umax_venus = {
                name = "Venus Paques",
                text = {
                    "Entering a Boss Blind creates 1",
                    "Track/Training/Tarot consumable",
                    "Gives {X:mult,C:white}X#1#{} Mult in Boss Blinds",
                },
            },
            j_umax_godolphin = {
                name = "Godolphin Barb",
                text = {
                    "Each held-in-hand enhancement/seal",
                    "trigger adds {C:chips}+#1#{} & {C:mult}+#2#{} this Blind",
                    "{C:inactive}(This Blind: +#3# Chips +#4# Mult)",
                },
            },
            j_umax_byerley = {
                name = "Byerley Turk",
                text = {
                    "Unawakened Umas give {C:chips}+#1#{} & {C:mult}+#2#{}",
                    "Awakened Umas give {X:mult,C:white}X#3#{} Mult",
                    "{C:inactive}(Unawakened: #4# | Awakened: #5#)",
                },
            },
            j_umax_samson = {
                name = "Samson Big",
                text = {
                    "{X:mult,C:white}+X#1#{} per Mossy/Stone card in deck",
                    "2+ scoring Mossy copies #2#% perma Chips",
                    "to leftmost card {C:inactive}({X:mult,C:white}X#3#{C:inactive}, cap X#4#)",
                },
            },
            j_umax_gran = {
                name = "Gran Alegria",
                text = {
                    "With 2+ terrains or under Sunshower,",
                    "retrigger first {C:attention}#1#{} scoring cards",
                    "and give {X:mult,C:white}X#2#{} Mult",
                },
            },
            j_umax_epiphaneia = {
                name = "Epiphaneia",
                text = {
                    "Retrigger all {C:attention}#1#*+{} Spark Seal",
                    "cards {C:attention}#2#{} extra time when played",
                    "or held in hand",
                },
            },
            j_umax_victoire = {
                name = "Victoire Pisa",
                text = {
                    "3 suits: {X:mult,C:white}X#1#{}; 4 suits: {X:mult,C:white}X#2#{}",
                    "4-suit hands also give first & last",
                    "scoring cards perma {C:chips}+#3#{} Chips",
                },
            },
            j_umax_efforia = {
                name = "Efforia",
                text = {
                    "1st/2nd/3rd distinct hand types",
                    "in a Blind give {X:mult,C:white}X#1#{}/{X:mult,C:white}X#2#{}/{X:mult,C:white}X#3#{}",
                    "{C:inactive}(Distinct hands this Blind: #4#)",
                },
            },
            j_umax_titleholder = {
                name = "Titleholder",
                text = {
                    "1st hand with 5 scoring cards: {X:mult,C:white}X#1#{}",
                    "Clear in 1 hand & 0 discards: {X:mult,C:white}+X#2#{}",
                    "{C:inactive}(Cap {X:mult,C:white}X#3#{C:inactive})",
                },
            },
            j_umax_haiseiko = {
                name = "Haiseiko",
                text = {
                    "Every 3 consumables + rerolls this Ante",
                    "stacks {X:mult,C:white}X#1#{} (cap X#2#); Boss win {C:money}$#3#{}",
                    "{C:inactive}(Current {X:mult,C:white}X#4#{C:inactive})",
                },
            },
            j_umax_maurice = {
                name = "Maurice",
                text = {
                    "First & last scoring cards retrigger",
                    "once and give {X:mult,C:white}X#1#{}; 5 distinct ranks",
                    "also give {X:mult,C:white}X#2#{} Mult",
                },
            },
            j_umax_darley = {
                name = "Darley Arabian",
                text = {
                    "1st unsealed card each Blind gains 1* Spark",
                    "Each deck Spark color gives {X:mult,C:white}X#1#{}; Sparks {X:mult,C:white}X#2#{}",
                    "{C:inactive}(#3# colors = {X:mult,C:white}X#4#{C:inactive})",
                },
            },
        },

        -- ====================================================================
        -- 40 Tactical Awakening Tooltips (Progress & Signature Form)
        -- ====================================================================
        Other = {
            umax_awake_prog_teio = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Survive and recover from",
                    "hospital 2 times",
                },
            },
            umax_awake_done_teio = {
                name = "Signature: Unyielding Monarch",
                text = {
                    "Immune to hospital; absorbs",
                    "ally/card debuffs for +X0.35",
                },
            },
            umax_awake_prog_haru = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Play 4 failed hands in",
                    "blinds you ultimately win",
                },
            },
            umax_awake_done_haru = {
                name = "Signature: Never Give Up",
                text = {
                    "Guaranteed Dirt retrigger,",
                    "+1 per failed hand this round",
                },
            },
            umax_awake_prog_bakushin = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Clear 3 consecutive Blinds",
                    "on the 1st hand",
                },
            },
            umax_awake_done_bakushin = {
                name = "Signature: Lightspeed Sprint",
                text = {
                    "No speed decay; leftover hands",
                    "convert half 1st card chips to Mult",
                },
            },
            umax_awake_prog_tamamo = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Detonate 3+ Bolts on last",
                    "hand to defeat a Boss",
                },
            },
            umax_awake_done_tamamo = {
                name = "Signature: White Lightning",
                text = {
                    "Keeps 1 Bolt across rounds;",
                    "adds seals to edge cards",
                },
            },
            umax_awake_prog_suzuka = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "3 consecutive 0-discard",
                    "1st-hand sweeps",
                },
            },
            umax_awake_done_suzuka = {
                name = "Signature: Otherworldly Escape",
                text = {
                    "1st-hand retriggers rise to 2x;",
                    "sweeps give +2 hand size next",
                },
            },
            umax_awake_prog_spe = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Complete 3 strictly-rising",
                    "multi-hand victories",
                },
            },
            umax_awake_done_spe = {
                name = "Signature: Supreme Commander",
                text = {
                    "Levels primary hand +2;",
                    "last hand gives X(1+lvl*0.1)",
                },
            },
            umax_awake_prog_falco = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Play 5 Dirt cards while",
                    "Dirt ramp reaches 25+",
                },
            },
            umax_awake_done_falco = {
                name = "Signature: Dirt Idol Star",
                text = {
                    "Scoring Dirt gives X1.2 and",
                    "1/3 chance for Wealth sticker",
                },
            },
            umax_awake_prog_amazon = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Have 3 Mossy cards in deck",
                    "with +100 perma Chips each",
                },
            },
            umax_awake_done_amazon = {
                name = "Signature: Ancient Mossy Queen",
                text = {
                    "EOR plain numbers 1/2 turn",
                    "Mossy; +X0.25 per 100 Chips",
                },
            },
            umax_awake_prog_oguri = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Eat 5 distinct ranks",
                    "of held cards",
                },
            },
            umax_awake_done_oguri = {
                name = "Signature: Ashen Beast",
                text = {
                    "Double growth; moves eaten",
                    "mods to highest held card",
                },
            },
            umax_awake_prog_chiyono = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Play 5 scoring Turf/Blossom",
                    "cards in one hand",
                },
            },
            umax_awake_done_chiyono = {
                name = "Signature: Full Sakura Bloom",
                text = {
                    "Uncapped bloom; X1.15 Chips",
                    "per 4 Blossoms in deck",
                },
            },
            umax_awake_prog_vodka = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Play 3+ scoring Queens with",
                    "+30 perma Chips each",
                },
            },
            umax_awake_done_vodka = {
                name = "Signature: Unrivaled Rebel",
                text = {
                    "Scoring Q upgrades held Qs,",
                    "and held Qs give X1.2 Mult",
                },
            },
            umax_awake_prog_bourbon = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Reach a 4-round exact",
                    "hand-count streak",
                },
            },
            umax_awake_done_bourbon = {
                name = "Signature: Cyborg Precision",
                text = {
                    "Uncapped 2x payout; excess",
                    "hands turn 1:1 into discards",
                },
            },
            umax_awake_prog_doto = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Defeat 3 Boss Blinds",
                    "while carrying Doto",
                },
            },
            umax_awake_done_doto = {
                name = "Signature: Sovereign Doto",
                text = {
                    "Boss wins x1.5 stored stats;",
                    "retriggers self on Boss",
                },
            },
            umax_awake_prog_goldship = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win 3 Blinds in a row with",
                    "distinct hands under curse",
                },
            },
            umax_awake_done_goldship = {
                name = "Signature: Unsinkable Trickster",
                text = {
                    "All mimicked Boss curses",
                    "invert into strong buffs",
                },
            },
            umax_awake_prog_seek = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Forge at least 1 Negative",
                    "Golden Pearl",
                },
            },
            umax_awake_done_seek = {
                name = "Signature: World Pearl",
                text = {
                    "Forges at 6 Pearls; Golden",
                    "boosts Pearls to +10 & $2",
                },
            },
            umax_awake_prog_grass = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Consume 10+ Slipstream",
                    "stacks in one hand",
                },
            },
            umax_awake_done_grass = {
                name = "Signature: Yamato Nadeshiko",
                text = {
                    "Keeps half Slipstream; every",
                    "5 stacks gives left +15 Chips",
                },
            },
            umax_awake_prog_mcqueen = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win on mid-hand holding",
                    "4+ dominant-suit cards",
                },
            },
            umax_awake_done_mcqueen = {
                name = "Signature: Mejiro Pinnacle",
                text = {
                    "Active on all hands; held",
                    "cards trigger enhancements",
                },
            },
            umax_awake_prog_taishin = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win 2 last-hand clutches",
                    "starting under 50% of Blind",
                },
            },
            umax_awake_done_taishin = {
                name = "Signature: Lone Shadow",
                text = {
                    "Threshold rises to 75%;",
                    "retriggers left & right Umas",
                },
            },
            umax_awake_prog_acute = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win a Blind while holding",
                    "4+ Dirt cards",
                },
            },
            umax_awake_done_acute = {
                name = "Signature: Ageless Dirt Emperor",
                text = {
                    "Held Dirt advances Dirt ramp",
                    "and grants X1.15 Mult",
                },
            },
            umax_awake_prog_condor = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win with equal Turf/Blossom",
                    "& Dirt/Mossy counts (8+ each)",
                },
            },
            umax_awake_done_condor = {
                name = "Signature: World Condor",
                text = {
                    "Any terrain mix triggers;",
                    "auto-converts 1 plain card",
                },
            },
            umax_awake_prog_kawakami = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Smash 3 number cards",
                    "with Kawakami's punch",
                },
            },
            umax_awake_done_kawakami = {
                name = "Signature: Iron-Fist Princess",
                text = {
                    "Targets rightmost plain number",
                    "and absorbs rank as +Mult",
                },
            },
            umax_awake_prog_kinghalo = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Trigger Score-K-Hold-Q on",
                    "3 consecutive hands",
                },
            },
            umax_awake_done_kinghalo = {
                name = "Signature: First-Rate Crown",
                text = {
                    "Scoring K & held Q retrigger",
                    "each other; 1st K adds Heart Q",
                },
            },
            umax_awake_prog_machan = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Destroy 2 distinct ranks",
                    "across the run",
                },
            },
            umax_awake_done_machan = {
                name = "Signature: Eternal Memory",
                text = {
                    "Further destroys +X0.15;",
                    "last copy of rank scores X2",
                },
            },
            umax_awake_prog_ines = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Land 1st hand in 50%-99%",
                    "of Blind 3 times",
                },
            },
            umax_awake_done_ines = {
                name = "Signature: Gale Pacemaker",
                text = {
                    "+1 hand size; 1st hand 50-99%",
                    "gives 2nd hand X2.5 & +$6",
                },
            },
            umax_awake_prog_ticket = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win 3 Blinds on a play",
                    "with 0 discards remaining",
                },
            },
            umax_awake_done_ticket = {
                name = "Signature: Derby Passion",
                text = {
                    "0 discards play gives X2.25;",
                    "each discard adds +4 Chips",
                    "{C:inactive}(Currently {C:chips}+#1#{C:inactive} Chips)",
                },
            },
            umax_awake_prog_rice = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Clear 3 Blinds on Boss",
                    "or last hand",
                },
            },
            umax_awake_done_rice = {
                name = "Signature: Black Assassin Hero",
                text = {
                    "No self-debuff; Boss cut 25%",
                    "and scoring cards X1.3",
                },
            },
            umax_awake_prog_miracle = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Miss Lucky triggers 3 times",
                    "in one round",
                },
            },
            umax_awake_done_miracle = {
                name = "Signature: Miracle Reversal",
                text = {
                    "Each miss also stacks X1.25",
                    "on later scoring cards",
                },
            },
            umax_awake_prog_verxina = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win 4 Blinds using your",
                    "2nd most played hand",
                },
            },
            umax_awake_done_verxina = {
                name = "Signature: Queen's Coronation",
                text = {
                    "1st & 2nd hands get 1.5x bonus;",
                    "tied counts grant X1.40 Mult",
                },
            },
            umax_awake_prog_diamond = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "End 3 consecutive rounds",
                    "with exact $10 multiples",
                },
            },
            umax_awake_done_diamond = {
                name = "Signature: Shattered Jinx",
                text = {
                    "Modified Diamonds X1.45;",
                    "spawns Negative Tarot at EOR",
                },
            },
            umax_awake_prog_tsuyoshi = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Beat a Boss with 3+ Umas",
                    "under 60% top-3 rate",
                },
            },
            umax_awake_done_tsuyoshi = {
                name = "Signature: Unbroken Spirit",
                text = {
                    "All <60% Umas count as 100%",
                    "for Orfevre/Donna/Kris S",
                },
            },
            umax_awake_prog_staygold = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Clear within 100%-120%",
                    "of Blind 2 times",
                },
            },
            umax_awake_done_staygold = {
                name = "Signature: Golden Journey",
                text = {
                    "Precise clear clones last",
                    "scoring card as Gold in deck",
                },
            },
            umax_awake_prog_windy = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Hit the Mult branch",
                    "8 times across the run",
                },
            },
            umax_awake_done_windy = {
                name = "Signature: Wild Wind Harvest",
                text = {
                    "Always +18 Mult AND $2,",
                    "1/4 rightmost card Lucky",
                },
            },
            umax_awake_prog_flash = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "3 non-skipped Blinds in a",
                    "row with 175%+ score",
                },
            },
            umax_awake_done_flash = {
                name = "Signature: Precision Flash",
                text = {
                    "Overkill bounty cap -> 16 tiers;",
                    "+X0.2 per +50% over (max +X1/rd)",
                },
            },
            umax_awake_prog_pocket = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Defeat 3 Boss Blinds",
                    "while carrying Pocket",
                },
            },
            umax_awake_done_pocket = {
                name = "Signature: Jungle Ruler",
                text = {
                    "Non-Boss base Xmult doubled;",
                    "Boss win makes next packs free",
                },
            },
            umax_awake_prog_ntr = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Play 2 Straights with",
                    "distinct rank spans",
                },
            },
            umax_awake_done_ntr = {
                name = "Signature: Top Road Crown",
                text = {
                    "Straights count as Straight",
                    "Flush; Straight cards X1.2",
                },
            },
            umax_awake_prog_robroy = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win 1 Blind all-odd and",
                    "1 Blind all-even hand",
                },
            },
            umax_awake_done_robroy = {
                name = "Signature: Heroic Epic",
                text = {
                    "All-odd retriggers scoring;",
                    "all-even gives X2.25 Mult",
                },
            },
            umax_awake_prog_sounds = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Play 2 hands w/ 5 ranks (3+ suits",
                    "scoring or 4 suits played)",
                },
            },
            umax_awake_done_sounds = {
                name = "Signature: Symphony of Earth",
                text = {
                    "Grants X(1 + distinct suits",
                    "* 0.35) Mult",
                },
            },
            umax_awake_prog_dantsu = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win a Blind while holding",
                    "5+ enhanced cards",
                },
            },
            umax_awake_done_dantsu = {
                name = "Signature: Blazing Legacy",
                text = {
                    "Held enhanced X1.15; EOR",
                    "leftmost plain inherits mod",
                },
            },
            umax_awake_prog_kraft = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "End 3 consecutive rounds",
                    "with full consumable slots",
                },
            },
            umax_awake_done_kraft = {
                name = "Signature: Golden Generation",
                text = {
                    "+1 consumable slot and",
                    "X1.2 Mult per held consumable",
                },
            },
            umax_awake_prog_buena = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Trigger held Steel/Gold",
                    "4+ times in one hand",
                },
            },
            umax_awake_done_buena = {
                name = "Signature: Grand Vista Queen",
                text = {
                    "1st-hand Steel is permanent;",
                    "held Steel/Gold gives +20",
                },
            },

            -- V3 Spark Seals (1* / 2* / 3*) & Training Packs
            umax_blue_spark = {
                name = "Blue Spark #1#",
                text = {
                    "Permanently gains {C:chips}+#2#{}",
                    "Chips when scored",
                    "{C:inactive}(1* +4 / 2* +8 / 3* +15)",
                },
            },
            umax_blue_spark_seal = {
                name = "Blue Spark #1#",
                text = {
                    "Permanently gains {C:chips}+#2#{}",
                    "Chips when scored",
                    "{C:inactive}(1* +4 / 2* +8 / 3* +15)",
                },
            },
            umax_red_spark = {
                name = "Red Spark #1#",
                text = {
                    "Grants {C:mult}#2#{} Mult when scored",
                    "At 3*, {C:green}#3#/#4#{} to copy mod",
                    "to right plain card",
                    "{C:inactive}(1*+4 / 2*+4X1.15 / 3*+6X1.3)",
                },
            },
            umax_red_spark_seal = {
                name = "Red Spark #1#",
                text = {
                    "Grants {C:mult}#2#{} Mult when scored",
                    "At 3*, {C:green}#3#/#4#{} to copy mod",
                    "to right plain card",
                    "{C:inactive}(1*+4 / 2*+4X1.15 / 3*+6X1.3)",
                },
            },
            umax_green_spark = {
                name = "Green Spark #1#",
                text = {
                    "{C:green}#2#/#3#{} when scored to retrigger",
                    "leftmost copyable Uma {C:attention}1{}x",
                    "{C:inactive}(1* 1/4 / 2* 1/3 / 3* 1/2)",
                },
            },
            umax_green_spark_seal = {
                name = "Green Spark #1#",
                text = {
                    "{C:green}#2#/#3#{} when scored to retrigger",
                    "leftmost copyable Uma {C:attention}1{}x",
                    "{C:inactive}(1* 1/4 / 2* 1/3 / 3* 1/2)",
                },
            },
            umax_white_spark = {
                name = "White Spark #1#",
                text = {
                    "{C:chips}+#2#{} Chips while held; when",
                    "discarded/destroyed, passes",
                    "mod/edition to a held card",
                    "{C:inactive}(2*+ half Chips / 3*+ star)",
                },
            },
            umax_white_spark_seal = {
                name = "White Spark #1#",
                text = {
                    "{C:chips}+#2#{} Chips while held; when",
                    "discarded/destroyed, passes",
                    "mod/edition to a held card",
                    "{C:inactive}(2*+ half Chips / 3*+ star)",
                },
            },
            p_umax_training_normal = {
                name = "Training Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to {C:attention}#2#{}",
                    "{C:umax_train}Training{} cards to use now",
                },
            },
            p_umax_training_mega = {
                name = "Mega Training Pack",
                text = {
                    "Choose {C:attention}#1#{} of up to {C:attention}#2#{}",
                    "{C:umax_train}Training{} cards to use now",
                },
            },
            p_umax_trainee_draft = {
                name = "Trainee Draft Pack",
                text = {
                    "Choose {C:attention}#1#{} of {C:attention}#2#{} free",
                    "{C:umax_awake}Awakenable Umas{} to join",
                },
            },
            umax_training_stats = {
                name = "Tracen Raising Stats",
                text = {
                    "{C:chips}+#1#{} Chips {C:mult}+#2#{} Mult {X:mult,C:white}X#3#{}",
                    "{C:inactive}(Grows w/ Training; Wit cap X2.5)",
                },
            },
        },

        Back = {
            b_umax_tracen_season = {
                name = "Tracen Raising Deck",
                text = {
                    "Start {C:money}+$7{}, {C:umax_awake}Draft{} & {C:umax_train}Speed{}",
                    "Awakening {C:attention}halved{}; shop {C:attention}2X{}",
                    "Training grows {C:umax_train}Uma stats{}",
                    "and Awakening progress",
                    "1/2/3 Awake: {C:attention}+1C/+1J/X1.25{}",
                },
            },
            b_umax_dual_track = {
                name = "Dual Track Weather Deck",
                text = {
                    "Start w/ {C:umax_track}2 Turf/2 Dirt/1 Moss{}",
                    "{C:umax_track}Monitor{}, {C:umax_sun}Sunny{}, & {C:umax_rain}Rain{}",
                    "Each Ante rolls Sun or Rain",
                    "Opposed terrain loses 10 Chips",
                    "{C:umax_gold}Sunshower{} clears debuff & {X:mult,C:white}X1.5{}",
                },
            },
            b_umax_four_styles = {
                name = "Tactical Bounty Deck",
                text = {
                    "Interest cap {C:red}$2{}; pick 1 of 4",
                    "styles as a {C:attention}persistent Emblem{}",
                    "Grants 1 {C:umax_awake}matching Awakenable{}",
                    "Uma & {C:attention}2X{} shop rate; Bounties",
                    "scale {C:money}Emblem{} & Awakening",
                },
            },
            b_umax_spark_bloodline = {
                name = "Bloodline Spark Deck",
                text = {
                    "{C:red}-1{} hand, {C:money}+$6{}; 4x 1* ({C:chips}+40{})",
                    "Start with {C:attention}Posterity & Pedigree{}",
                    "Unlocks & doubles their rate",
                    "Destroyed/bred pass {C:chips}Chips{}",
                    "and upgrade Sparks {C:attention}1*->3*{}",
                },
            },
        },

        umax_track = {
            c_umax_lay_turf = {
                name = "Lay Turf",
                text = {
                    "Enhances up to {C:attention}#1#{} selected",
                    "cards into {C:umax_track}Turf Cards{}",
                },
            },
            c_umax_mud_splash = {
                name = "Mud Splash",
                text = {
                    "Enhances up to {C:attention}#1#{} selected",
                    "cards into {C:attention}Dirt Cards{}",
                },
            },
            c_umax_sakura_fete = {
                name = "Sakura Fete",
                text = {
                    "Up to {C:attention}#1#{} selected cards:",
                    "Turf blooms to {C:umax_pink}Blossom{}; Blossom",
                    "gains {C:chips}+25{} Chips; others turn {C:umax_track}Turf{}",
                },
            },
            c_umax_moss_carve = {
                name = "Moss Carve",
                text = {
                    "Enhances up to {C:attention}#1#{} selected",
                    "cards into {C:umax_mossy}Mossy Cards{}",
                    "Stone also gains {C:chips}+#2#{} Chips",
                },
            },
            c_umax_weather_sunny = {
                name = "Sunny Firm",
                text = {
                    "Use in Blind: {C:umax_sun}+1 Sun stack{}",
                    "Forms {C:umax_sun}Heatwave{} or {C:umax_gold}Sunshower{}",
                    "3+ stacks: full Ante & 1 Turf",
                    "{C:inactive}(#1# S#2#/R#3#)",
                },
            },
            c_umax_weather_rain = {
                name = "Heavy Rainstorm",
                text = {
                    "Use in Blind: {C:umax_rain}+1 Rain stack{}",
                    "Forms {C:umax_rain}Typhoon{} or {C:umax_gold}Sunshower{}",
                    "3+ stacks: full Ante & 1 Dirt",
                    "{C:inactive}(#1# S#2#/R#3#)",
                },
            },
        },

        umax_training = {
            c_umax_train_speed = {
                name = "Speed Training",
                text = {
                    "Add {C:umax_blue_spark}1* Blue Spark{} to {C:attention}#1#{} card",
                    "and permanently {C:chips}+#2#{} Chips",
                    "{C:inactive}(Stamina: #3#)",
                },
            },
            c_umax_train_stamina = {
                name = "Stamina Training",
                text = {
                    "Add {C:umax_red_spark}1* Red Spark{} to {C:attention}#1#{} card",
                    "{C:red}+#2#{} discard if used in Blind",
                    "{C:inactive}(Stamina: #3#)",
                },
            },
            c_umax_train_power = {
                name = "Power Training",
                text = {
                    "Add {C:umax_white_spark}1* White Spark{} to {C:attention}#1#{} card",
                    "and increase rank by {C:attention}+#2#{}",
                    "{C:inactive}(Stamina: #3#)",
                },
            },
            c_umax_train_wit = {
                name = "Wit Training",
                text = {
                    "Add {C:umax_green_spark}1* Green Spark{} to",
                    "{C:attention}#1#{} selected card",
                    "{C:inactive}(Stamina: #2#)",
                },
            },
            c_umax_recreation = {
                name = "Recreation",
                text = {
                    "Tracen: Restore Fresh & heal",
                    "(if Fresh: {C:money}$#1#{} & next Rainbow)",
                    "Other: Cure 1 debuffed Joker",
                    "+ {C:money}$#2#{} (or {C:money}$#3#{} if none)",
                    "{C:inactive}(Status: #4#)",
                },
            },
            c_umax_goddess_bless = {
                name = "Three Goddesses",
                text = {
                    "Copy {C:attention}#1#{} card's mod, edition,",
                    "and Spark (keeps star) to",
                    "1 plain held card; advance",
                    "leftmost Awakening {C:attention}+1{}",
                },
            },
        },

        umax_tactic = {
            c_umax_tactic_front = {
                name = "Front Emblem",
                text = {
                    "{C:attention}Keep & get 1 Front Uma{}: 1st hand",
                    "0 discards retrig {C:attention}#1#{} & {X:mult,C:white}X#2#{}",
                    "Bounty: 1-shot/0-disc {C:money}$#3#{} (B {C:money}$#4#{})",
                    "{C:inactive}(Won #5#; every 2: Awake +1)",
                },
            },
            c_umax_tactic_pace = {
                name = "Pace Emblem",
                text = {
                    "{C:attention}Keep & get 1 Pace Uma{}: 2nd+ hand",
                    "scoring cards {C:chips}+#1#{} & {C:mult}+#2#{}",
                    "Bounty: rise/<=150% {C:money}$#3#{} (B {C:money}$#4#{})",
                    "{C:inactive}(Won #5#; /4 lvl, /2 Aw+1)",
                },
            },
            c_umax_tactic_late = {
                name = "Late Emblem",
                text = {
                    "{C:attention}Keep & get 1 Late Uma{}: {C:red}+1{} disc",
                    "Each disc: {C:chips}+#1#{} & {X:mult,C:white}+X#2#{} next",
                    "Bounty: disc 5+ {C:money}$#3#{} (B {C:money}$#4#{})",
                    "{C:inactive}(Won #5#; every 2: Awake +1)",
                },
            },
            c_umax_tactic_end = {
                name = "End-Closer Emblem",
                text = {
                    "{C:attention}Keep & get 1 End Uma{}: H-1 {X:mult,C:white}X#1#{}",
                    "Last {X:mult,C:white}X#2#{}; miss gives left +15",
                    "Bounty: last hand {C:money}$#3#{} (B {C:money}$#4#{})",
                    "{C:inactive}(Won #5#; <60% bonus, /2 Aw+1)",
                },
            },
            c_umax_trainee_draft = {
                name = "Trainee Draft Order",
                text = {
                    "Use in {C:attention}Blind Select{} or {C:attention}Shop{}:",
                    "Open a free {C:umax_awake}Draft Pack{} to",
                    "pick 1 of 3 Awakenable Umas",
                    "{C:inactive}(Needs 1 free Joker slot){}",
                },
            },
            c_umax_weather_monitor = {
                name = "Weather Monitor",
                text = {
                    "Active: {C:umax_gold}#1#{}",
                    "Sun {C:umax_sun}#2#{} / Rain {C:umax_rain}#3#{} ({C:attention}#4#{})",
                    "{C:inactive}#5#{}",
                },
            },
        },

        Voucher = {
            v_umax_training_pass = {
                name = "Tracen Training Pass",
                text = {
                    "{C:umax_train}Training{} cards & packs",
                    "appear {C:attention}2X{} as often; choose",
                    "{C:attention}+#1#{} extra in Training Packs",
                },
            },
            v_umax_g1_license = {
                name = "G1 Special License",
                text = {
                    "Awakening needs {C:attention}-#1#{} (min 1)",
                    "Earn {C:money}$#2#{} at end of round",
                    "per Awakened Uma",
                },
            },
            v_umax_groundskeeper = {
                name = "Track Groundskeeper",
                text = {
                    "{C:umax_track}Track/Weather{} & Turf Packs {C:attention}2X{}",
                    "First Turf/Dirt hand converts",
                    "{C:attention}#1#{} plain scoring card",
                },
            },
            v_umax_all_weather = {
                name = "All-Weather Course",
                text = {
                    "Manual weather lasts for the",
                    "{C:attention}entire Ante{} and waives",
                    "{C:umax_sun}Heatwave{} & {C:umax_rain}Typhoon{} debuffs",
                },
            },
            v_umax_bloodline_book = {
                name = "Bloodline Studbook",
                text = {
                    "Unlocks & 2X {C:attention}Posterity/Pedigree{}",
                    "Earn {C:money}$#1#{} per destroyed card",
                    "(max {C:money}$#2#{}/round)",
                },
            },
            v_umax_triple_hall = {
                name = "Triple Crown Hall",
                text = {
                    "Awakened Umas or Umas with",
                    "{C:attention}#1#%+{} top-3 rate each grant",
                    "{X:mult,C:white}X#2#{} Mult during scoring",
                },
            },
        },

        Tag = {
            tag_umax_onsen = {
                name = "Onsen Trip Tag",
                text = {
                    "Earn {C:money}$#1#{} & advance leftmost",
                    "Awakening {C:attention}+#2#{}",
                    "{C:inactive}(Tracen also restores & heals)",
                },
            },
            tag_umax_summer_camp = {
                name = "Summer Camp Tag",
                text = {
                    "Gives a free",
                    "{C:umax_train}Mega Training Pack{}",
                },
            },
            tag_umax_reseed_track = {
                name = "Reseed Track Tag",
                text = {
                    "Gives a free {C:umax_track}Mega Turf Pack{}",
                    "and spawns 1 random Weather",
                    "card (if room)",
                },
            },
            tag_umax_bloodline_gift = {
                name = "Bloodline Gift Tag",
                text = {
                    "Gives 1 {C:attention}Posterity/Pedigree{}",
                    "(or {C:money}$#2#{} if full) & stamps",
                    "{C:attention}#1#{} deck cards with 1* Sparks",
                },
            },
        },
    },
    misc = {
        labels = {
            umax_blue_spark_seal = "Blue Spark",
            umax_red_spark_seal = "Red Spark",
            umax_green_spark_seal = "Green Spark",
            umax_white_spark_seal = "White Spark",
            umax_track = "Track",
            umax_training = "Training",
            umax_tactic = "Contract",
        },
        dictionary = {
            k_umax_track = "Track",
            b_umax_track_cards = "Track & Weather",
            k_umax_training = "Training",
            b_umax_training_cards = "Tracen Training",
            k_umax_tactic = "Contract",
            b_umax_tactic_cards = "Tactical Contracts",
            k_umax_training_pack = "Training Pack",
            k_umax_trainee_draft_pack = "Trainee Draft Pack",
            umax_weather_name_sunny = "Sunny - Firm",
            umax_weather_name_heatwave = "Heatwave - Fast",
            umax_weather_name_rain = "Rain - Heavy",
            umax_weather_name_typhoon = "Typhoon - Mire",
            umax_weather_name_sunshower = "Sunshower - Dual Miracle",
            umax_weather_name_none = "Clear",
            umax_weather_eff_sunny = "Turf+15 & +1 spread",
            umax_weather_eff_heatwave = "Turf+30 X1.2; H3 -1 hand",
            umax_weather_eff_rain = "Dirt+4 no debuff; Moss+25",
            umax_weather_eff_typhoon = "Dirt+8 2x ramp; Moss+50",
            umax_weather_eff_sunshower = "No debuff! Turf+Dirt X1.5",
            umax_weather_eff_none = "Use Sunny or Rain",
            umax_weather_scope_ante = "Full Ante",
            umax_weather_scope_blind = "This Blind",
            umax_nat_weather_sun = "Ante Weather: Sunny",
            umax_nat_weather_rain = "Ante Weather: Rainy",
            umax_sunshower_miracle = "Sunshower Miracle! X1.5",
            umax_green_spark_retrigger = "Unique Link! +1 Trigger",
            umax_stamina_fresh = "Fresh (Guaranteed)",
            umax_stamina_tired = "Tired (Rainbow Gamble)",
            umax_tracen_ace_aura = "Tracen Ace Aura!",
            umax_badge_tactic_contract = "Contract",
            umax_badge_tactic_active = "Active",
            umax_badge_trainee_draft = "Draft",
            umax_badge_weather_monitor = "Weather",
            umax_badge_awakenable = "Awakenable",
            umax_badge_awake_prog = "Awake",
            umax_tactic_locked_front = "Front Emblem Locked!",
            umax_tactic_locked_pace = "Pace Emblem Locked!",
            umax_tactic_locked_late = "Late Emblem Locked! (+1 Discard)",
            umax_tactic_locked_end = "End-Closer Emblem Locked!",
            umax_golden_pearl_forged = "Golden Pearl Forged!",
            umax_plus_pearl = "+1 Pearl!",
            umax_mudded = "Mudded!",
            umax_bourbon_sync = "Sync!",
            umax_bolt_charge = "+1 Bolt!",
            umax_slipstream_gain = "+1 Slipstream",
            umax_cb_armed = "Armed",
            umax_cb_idle = "Idle",
            umax_hand_size_up = "+1 Hand Size",
            umax_condor_balance = "Balanced!",
            umax_princess_punch = "Smashed!",
            umax_sirius_sacrifice = "Sacrificed!",
            umax_ramonu_rebirth = "Heart Q Rebirth!",
            umax_festival_climax = "Festival Climax!",
            umax_suit_purify = "Purified!",
            umax_miracle_save = "Miracle Saved!",
            umax_dantsu_inherit = "Inherited!",
            umax_buena_steel = "Steeled!",
            umax_awakened_banner = "Awakened! Signature Form!",
            umax_badge_awakened = "Signature*",
            umax_goldship_invert = "Inverted!",
            umax_cfg_pure_pool = "Pure Uma Joker Pool (128 Umas Only)",
            umax_cfg_awake_voice = "Official CV Awakening Voices (40 Umas)",
            umax_cfg_anim_ssr = "Awakened SSR: ON=HD Shiny Anim / OFF=Pixel Static",
        },
    },
}
