return {
    descriptions = {
        Joker = {
            -- ================================================================
            -- 8 Reworked Base WIP Jokers
            -- ================================================================
            j_uma_transcend = {
                name = "Transcend",
                text = {
                    "Scoring Face cards {C:chips}+35{}/{C:mult}+6{}; shattered Glass",
                    "adds 1 King; {C:green}2X/52{} chance to turn {C:attention}Glass{}",
                },
            },
            j_uma_bouquetd = {
                name = "Curren Bouquetd'or",
                text = {
                    "{C:attention}Face cards{} {C:green}always{} score ({C:chips}+45{}/{C:mult}+9{}); others {C:red}never{}",
                    "2+ scoring Faces give {X:mult,C:white}X1.5{}; 3+ give {X:mult,C:white}X2.0{}",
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
                    "Before play {C:green}#1#/#2#{} to destroy",
                    "an Uma below {C:attention}#6#{} top-3 rate",
                    "for {C:money}#3#x{} value & {X:mult,C:white}+X#4#{} Mult",
                    "{C:inactive}(Now {X:mult,C:white}X#5#{C:inactive} | Targets: {C:attention}#7#{C:inactive})",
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
                    "{C:chips}+#4#{} Chips & {C:mult}+10{} Mult (+2 per streak)",
                    "Same hands: +1 streak, {C:chips}+#3#{} & {C:money}$#1#{}x streak",
                    "Every 2 streak spawns a consumable",
                    "{C:inactive}(Cap #2#x | Streak #5#, Prev #6#)",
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
                    "Scoring Turf/Blossom: {C:chips}+25{} & {C:mult}+4{} (else {C:chips}+30{}/{C:mult}+5{})",
                    "Extra Turf/Blossom spreads 1 more; 3+ gives {X:mult,C:white}X1.6{}",
                    "5 Turf/Blossom give {X:mult,C:white}X#1#{} Mult",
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
                    "Base {C:chips}+45{}/{C:mult}+7{} (seeds 1 Dirt if none);",
                    "{C:attention}#1#+{} scoring Dirt give extra ramp & {C:money}$#2#{}",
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
                    "Base {C:chips}+40{}/{C:mult}+6{}; scoring Mossy gains {C:chips}+#1#{}",
                    "At {C:attention}#2#+{}, {X:mult,C:white}X#3#{} each; EOR Stone -> Mossy",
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
                    "Base {C:chips}+50{}/{C:mult}+9{}; last hand under {C:attention}#1#%{} gives",
                    "{X:mult,C:white}X1.6{} & retriggers cards + left Uma {C:attention}#2#{}x",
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
                    "3+ scoring cards with terrain:",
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
                    "{C:chips}+40{} & {C:mult}+6{} (+10 Chips per Dirt in deck)",
                    "Earn {C:money}$#2#{} per {C:attention}#1#{} Dirt triggers; 3+ suits",
                    "spawns 1 Tarot {C:inactive}(Triggers: #3#)",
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
                    "Scoring Face cards {C:chips}+25{}/{C:mult}+4{} (Kings {C:chips}+55{}/{C:mult}+6{})",
                    "If a Queen is held, all scoring",
                    "Face cards gain {C:mult}+#2#{} Mult",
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
                    "Shattered Glass returns as Heart Q",
                    "Scoring Queens give {C:chips}+30{} & {X:mult,C:white}X#1#{}",
                    "Other scoring {C:hearts}Hearts{} give {C:chips}+30{}",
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
                    "Hands with Lucky or Two Pair",
                    "give {C:mult}+#1#{} Mult & {X:mult,C:white}X1.25{}",
                    "Missed Lucky trigger pays {C:money}$#2#{}",
                },
            },
            j_umax_palmer = {
                name = "Mejiro Palmer",
                text = {
                    "Scoring Hearts/Diamonds: {C:chips}+25{}/{C:mult}+4{}; Flush {X:mult,C:white}X1.6{}",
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
                    "Scoring Diamonds {C:chips}+25{}/{C:mult}+4{} (modified: {X:mult,C:white}X#1#{})",
                    "{X:mult,C:white}+X0.1{} per $10 held (cap X1.8)",
                    "Ending round at $10+ spawns Star/Magician",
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
                    "{C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult per Uma",
                    "with {C:attention}<60%{} historical top-3 rate",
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
                    "{X:mult,C:white}X#1#{} Mult per Uma with {C:attention}75%+{} top-3",
                    "Retriggers {C:attention}1x{} if any teammate",
                    "is debuffed {C:inactive}(Matching: {C:attention}#2#{C:inactive})",
                },
            },
            j_umax_duramente = {
                name = "Duramente",
                text = {
                    "Leftmost Uma wins -> Mult (cap 12: {C:mult}+#1#{})",
                    "Rightmost races x2 -> Chips (cap 40: {C:chips}+#2#{})",
                    "Boss win: {X:mult,C:white}+X#3#{} (1st #6#: +1 slot)",
                    "{C:inactive}({X:mult,C:white}X#4#{C:inactive} | Slots #5#/#6#)",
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
                    "3+ scoring cards with consecutive",
                    "ranks give {C:chips}+#1#{} Chips & {C:mult}+#2#{} Mult",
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
                    "Ranks 6 or lower: {C:chips}+#1#{} Chips & {C:mult}+4{} Mult",
                    "If hand has Ace or 2: {C:mult}+#2#{} Mult",
                    "Both Ace & 2 also give {X:mult,C:white}X1.25{}",
                },
            },
            j_umax_gimlet = {
                name = "Tanino Gimlet",
                text = {
                    "Straight or Full House: destroy",
                    "lowest scoring card and add",
                    "its rank (cap 10) to permanent Mult",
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
                    "Base {C:chips}+35{}/{C:mult}+6{} plus {C:chips}+#1#{}/{C:mult}+#2#{} per consumable",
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
                    "Active weather: {C:chips}+#1#{} & {C:mult}+#2#{} (else +35/+6)",
                    "Changing weather gives next hand {X:mult,C:white}X#3#{}",
                    "{C:inactive}(Weather: #5# | Tailwind: #4#)",
                },
            },
            j_umax_chitose = {
                name = "Sakura Chitose O",
                text = {
                    "Scoring {C:attention}Blossom{} {C:chips}+#1#{}/{C:mult}+#2#{} ({C:attention}Turf{} {C:chips}+25{}/{C:mult}+5{})",
                    "If 1+ Blossom scores, turns 1 plain",
                    "held card into {C:attention}Turf{}",
                },
            },
            j_umax_blast = {
                name = "Blast Onepiece",
                text = {
                    "Base {C:chips}+35{}/{C:mult}+6{}; scoring {C:attention}Dirt/Mossy{} {C:chips}+#1#{}",
                    "In Rain/Typhoon/Sunshower, {C:attention}Mossy{} also {C:mult}+#2#{}",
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
                    "Base {C:chips}+45{}/{C:mult}+6{}; 1st Track/Training/Planet",
                    "used each Blind pays {C:money}$#2#{} & upgrades",
                    "to {C:chips}+90{}/{C:mult}+12{} this Blind {C:inactive}(#3#)",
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
                    "Base {C:chips}+45{}/{C:mult}+8{}; scoring Dirt {C:chips}+25{}/{C:mult}+4{}",
                    "In Boss Blinds or final hand, scoring",
                    "{C:attention}Dirt{} also gives {X:mult,C:white}X#1#{} & {C:money}$#2#{}",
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
                    "Base {C:chips}+45{}/{C:mult}+8{} (seeds 1 Turf if none);",
                    "Turf/Blossom scored -> held Turf/Blossom {X:mult,C:white}X#1#{} (max #2#)",
                },
            },
            j_umax_marilyn = {
                name = "Win Marilyn",
                text = {
                    "Held Face cards give {C:chips}+20{} & {C:mult}+3{}",
                    "If a consumable was used this round, also {X:mult,C:white}X#1#{}",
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
                    "1st hand playing 5 cards: {X:mult,C:white}X#1#{} (else {X:mult,C:white}X1.4{})",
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
            -- ================================================================
            -- Base-Mod Uma Jokers (Concise Synced Localization)
            -- ================================================================
            j_uma_orfevre = {
                name = "Orfevre",
                text = {
                    "Per Uma by {C:attention}Top-3 rate{}:",
                    "{C:chips}<#4#% +#1#C{} · {C:mult}50-99% +#2#M{}",
                    "{X:mult,C:white}#5#% +X#3#{} {C:inactive}(cap X2.8)",
                    "{C:inactive}(Now {C:chips}+#6# {C:mult}+#7# {X:mult,C:white}X#8#{C:inactive})",
                },
            },
            j_uma_dober = {
                name = "Mejiro Dober",
                text = {
                    "{X:mult,C:white}X2.0{} Mult if all Jokers",
                    "are {C:uma_rainbow}Uma{} Jokers",
                },
            },
            j_uma_bakushin = {
                name = "Sakura Bakushin O",
                text = {
                    "{C:uma_col_bakushin}+#3# Speed{} at start, {C:uma_col_bakushin}-#4#{} / {C:attention}#6#{}s",
                    "EOR adds Speed to Mult (cap +45)",
                    "{C:inactive}(Mult {C:mult}+#1#{C:inactive} | Speed {C:uma_col_bakushin}#2#{C:inactive})",
                },
            },
            j_uma_rudolf = {
                name = "Symboli Rudolf",
                text = {
                    "{C:chips}+#1#{} Chips/round; Boss win {C:attention}X#2#{}",
                    "{C:inactive}(Cap +450 | Now {C:chips}+#3#{C:inactive})",
                },
            },
            j_uma_maruzensky = {
                name = "Maruzensky",
                text = {
                    "Double hand size; max hands = {C:blue}#1#{}",
                    "{C:chips}+90{} Chips, {C:mult}+16{} Mult, {X:mult,C:white}X3.0{} Mult",
                },
            },
            j_uma_fuku = {
                name = "Matikanefukukitaru",
                text = {
                    "{C:chips}+45{}/{C:mult}+8{} ({X:mult,C:white}X1.2{} w/ consumable)",
                    "Score {C:attention}#1#x{} Blind -> Tarot+, else Tarot-",
                },
            },
            j_uma_teio = {
                name = "Tokai Teio",
                text = {
                    "{C:chips}+40{} Chips & {X:mult,C:white}X#5#{} Mult; {C:green}#1#/#2#{} self-debuff",
                    "Restores in {C:attention}#3#{} Blind & multiplies {X:mult,C:white}X#6#{}",
                    "{C:inactive}({C:attention}#4#{C:inactive} debuffs left)",
                },
            },
            j_uma_rickey = {
                name = "Copano Rickey",
                text = {
                    "{C:chips}+45{} Chips & {C:mult}+7{} Mult; retriggers",
                    "non-edge {C:attention}Lucky{} & {C:attention}Gold{} cards",
                },
            },
            j_uma_mini = {
                name = "Mini the Lady",
                text = {
                    "{C:chips}+45{} Chips & {C:mult}+8{} Mult; final hand",
                    "under {C:attention}#2#%{} cuts Blind by {C:attention}#1#%",
                },
            },
            j_uma_feno = {
                name = "Fenomeno",
                text = {
                    "{C:dark_edition}+1{} slot; {C:chips}+30{}/{C:mult}+5{} per Uma",
                    "{C:green}1/6{} chance to {X:uma_feno,C:white}Intimidate{} Umas",
                },
            },
            j_uma_agnes = {
                name = "Agnes Digital",
                text = {
                    "Scoring {C:attention}K/J{} become {C:hearts}Heart Q{}",
                    "Scoring Queens give {C:chips}+25{} & {C:mult}+4{}",
                },
            },
            j_uma_vivlos = {
                name = "Vivlos",
                text = {
                    "Scoring cards gain {C:uma_wealth}Wealth{}",
                    "Wealth cards score {X:mult,C:white}X1.25{} Mult",
                },
            },
            j_uma_opera = {
                name = "T.M. Opera O",
                text = {
                    "All Blinds are {C:attention}Bosses{} ({C:red}2X{} / {C:money}$5{})",
                    "Main scoring: {C:chips}+25{} Chips & {C:mult}+4{} Mult",
                },
            },

        },

        -- ====================================================================
        -- 40 Tactical Awakening Tooltips (Progress & Signature Form)
        -- ====================================================================
        Other = {
            umax_awake_prog_teio = {
                name = "Awakening (#1#/#2#)",
                text = { "Survive & recover from debuff 2x" },
            },
            umax_awake_done_teio = {
                name = "Signature: Unyielding Monarch",
                text = {
                    "Immune to breakLeg; absorbs team/card",
                    "debuffs for permanent +X0.35 Mult",
                },
            },
            umax_awake_prog_haru = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: win a Blind after",
                    "playing a non-clearing hand",
                },
            },
            umax_awake_done_haru = {
                name = "Signature: Never Give Up",
                text = {
                    "Dirt always retriggers; +1 extra",
                    "retrigger per failed hand this round",
                },
            },
            umax_awake_prog_bakushin = {
                name = "Awakening (#1#/#2#)",
                text = { "1-shot 4 Blinds in a row" },
            },
            umax_awake_done_bakushin = {
                name = "Signature: Lightspeed Sprint",
                text = {
                    "No Speed decay; per hand left, 1/4 of",
                    "1st card Chips -> perma Mult (cap +18)",
                },
            },
            umax_awake_prog_tamamo = {
                name = "Awakening (#1#/#2#)",
                text = { "Beat a Boss detonating 3+ Bolts" },
            },
            umax_awake_done_tamamo = {
                name = "Signature: White Lightning",
                text = {
                    "Starts each Blind with 1 Bolt;",
                    "detonation seals 1st & last card",
                },
            },
            umax_awake_prog_suzuka = {
                name = "Awakening (#1#/#2#)",
                text = { "4 rounds: 1st-hand or 0-discard win" },
            },
            umax_awake_done_suzuka = {
                name = "Signature: Otherworldly Escape",
                text = {
                    "1st-hand retriggers rise to 2x;",
                    "1-shot grants +2 hand size next round",
                },
            },
            umax_awake_prog_spe = {
                name = "Awakening (#1#/#2#)",
                text = { "3x: clear with 2+ strictly rising hands" },
            },
            umax_awake_done_spe = {
                name = "Signature: Supreme Commander",
                text = {
                    "Rising clears level up 2x;",
                    "last hand main type X(1 + Lvl x 0.1)",
                },
            },
            umax_awake_prog_falco = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: play/hold Dirt or beat",
                    "Ante 2+ Blind (max 1/round)",
                },
            },
            umax_awake_done_falco = {
                name = "Signature: Dirt Idol Star",
                text = {
                    "Scoring Dirt X1.2 & 1/3 chance",
                    "to gain a Wealth sticker",
                },
            },
            umax_awake_prog_amazon = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Score 3 Mossy cards or have a",
                    "Mossy card with +40 perma Chips",
                },
            },
            umax_awake_done_amazon = {
                name = "Signature: Ancient Mossy Queen",
                text = {
                    "EOR plain number 1/2 -> Mossy;",
                    "Mossy +X0.25 per 100 Chips",
                },
            },
            umax_awake_prog_oguri = {
                name = "Awakening (#1#/#2#)",
                text = { "Consume 5 distinct ranks at EOR" },
            },
            umax_awake_done_oguri = {
                name = "Signature: Ashen Beast",
                text = {
                    "Gain rises to +25; transfers eaten",
                    "card mods to highest held card",
                },
            },
            umax_awake_prog_chiyono = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: score Turf/Blossom or",
                    "hold 2+ Turf/Blossom in deck at EOR",
                },
            },
            umax_awake_done_chiyono = {
                name = "Signature: Full Sakura Bloom",
                text = {
                    "Removes 1/hand Bloom cap;",
                    "team X1.15 Chips per 4 Blossoms",
                },
            },
            umax_awake_prog_vodka = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: score Q or a Q with",
                    "+15 permanent Chips",
                },
            },
            umax_awake_done_vodka = {
                name = "Signature: Unrivaled Rebel",
                text = {
                    "Scoring Qs also buff held Qs;",
                    "held Qs give X1.2 Mult",
                },
            },
            umax_awake_prog_bourbon = {
                name = "Awakening (#1#/#2#)",
                text = { "Reach a 4-streak of same-hand clears" },
            },
            umax_awake_done_bourbon = {
                name = "Signature: Cyborg Precision",
                text = {
                    "No 5x cap & 2x payout;",
                    "extra hands convert 1:1 to discards",
                },
            },
            umax_awake_prog_doto = {
                name = "Awakening (#1#/#2#)",
                text = { "Beat 3 Boss Blinds while owned" },
            },
            umax_awake_done_doto = {
                name = "Signature: Sovereign Doto",
                text = {
                    "Boss win adds +5 Chips/+2 Mult;",
                    "retriggers once on Boss Blinds",
                },
            },
            umax_awake_prog_goldship = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Win 4 Blinds with debuff using",
                    "distinct final poker hands",
                },
            },
            umax_awake_done_goldship = {
                name = "Signature: Unsinkable Trickster",
                text = {
                    "Inverts all mimicked Boss debuffs",
                    "into strong positive bonuses",
                },
            },
            umax_awake_prog_seek = {
                name = "Awakening (#1#/#2#)",
                text = { "Hold 3 Pearls or forge Golden Pearl" },
            },
            umax_awake_done_seek = {
                name = "Signature: World Pearl",
                text = {
                    "Forge req drops to 4; with Golden",
                    "Pearl, Pearls +10 Mult & EOR +$2",
                },
            },
            umax_awake_prog_grass = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: discard & win, or",
                    "spend Slipstream stacks",
                },
            },
            umax_awake_done_grass = {
                name = "Signature: Yamato Nadeshiko",
                text = {
                    "Keeps half of spent Slipstream;",
                    "per 5 spent, leftmost gains +15 Chips",
                },
            },
            umax_awake_prog_mcqueen = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: play while holding 2+",
                    "cards of the dominant suit",
                },
            },
            umax_awake_done_mcqueen = {
                name = "Signature: Mejiro Pinnacle",
                text = {
                    "Active on all hands; held matching",
                    "cards also trigger enhancements",
                },
            },
            umax_awake_prog_taishin = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 2 Blinds on last hand under redline" },
            },
            umax_awake_done_taishin = {
                name = "Signature: Lone Shadow",
                text = {
                    "Redline widens to 75%; retriggers",
                    "both left & right adjacent Umas",
                },
            },
            umax_awake_prog_acute = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: play/hold Dirt or win",
                    "with Dirt in deck (Ante 2+ counts)",
                },
            },
            umax_awake_done_acute = {
                name = "Signature: Ageless Dirt Emperor",
                text = {
                    "Held Dirt also boosts global",
                    "Dirt ramp & gives X1.15 Mult",
                },
            },
            umax_awake_prog_condor = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "3 rounds: deck has 1+ Turf/Blossom",
                    "& 1+ Dirt/Mossy (or 3+ total)",
                },
            },
            umax_awake_done_condor = {
                name = "Signature: World Condor",
                text = {
                    "Any mix triggers; auto-converts",
                    "plain cards to smaller terrain",
                },
            },
            umax_awake_prog_kawakami = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: smash a card or score",
                    "2+ Face cards in one hand",
                },
            },
            umax_awake_done_kawakami = {
                name = "Signature: Iron-Fist Princess",
                text = {
                    "Smashes rightmost plain number",
                    "& absorbs its rank as Mult",
                },
            },
            umax_awake_prog_kinghalo = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: score K with Q in play,",
                    "or score 2+ Face cards",
                },
            },
            umax_awake_done_kinghalo = {
                name = "Signature: First-Rate Crown",
                text = {
                    "Scoring K & held Q retrigger each",
                    "other; 1st K adds Heart Q to deck",
                },
            },
            umax_awake_prog_machan = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: destroy a new rank or",
                    "clear with <=3 scoring cards",
                },
            },
            umax_awake_done_machan = {
                name = "Signature: Eternal Memory",
                text = {
                    "Destroys give +X0.15 Mult;",
                    "last card of a rank gives X2",
                },
            },
            umax_awake_prog_ines = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: 1st hand 50%-99%",
                    "or 1st-hand Blind clear",
                },
            },
            umax_awake_done_ines = {
                name = "Signature: Gale Pacemaker",
                text = {
                    "+1 hand size; 50%-99% 1st hand",
                    "gives 2nd hand X2.5 & +$6",
                },
            },
            umax_awake_prog_ticket = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: discard at least once",
                    "or clear with 0 discards left",
                },
            },
            umax_awake_done_ticket = {
                name = "Signature: Derby Passion",
                text = {
                    "0 discards left gives X2.25 Mult;",
                    "each discard +4 perma Chips",
                    "{C:inactive}(Perma {C:chips}+#1#{C:inactive} Chips)",
                },
            },
            umax_awake_prog_rice = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 3 Blinds on Boss or last hand" },
            },
            umax_awake_done_rice = {
                name = "Signature: Black Assassin Hero",
                text = {
                    "No self-debuff; Boss -25% Chips;",
                    "scoring cards rise to X1.3 Mult",
                },
            },
            umax_awake_prog_miracle = {
                name = "Awakening (#1#/#2#)",
                text = { "4 rounds: prob miss or failed hand" },
            },
            umax_awake_done_miracle = {
                name = "Signature: Miracle Reversal",
                text = {
                    "Each miss also compounds X1.25",
                    "on later scoring cards this round",
                },
            },
            umax_awake_prog_verxina = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 3 Blinds with 2nd most-played hand" },
            },
            umax_awake_done_verxina = {
                name = "Signature: Queen's Coronation",
                text = {
                    "1st & 2nd hands get 1.5x boost;",
                    "tied play count gives X1.40 Mult",
                },
            },
            umax_awake_prog_diamond = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: score 2+ Diamonds or",
                    "end round at $12+ / $10 multiple",
                },
            },
            umax_awake_done_diamond = {
                name = "Signature: Shattered Jinx",
                text = {
                    "Modified Diamonds rise to X1.55;",
                    "EOR spawns 1 Negative Tarot",
                },
            },
            umax_awake_prog_tsuyoshi = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "Beat 2 Bosses with 2+ Umas under",
                    "60% historical top-3 rate",
                },
            },
            umax_awake_done_tsuyoshi = {
                name = "Signature: Unbroken Spirit",
                text = {
                    "<60% Umas count as 100% for",
                    "Orfevre / Donna / Kris S / Triple Hall",
                },
            },
            umax_awake_prog_staygold = {
                name = "Awakening (#1#/#2#)",
                text = { "Clear within 100%-120% 4 times" },
            },
            umax_awake_done_staygold = {
                name = "Signature: Golden Journey",
                text = {
                    "Exact clear copies last scoring",
                    "card as Gold into deck",
                },
            },
            umax_awake_prog_windy = {
                name = "Awakening (#1#/#2#)",
                text = { "Hit the Mult branch in 4 rounds" },
            },
            umax_awake_done_windy = {
                name = "Signature: Wild Wind Harvest",
                text = {
                    "Gives BOTH +18 Mult & $2;",
                    "1/4 chance rightmost turns Lucky",
                },
            },
            umax_awake_prog_flash = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 straight unskipped Blinds",
                    "scoring 150%+ each",
                },
            },
            umax_awake_done_flash = {
                name = "Signature: Precision Flash",
                text = {
                    "Overkill cap 16 tiers; +X0.2 per",
                    "+50% over (cap +X1/Blind)",
                },
            },
            umax_awake_prog_pocket = {
                name = "Awakening (#1#/#2#)",
                text = { "Beat 3 Boss Blinds while owned" },
            },
            umax_awake_done_pocket = {
                name = "Signature: Jungle Ruler",
                text = {
                    "Base XMult doubles on non-Boss;",
                    "Boss clear makes next shop packs free",
                },
            },
            umax_awake_prog_ntr = {
                name = "Awakening (#1#/#2#)",
                text = { "Play a Straight in 3 rounds" },
            },
            umax_awake_done_ntr = {
                name = "Signature: Top Road Crown",
                text = {
                    "All Straights count as Straight Flush;",
                    "Straight cards give X1.2 Mult",
                },
            },
            umax_awake_prog_robroy = {
                name = "Awakening (#1#/#2#)",
                text = { "Play all-odd or all-even in 4 rounds" },
            },
            umax_awake_done_robroy = {
                name = "Signature: Heroic Epic",
                text = {
                    "All-odd retriggers scoring cards 1x;",
                    "all-even grants X2.25 Mult",
                },
            },
            umax_awake_prog_sounds = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: 4+ ranks (3+ scoring",
                    "suits or 4 played suits)",
                },
            },
            umax_awake_done_sounds = {
                name = "Signature: Symphony of Earth",
                text = {
                    "Grants X(1 + suits x 0.35) Mult",
                    "based on distinct suits played",
                },
            },
            umax_awake_prog_dantsu = {
                name = "Awakening (#1#/#2#)",
                text = { "3x: clear while holding 1+ enhanced" },
            },
            umax_awake_done_dantsu = {
                name = "Signature: Blazing Legacy",
                text = {
                    "Held enhanced give X1.15 Mult;",
                    "EOR leftmost plain inherits mod",
                },
            },
            umax_awake_prog_kraft = {
                name = "Awakening (#1#/#2#)",
                text = { "4 rounds: use consumable or full slots" },
            },
            umax_awake_done_kraft = {
                name = "Signature: Golden Generation",
                text = {
                    "+1 consumable slot; each held",
                    "consumable grants X1.2 Mult",
                },
            },
            umax_awake_prog_buena = {
                name = "Awakening (#1#/#2#)",
                text = {
                    "4 rounds: trigger held Steel/Gold",
                    "or hold 1+ Steel/Gold in deck",
                },
            },
            umax_awake_done_buena = {
                name = "Signature: Grand Vista Queen",
                text = {
                    "1st hand rightmost plain turns",
                    "perma Steel; held Steel/Gold +20",
                },
            },

            -- ================================================================
            -- V5 Full-Roster 125 New Awakenings (165/165 Total)
            -- ================================================================
            umax_awake_prog_helios = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Clubs/Diamonds in 4 rounds" },
            },
            umax_awake_done_helios = {
                name = "Signature: Party Wave",
                text = { "Scoring Clubs/Diamonds: +14 Chips & X1.07" },
            },
            umax_awake_prog_daiwa = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Q in 4 rounds" },
            },
            umax_awake_done_daiwa = {
                name = "Signature: Crimson No.1",
                text = { "Scoring Q: +18 Chips & X1.12" },
            },
            umax_awake_prog_agnes = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 2+ Face cards in 4 rounds" },
            },
            umax_awake_done_agnes = {
                name = "Signature: All-Track Oshi",
                text = { "Retrigger all scoring Q 1x" },
            },
            umax_awake_prog_turbo = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_turbo = {
                name = "Signature: Full-Boost Turbo",
                text = { "X1.18 Mult; +3 perma Mult/Blind (cap 120)" },
            },
            umax_awake_prog_mambo = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_mambo = {
                name = "Signature: Mambo March",
                text = { "Main: +20 Chips, +5 Mult, X1.23" },
            },
            umax_awake_prog_norn = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_norn = {
                name = "Signature: Kasamatsu Ace",
                text = { "X1.2 Mult; EOR +$1 per Uma" },
            },
            umax_awake_prog_obey = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 4+ cards in 4 rounds" },
            },
            umax_awake_done_obey = {
                name = "Signature: Unmasked Dawn",
                text = { "Scoring cards +1 perma Mult & +10 Chips" },
            },
            umax_awake_prog_fuku = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_fuku = {
                name = "Signature: Great Fortune",
                text = { "X1.3 Mult; Boss win spawns 1 Tarot" },
            },
            umax_awake_prog_love = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Hearts in 4 rounds" },
            },
            umax_awake_done_love = {
                name = "Signature: Crimson Devotion",
                text = { "Scoring Hearts: +11 Chips & X1.09" },
            },
            umax_awake_prog_lilac = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Lucky or win 4x" },
            },
            umax_awake_done_lilac = {
                name = "Signature: Lucky Bloom",
                text = { "Lucky: +25C X1.14; Main X1.18" },
            },
            umax_awake_prog_neo = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_neo = {
                name = "Signature: Cosmic Observer",
                text = { "X(1.2 + hand lvl x 0.08) Mult (cap X1.7)" },
            },
            umax_awake_prog_mini = {
                name = "Awakening (#1#/#2#)",
                text = { "Play last hand or win 4x" },
            },
            umax_awake_done_mini = {
                name = "Signature: Comeback Lady",
                text = { "X1.23 Mult (X1.66 on last hand)" },
            },
            umax_awake_prog_maruzensky = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ 1-shot=2)" },
            },
            umax_awake_done_maruzensky = {
                name = "Signature: Red Supercar",
                text = { "1st hand: X1.45 Mult & retrigger 1st card" },
            },
            umax_awake_prog_ebeyan = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Ace or Dirt in 4 rounds" },
            },
            umax_awake_done_ebeyan = {
                name = "Signature: Desert Sovereign",
                text = { "Scoring Ace/Dirt: +15 Chips & X1.1" },
            },
            umax_awake_prog_vivlos = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_vivlos = {
                name = "Signature: Dubai Heiress",
                text = { "X1.25 (+X0.12 per $15, cap X1.6); EOR +$2" },
            },
            umax_awake_prog_tact = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Turf/Blossom or win 4x" },
            },
            umax_awake_done_tact = {
                name = "Signature: Undefeated Tiara",
                text = { "Turf/Blossom: +15C X1.11; Main X1.2" },
            },
            umax_awake_prog_opera = {
                name = "Awakening (#1#/#2#)",
                text = { "Beat 4 Boss Blinds" },
            },
            umax_awake_done_opera = {
                name = "Signature: Overlord Opera",
                text = { "X1.35 Mult (Boss X1.41); EOR +$3" },
            },
            umax_awake_prog_aruvu = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Clubs in 4 rounds" },
            },
            umax_awake_done_aruvu = {
                name = "Signature: Emerald Empress",
                text = { "Scoring Clubs: +14 Chips & X1.07" },
            },
            umax_awake_prog_belno = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_belno = {
                name = "Signature: Master Cobbler",
                text = { "X1.15 (+X0.1/Uma, cap X1.6)" },
            },
            umax_awake_prog_tachyon = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ prob=2)" },
            },
            umax_awake_done_tachyon = {
                name = "Signature: Tachyon Horizon",
                text = { "Main: +20 Chips, +7 Mult, X1.23" },
            },
            umax_awake_prog_mayano = {
                name = "Awakening (#1#/#2#)",
                text = { "Discard or win 4x" },
            },
            umax_awake_done_mayano = {
                name = "Signature: Top Gun Ace",
                text = { "Main: +20 Chips & X1.3 Mult" },
            },
            umax_awake_prog_festa = {
                name = "Awakening (#1#/#2#)",
                text = { "Beat 2 Boss Blinds" },
            },
            umax_awake_done_festa = {
                name = "Signature: All-In Gambler",
                text = { "Main: +20 Chips, +5 Mult, X1.27" },
            },
            umax_awake_prog_dober = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_dober = {
                name = "Signature: Mejiro Glory",
                text = { "Main: +25 Chips, +7 Mult, X1.16" },
            },
            umax_awake_prog_orfevre = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ Boss=2)" },
            },
            umax_awake_done_orfevre = {
                name = "Signature: Golden Tyrant",
                text = { "Main: +20 Chips, +5 Mult, X1.16" },
            },
            umax_awake_prog_rudolf = {
                name = "Awakening (#1#/#2#)",
                text = { "Beat 2 Boss Blinds" },
            },
            umax_awake_done_rudolf = {
                name = "Signature: Seven-Crown Emperor",
                text = { "X1.35 Mult (Boss X1.36); EOR +$2" },
            },
            umax_awake_prog_g_city = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_g_city = {
                name = "Signature: Runway Star",
                text = { "X1.25 (+X0.12 per $20, cap X1.5); EOR +$2" },
            },
            umax_awake_prog_nature = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_nature = {
                name = "Signature: Bronze Comeback",
                text = { "Main: +25 Chips, +6 Mult, X1.2" },
            },
            umax_awake_prog_air = {
                name = "Awakening (#1#/#2#)",
                text = { "Score enhanced or win 4x" },
            },
            umax_awake_done_air = {
                name = "Signature: Empress Authority",
                text = { "Scoring enhanced: +15C, +2M, X1.06" },
            },
            umax_awake_prog_feno = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_feno = {
                name = "Signature: Iron Black Crown",
                text = { "X1.15 (+X0.09/Uma, cap X1.55)" },
            },
            umax_awake_prog_almond = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 5 cards in 4 rounds" },
            },
            umax_awake_done_almond = {
                name = "Signature: Nine-Crown Myth",
                text = { "Main: +25 Chips, +5 Mult, X1.29" },
            },
            umax_awake_prog_donna = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_donna = {
                name = "Signature: Iron Lady",
                text = { "Main: +20 Chips, +4 Mult, X1.23" },
            },
            umax_awake_prog_casino = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_casino = {
                name = "Signature: Vegas High Roller",
                text = { "Main: +20 Chips, +5 Mult, X1.25" },
            },
            umax_awake_prog_rickey = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Lucky/Gold or win 4x" },
            },
            umax_awake_done_rickey = {
                name = "Signature: Feng Shui Fortune",
                text = { "Lucky/Gold: +20C X1.11; Main X1.2; EOR +$2" },
            },
            umax_awake_prog_desire = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_desire = {
                name = "Signature: Scarlet Desire",
                text = { "Main: +25 Chips, +6 Mult, X1.23" },
            },
            umax_awake_prog_creek = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_creek = {
                name = "Signature: Gentle Radiance",
                text = { "X1.25 (+X0.11/Common, cap X1.7)" },
            },
            umax_awake_prog_bouquetd = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 2+ Face cards in 4 rounds" },
            },
            umax_awake_done_bouquetd = {
                name = "Signature: Golden Bouquet",
                text = { "Scoring Faces: +15C, +3M, X1.07" },
            },
            umax_awake_prog_transcend = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 2+ Face cards in 4 rounds" },
            },
            umax_awake_done_transcend = {
                name = "Signature: Overclock Break",
                text = { "Glass: +20C X1.11; Main X1.23" },
            },
            umax_awake_prog_curren = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 2+ Face cards in 4 rounds" },
            },
            umax_awake_done_curren = {
                name = "Signature: Cute Supremacy",
                text = { "Scoring Faces: +12C, +2M, X1.09" },
            },
            umax_awake_prog_nishino = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Turf/Blossom or win 4x" },
            },
            umax_awake_done_nishino = {
                name = "Signature: Spring Blossom",
                text = { "Turf/Blossom: +15C X1.1; Main X1.23" },
            },
            umax_awake_prog_laurel = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Blossom/Turf or win 4x" },
            },
            umax_awake_done_laurel = {
                name = "Signature: Laurel Sakura",
                text = { "Blossom/Turf: +20C X1.12; Main X1.25" },
            },
            umax_awake_prog_inari = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Dirt/Mossy or win 4x" },
            },
            umax_awake_done_inari = {
                name = "Signature: Edo Champion",
                text = { "Dirt/Mossy: +20C X1.11; Main X1.23" },
            },
            umax_awake_prog_seiun = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ 1-shot=2)" },
            },
            umax_awake_done_seiun = {
                name = "Signature: Trickster Breeze",
                text = { "1st hand: X1.34 Mult & retrigger 1st card" },
            },
            umax_awake_prog_cafe = {
                name = "Awakening (#1#/#2#)",
                text = { "Discard or win 4x" },
            },
            umax_awake_done_cafe = {
                name = "Signature: Phantom Espresso",
                text = { "Scoring Spades/Clubs: +11 Chips & X1.07" },
            },
            umax_awake_prog_cb = {
                name = "Awakening (#1#/#2#)",
                text = { "Play last hand or win 4x" },
            },
            umax_awake_done_cb = {
                name = "Signature: Free Triple Crown",
                text = { "X1.23 Mult (X1.69 on last hand)" },
            },
            umax_awake_prog_fuji = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Turf/Blossom or win 4x" },
            },
            umax_awake_done_fuji = {
                name = "Signature: Miracle Stage",
                text = { "1st hand: X1.29 Mult & retrigger 1st card" },
            },
            umax_awake_prog_bamboo = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Dirt/Stone/Mossy or win 4x" },
            },
            umax_awake_done_bamboo = {
                name = "Signature: Iron Discipline",
                text = { "Dirt/Stone/Mossy: +20C X1.11; Main X1.2" },
            },
            umax_awake_prog_akebono = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 5 cards in 4 rounds" },
            },
            umax_awake_done_akebono = {
                name = "Signature: Yokozuna Feast",
                text = { "Main: +35 Chips, +6 Mult, X1.23" },
            },
            umax_awake_prog_tarumae = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Dirt or win 4x" },
            },
            umax_awake_done_tarumae = {
                name = "Signature: Tomakomai Star",
                text = { "Dirt: +15C X1.12; Main X1.23; EOR +$2" },
            },
            umax_awake_prog_taiki = {
                name = "Awakening (#1#/#2#)",
                text = { "Score enhanced or win 4x" },
            },
            umax_awake_done_taiki = {
                name = "Signature: Mile Sovereign",
                text = { "Scoring enhanced: +15C, +3M, X1.07" },
            },
            umax_awake_prog_biko = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Turf/Blossom or win 4x" },
            },
            umax_awake_done_biko = {
                name = "Signature: Carrot Ranger EX",
                text = { "Scoring cards +7 perma Chips; X1.2 Mult" },
            },
            umax_awake_prog_biwa = {
                name = "Awakening (#1#/#2#)",
                text = { "Score a Face card in 4 rounds" },
            },
            umax_awake_done_biwa = {
                name = "Signature: Precision Theory",
                text = { "Main: +30 Chips, +6 Mult, X1.2" },
            },
            umax_awake_prog_sweep = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_sweep = {
                name = "Signature: True Witchcraft",
                text = { "X1.27 Mult; Boss win spawns 1 Tarot" },
            },
            umax_awake_prog_fine = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Q/K in 4 rounds" },
            },
            umax_awake_done_fine = {
                name = "Signature: Royal Grace",
                text = { "Scoring Q/K: +15 Chips & X1.1; EOR +$2" },
            },
            umax_awake_prog_sirius = {
                name = "Awakening (#1#/#2#)",
                text = { "Score exact 3 or win 4x" },
            },
            umax_awake_done_sirius = {
                name = "Signature: Sirius Blaze",
                text = { "Main: +20 Chips, +5 Mult, X1.27" },
            },
            umax_awake_prog_ramonu = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Q in 4 rounds" },
            },
            umax_awake_done_ramonu = {
                name = "Signature: Immortal Tiara",
                text = { "Retrigger scoring Q 1x; X1.5 Mult" },
            },
            umax_awake_prog_katsuragi = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ 1-shot=2)" },
            },
            umax_awake_done_katsuragi = {
                name = "Signature: Japan Cup Ace",
                text = { "1st hand: X1.31 Mult & retrigger 1st card" },
            },
            umax_awake_prog_ikuno = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_ikuno = {
                name = "Signature: Iron Runner",
                text = { "X1.23 Mult; +12 perma Chips/Blind (cap 400)" },
            },
            umax_awake_prog_ryan = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 4+ cards in 4 rounds" },
            },
            umax_awake_done_ryan = {
                name = "Signature: Iron Muscle",
                text = { "X1.23 Mult; +3 perma Mult/Blind (cap 120)" },
            },
            umax_awake_prog_ayabe = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_ayabe = {
                name = "Signature: Vega Starlight",
                text = { "X1.25 Mult (X1.6 on last hand)" },
            },
            umax_awake_prog_kitasan = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ Boss=2)" },
            },
            umax_awake_done_kitasan = {
                name = "Signature: Grand Festival",
                text = { "Main: +25 Chips, +7 Mult, X1.23" },
            },
            umax_awake_prog_shakur = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 3+ cards in 4 rounds" },
            },
            umax_awake_done_shakur = {
                name = "Signature: Logic Singularity",
                text = { "Main: +30 Chips, +5 Mult, X1.23" },
            },
            umax_awake_prog_palmer = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Hearts/Diamonds in 4 rounds" },
            },
            umax_awake_done_palmer = {
                name = "Signature: Frontline Gale",
                text = { "Scoring Hearts/Diamonds: +12 Chips & X1.07" },
            },
            umax_awake_prog_cheval = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Spades in 4 rounds" },
            },
            umax_awake_done_cheval = {
                name = "Signature: Azure Grand Prix",
                text = { "Scoring Spades: +14 Chips & X1.08" },
            },
            umax_awake_prog_bright = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 1-2 cards or win 4x" },
            },
            umax_awake_done_bright = {
                name = "Signature: Serene Brightness",
                text = { "Held cards +10 Chips; Main X1.2" },
            },
            umax_awake_prog_ardan = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Hearts in 4 rounds" },
            },
            umax_awake_done_ardan = {
                name = "Signature: Crystal Heart",
                text = { "Scoring Hearts: +13 Chips & X1.08" },
            },
            umax_awake_prog_dream = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_dream = {
                name = "Signature: Dream Odyssey",
                text = { "Retrigger 1st 2 cards 1x; X1.18 Mult" },
            },
            umax_awake_prog_jordan = {
                name = "Awakening (#1#/#2#)",
                text = { "Reroll shop or win 4x" },
            },
            umax_awake_done_jordan = {
                name = "Signature: Trendsetter Dash",
                text = { "X1.23 Mult; +12 perma Chips/Blind (cap 400)" },
            },
            umax_awake_prog_yukino = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_yukino = {
                name = "Signature: Morioka Snow",
                text = { "X1.25 (+X0.12/Common, cap X1.65)" },
            },
            umax_awake_prog_yaeno = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_yaeno = {
                name = "Signature: Invincible Stance",
                text = { "Main: +30 Chips, +6 Mult, X1.2" },
            },
            umax_awake_prog_crown = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_crown = {
                name = "Signature: Crown Majesty",
                text = { "X1.25 (+X0.11 per $15, cap X1.6); EOR +$2" },
            },
            umax_awake_prog_kriss = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ Boss=2)" },
            },
            umax_awake_done_kriss = {
                name = "Signature: Obsidian Lance",
                text = { "Main: +20 Chips, +4 Mult, X1.16" },
            },
            umax_awake_prog_duramente = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ Boss=2)" },
            },
            umax_awake_done_duramente = {
                name = "Signature: Sovereign Duet",
                text = { "Main: +25 Chips, +6 Mult, X1.18" },
            },
            umax_awake_prog_marvelous = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ prob=2)" },
            },
            umax_awake_done_marvelous = {
                name = "Signature: Marvelous World",
                text = { "Main: +25 Chips, +6 Mult, X1.23" },
            },
            umax_awake_prog_messiah = {
                name = "Awakening (#1#/#2#)",
                text = { "Beat 2 Boss Blinds" },
            },
            umax_awake_done_messiah = {
                name = "Signature: Dawn Messiah",
                text = { "X1.35 Mult (Boss X1.39); EOR +$2" },
            },
            umax_awake_prog_ksmiracle = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_ksmiracle = {
                name = "Signature: Wings of Miracle",
                text = { "Main: +25 Chips, +5 Mult, X1.27" },
            },
            umax_awake_prog_chrono = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ prob=2)" },
            },
            umax_awake_done_chrono = {
                name = "Signature: Genesis Chronicle",
                text = { "Main: +20 Chips, +6 Mult, X1.25" },
            },
            umax_awake_prog_brian = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ Boss=2)" },
            },
            umax_awake_done_brian = {
                name = "Signature: Shadow Triple Crown",
                text = { "Main: +30 Chips, +7 Mult, X1.2" },
            },
            umax_awake_prog_calstone = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 3+ cards in 4 rounds" },
            },
            umax_awake_done_calstone = {
                name = "Signature: Light-Speed Straight",
                text = { "Main: +30 Chips, +6 Mult, X1.23" },
            },
            umax_awake_prog_durandal = {
                name = "Awakening (#1#/#2#)",
                text = { "Score rank <=6 in 4 rounds" },
            },
            umax_awake_done_durandal = {
                name = "Signature: Sacred Blade",
                text = { "Scoring <=6: +15 Chips & X1.08" },
            },
            umax_awake_prog_gimlet = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 4+ cards in 4 rounds" },
            },
            umax_awake_done_gimlet = {
                name = "Signature: Breaker Hammer",
                text = { "X1.27 Mult; +4 perma Mult/Blind (cap 120)" },
            },
            umax_awake_prog_tapdance = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 4+ cards in 4 rounds" },
            },
            umax_awake_done_tapdance = {
                name = "Signature: Jazz Frontrunner",
                text = { "Main: +25 Chips, +5 Mult, X1.27" },
            },
            umax_awake_prog_noreason = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 3+ cards in 4 rounds" },
            },
            umax_awake_done_noreason = {
                name = "Signature: Satsuki Storm",
                text = { "Scoring cards +8 perma Chips; X1.23 Mult" },
            },
            umax_awake_prog_lovesonly = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 5 cards in 4 rounds" },
            },
            umax_awake_done_lovesonly = {
                name = "Signature: World's Beloved",
                text = { "Main: +30 Chips, +6 Mult, X1.27" },
            },
            umax_awake_prog_cesario = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_cesario = {
                name = "Signature: Dual Oaks Queen",
                text = { "X1.18 Mult; +10 perma Chips/Blind (cap 400)" },
            },
            umax_awake_prog_pandora = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_pandora = {
                name = "Signature: Box of Hope",
                text = { "Scoring cards +7 perma Chips; X1.2 Mult" },
            },
            umax_awake_prog_espoir = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_espoir = {
                name = "Signature: Sandstorm Hope",
                text = { "X1.3 Mult; Boss win spawns 1 Track" },
            },
            umax_awake_prog_furioso = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_furioso = {
                name = "Signature: NAR Sovereign",
                text = { "Held cards +12 Chips; Main X1.25" },
            },
            umax_awake_prog_winvar = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_winvar = {
                name = "Signature: Relentless Silver",
                text = { "X1.32 Mult; Boss win spawns 1 Tarot" },
            },
            umax_awake_prog_zephyr = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ weather=2)" },
            },
            umax_awake_done_zephyr = {
                name = "Signature: Zephyr Gale",
                text = { "Main: +30 Chips, +6 Mult, X1.25" },
            },
            umax_awake_prog_chitose = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Blossom/Turf or win 4x" },
            },
            umax_awake_done_chitose = {
                name = "Signature: Chitose Sakura",
                text = { "Blossom/Turf: +20C X1.11; Main X1.25" },
            },
            umax_awake_prog_blast = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Dirt/Mossy or win 4x" },
            },
            umax_awake_done_blast = {
                name = "Signature: Heavy Cannon",
                text = { "Dirt/Mossy: +20C X1.11; Main X1.25" },
            },
            umax_awake_prog_believe = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 4+ cards in 4 rounds" },
            },
            umax_awake_done_believe = {
                name = "Signature: Sprint Belief",
                text = { "Main: +35 Chips, +7 Mult, X1.27" },
            },
            umax_awake_prog_genuine = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Hearts in 4 rounds" },
            },
            umax_awake_done_genuine = {
                name = "Signature: Pure Crimson",
                text = { "Scoring Hearts: +15 Chips & X1.09" },
            },
            umax_awake_prog_daringheart = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 4+ cards in 4 rounds" },
            },
            umax_awake_done_daringheart = {
                name = "Signature: Crimson-Noir Heart",
                text = { "Main: +35 Chips, +7 Mult, X1.25" },
            },
            umax_awake_prog_meek = {
                name = "Awakening (#1#/#2#)",
                text = { "Score sealed or win 4x" },
            },
            umax_awake_done_meek = {
                name = "Signature: Happy Full-Throttle",
                text = { "Sealed: +20C X1.1; Main X1.23" },
            },
            umax_awake_prog_glasse = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_glasse = {
                name = "Signature: Bittersweet Bloom",
                text = { "X1.25 Mult; +18 perma Chips/Blind (cap 400)" },
            },
            umax_awake_prog_cocon = {
                name = "Awakening (#1#/#2#)",
                text = { "Score sealed or win 4x" },
            },
            umax_awake_done_cocon = {
                name = "Signature: Starlight Cocon",
                text = { "Sealed: +20C X1.11; Main X1.23" },
            },
            umax_awake_prog_rigantona = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 1-2 cards or win 4x" },
            },
            umax_awake_done_rigantona = {
                name = "Signature: Still Readiness",
                text = { "Held cards +11 Chips; Main X1.25" },
            },
            umax_awake_prog_sonon = {
                name = "Awakening (#1#/#2#)",
                text = { "Discard or win 4x" },
            },
            umax_awake_done_sonon = {
                name = "Signature: Elfie Surge",
                text = { "1st hand: X1.29 Mult & retrigger 1st card" },
            },
            umax_awake_prog_sugarlights = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_sugarlights = {
                name = "Signature: Optical Lab",
                text = { "X1.27 Mult; Boss win spawns 1 Training" },
            },
            umax_awake_prog_saintlite = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_saintlite = {
                name = "Signature: First Triple Crown",
                text = { "X1.18 Mult; +10 perma Chips/Blind (cap 400)" },
            },
            umax_awake_prog_speedsymboli = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ 1-shot=2)" },
            },
            umax_awake_done_speedsymboli = {
                name = "Signature: Symboli Gale",
                text = { "1st hand: X1.31 Mult & retrigger 1st card" },
            },
            umax_awake_prog_northflight = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ weather=2)" },
            },
            umax_awake_done_northflight = {
                name = "Signature: Northern Flight",
                text = { "Turf/Blossom: +20C X1.12; Main X1.27" },
            },
            umax_awake_prog_ruby = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Hearts/Diamonds in 4 rounds" },
            },
            umax_awake_done_ruby = {
                name = "Signature: Splendid Ruby",
                text = { "Scoring Hearts/Diamonds: +14 Chips & X1.09" },
            },
            umax_awake_prog_royce = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 3+ cards in 4 rounds" },
            },
            umax_awake_done_royce = {
                name = "Signature: Ultimate Aesthetics",
                text = { "Main: +30 Chips, +6 Mult, X1.27" },
            },
            umax_awake_prog_bubblegum = {
                name = "Awakening (#1#/#2#)",
                text = { "Score sealed or win 4x" },
            },
            umax_awake_done_bubblegum = {
                name = "Signature: Bubblegum Miracle",
                text = { "Sealed: +25C X1.11; Main X1.25" },
            },
            umax_awake_prog_kiseki = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ weather=2)" },
            },
            umax_awake_done_kiseki = {
                name = "Signature: Miracle Downpour",
                text = { "Dirt/Mossy: +20C X1.12; Main X1.27" },
            },
            umax_awake_prog_marche = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Dirt or win 4x" },
            },
            umax_awake_done_marche = {
                name = "Signature: Lorraine Miracle",
                text = { "Dirt: +20C X1.14; Main X1.27" },
            },
            umax_awake_prog_logotype = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 5 cards in 4 rounds" },
            },
            umax_awake_done_logotype = {
                name = "Signature: Straight Emblem",
                text = { "Main: +35 Chips, +7 Mult, X1.29" },
            },
            umax_awake_prog_rosekingdom = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Hearts in 4 rounds" },
            },
            umax_awake_done_rosekingdom = {
                name = "Signature: Rose Empire",
                text = { "Scoring Hearts: +16 Chips & X1.09" },
            },
            umax_awake_prog_rulership = {
                name = "Awakening (#1#/#2#)",
                text = { "Score sealed or win 4x" },
            },
            umax_awake_done_rulership = {
                name = "Signature: Sovereign Rule",
                text = { "Sealed: +20C X1.12; Main X1.25" },
            },
            umax_awake_prog_phala = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Blossom/Turf or win 4x" },
            },
            umax_awake_done_phala = {
                name = "Signature: Orchid Radiance",
                text = { "Held cards +12 Chips; Main X1.25" },
            },
            umax_awake_prog_marilyn = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_marilyn = {
                name = "Signature: Vase Triumph",
                text = { "Scoring Faces: +15C, +3M, X1.09" },
            },
            umax_awake_prog_venus = {
                name = "Awakening (#1#/#2#)",
                text = { "Beat 2 Boss Blinds" },
            },
            umax_awake_done_venus = {
                name = "Signature: L'Arc Starlight",
                text = { "X1.35 Mult (Boss X1.44); EOR +$3" },
            },
            umax_awake_prog_godolphin = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_godolphin = {
                name = "Signature: Goddess of Wisdom",
                text = { "Held cards +15 Chips; Main X1.27" },
            },
            umax_awake_prog_byerley = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_byerley = {
                name = "Signature: Goddess of Valor",
                text = { "X1.15 (+X0.11/Uma, cap X1.7)" },
            },
            umax_awake_prog_samson = {
                name = "Awakening (#1#/#2#)",
                text = { "Score Mossy/Stone or win 4x" },
            },
            umax_awake_done_samson = {
                name = "Signature: Monolith King",
                text = { "Mossy/Stone: +25C X1.14; Main X1.3" },
            },
            umax_awake_prog_gran = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ weather=2)" },
            },
            umax_awake_done_gran = {
                name = "Signature: Grand Encore",
                text = { "Retrigger 1st 2 cards 1x; X1.24 Mult" },
            },
            umax_awake_prog_epiphaneia = {
                name = "Awakening (#1#/#2#)",
                text = { "Score sealed or win 4x" },
            },
            umax_awake_done_epiphaneia = {
                name = "Signature: Divine Revelation",
                text = { "Sealed: +25C X1.12; Main X1.29" },
            },
            umax_awake_prog_victoire = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 4+ cards in 4 rounds" },
            },
            umax_awake_done_victoire = {
                name = "Signature: Dubai World Cup",
                text = { "Scoring cards +10 perma Chips; X1.29 Mult" },
            },
            umax_awake_prog_efforia = {
                name = "Awakening (#1#/#2#)",
                text = { "Win 4 Blinds" },
            },
            umax_awake_done_efforia = {
                name = "Signature: Rising Crown",
                text = { "Main: +30 Chips, +7 Mult, X1.29" },
            },
            umax_awake_prog_titleholder = {
                name = "Awakening (#1#/#2#)",
                text = { "Win Blinds: 4 pts (Ante 2+ 1-shot=2)" },
            },
            umax_awake_done_titleholder = {
                name = "Signature: Spring Shield",
                text = { "1st hand: X1.38 Mult & retrigger 1st card" },
            },
            umax_awake_prog_haiseiko = {
                name = "Awakening (#1#/#2#)",
                text = { "Use consumable or win 4x" },
            },
            umax_awake_done_haiseiko = {
                name = "Signature: People's Idol",
                text = { "X1.35 Mult (Boss X1.41); EOR +$4" },
            },
            umax_awake_prog_maurice = {
                name = "Awakening (#1#/#2#)",
                text = { "Score 5 cards in 4 rounds" },
            },
            umax_awake_done_maurice = {
                name = "Signature: Asian Mile King",
                text = { "Retrigger 1st 2 cards 1x; X1.3 Mult" },
            },
            umax_awake_prog_darley = {
                name = "Awakening (#1#/#2#)",
                text = { "Score sealed or win 4x" },
            },
            umax_awake_done_darley = {
                name = "Signature: Ancestral Goddess",
                text = { "Sealed: +25C X1.12; Main X1.34" },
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

            -- Top-3 Rate Live Hints, Roster Tooltips & Keyword Explanations
            umax_top3_info = {
                name = "Race Record · Top-3 #1#",
                text = {
                    "1st:{C:attention}#2#{} 2nd:{C:attention}#3#{} 3rd:{C:attention}#4#{} ({C:attention}#5#{} races)",
                    "{C:inactive}#6#{}",
                },
            },
            umax_top3_info_renamed = {
                name = "Race Record · Top-3 #1#",
                text = {
                    "(#6#) {C:attention}#2#-#3#-#4#{} / {C:attention}#5#{} races",
                    "{C:inactive}#7#{}",
                },
            },
            umax_top3_info_none = {
                name = "Race Record · None",
                text = {
                    "No historical race record",
                    "{C:inactive}#1#{}",
                },
            },
            umax_top3_roster_empty = {
                name = "#1#",
                text = { "{C:inactive}No Uma Jokers on board{}" },
            },
            umax_top3_roster_1 = {
                name = "#1#",
                text = {
                    "{C:green}#2#(#3#){}: #4#",
                    "{C:inactive}#5#(#6#): #7#{}",
                },
            },
            umax_top3_roster_2 = {
                name = "#1#",
                text = {
                    "{C:green}#2#(#3#){}: #4#",
                    "  #5#",
                    "{C:inactive}#6#(#7#): #8#{}",
                },
            },
            umax_top3_orfevre = {
                name = "Board Top-3 Tiers",
                text = {
                    "{X:mult,C:white}100%{} (+X1.3): #2# {C:inactive}(#1#){}",
                    "{C:mult}50-99%{} (+6M): #4# {C:inactive}(#3#){}",
                    "{C:chips}<50%{} (+25C): #6# {C:inactive}(#5#){}",
                },
            },
            umax_top3_duramente = {
                name = "Active Targets",
                text = {
                    "Left: #1# ({C:attention}#2#{}W -> {C:mult}+#3#{}M)",
                    "Right: #4# ({C:attention}#5#{}R -> {C:chips}+#6#{}C)",
                },
            },
        },

        Back = {
            b_umax_tracen_season = {
                name = "Tracen Raising Deck",
                text = {
                    "{C:red}-1{} Joker slot; {C:umax_awake}Draft{} & {C:umax_train}Speed{}",
                    "Training grows {C:umax_train}Uma stats{} & Awakening",
                    "(Ante 2+); high req (5+) {C:attention}-1{}",
                    "1/2 Awake: {C:attention}+1C / +1J{} (reclaim 5th)",
                    "3+ Awake: {X:mult,C:white}X1.10{} each (max 3)",
                },
            },
            b_umax_dual_track = {
                name = "Dual Track Weather Deck",
                text = {
                    "Start w/ {C:umax_track}2 Turf/2 Dirt{},",
                    "{C:umax_track}Monitor{} & 1 random {C:umax_sun}Sunny{}/{C:umax_rain}Rain{}",
                    "Each Ante rolls Sun or Rain",
                    "Opposed terrain only {C:red}-5{} Chips",
                    "{C:umax_gold}Sunshower{} clears debuff & {X:mult,C:white}X1.5{}",
                },
            },
            b_umax_four_styles = {
                name = "Tactical Bounty Deck",
                text = {
                    "{C:red}No interest{}; pick 1 of 4",
                    "styles as a {C:attention}persistent Emblem{}",
                    "Matching-style Umas appear {C:attention}2X{}",
                    "in shop; Bounties scale {C:money}Emblem{}",
                    "and advance Awakening",
                },
            },
            b_umax_spark_bloodline = {
                name = "Bloodline Spark Deck",
                text = {
                    "Start {C:money}+$5{}; 4x {C:attention}1*{} Sparks ({C:chips}+45{})",
                    "Start with {C:attention}Posterity & Pedigree{} (2X)",
                    "Scoring Sparks grant {C:chips}+10*{} Chips",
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
                    "1 plain held card; Ante 2+ advance",
                    "Awakening {C:attention}+1{} (Ante 1: {C:money}+$4{})",
                },
            },
        },

        umax_tactic = {
            c_umax_tactic_front = {
                name = "Front Emblem",
                text = {
                    "{C:attention}Keep & boost Front Umas{}: 1st hand",
                    "0 disc retrig {C:attention}#1#{} & {X:mult,C:white}X#2#{}; later {C:chips}+25{}/{C:mult}+3{}",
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
                    "{C:attention}Keep & boost Late Umas{}: each disc",
                    "grants {C:chips}+#1#{} & {X:mult,C:white}+X#2#{} next (max 4)",
                    "Bounty: disc 4+ {C:money}$#3#{} (B {C:money}$#4#{})",
                    "{C:inactive}(Won #5#; every 2: Awake +1)",
                },
            },
            c_umax_tactic_end = {
                name = "End-Closer Emblem",
                text = {
                    "{C:attention}Keep & boost End Umas{}: H-1 {X:mult,C:white}X#1#{}",
                    "Last {X:mult,C:white}X#2#{}; miss gives left +20",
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
                    "{C:umax_awake}Awakened{} or {C:attention}#1#%+{} top-3 Umas",
                    "each give {X:mult,C:white}X#2#{} Mult on scoring",
                    "{C:inactive}(Active: {C:attention}#3#{C:inactive})",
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
            umax_weather_eff_heatwave = "Turf+28 X1.2; H3 -1 hand",
            umax_weather_eff_rain = "Dirt+4 no debuff; Moss+28",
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
            umax_badge_top3_prefix = "Top-3",
            umax_badge_top3_none = "No Record",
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
            umax_cfg_pure_pool = "Pure Uma Joker Pool (165 Umas Only)",
            umax_cfg_awake_voice = "Official CV Awakening Voices (161 Umas)",
            umax_cfg_anim_ssr = "Awakened SSR: ON=HD Shiny Anim / OFF=Pixel Static",
        },
    },
}
