#!/usr/bin/env python3
"""Audit exact full roster (all base + UmaSeasonExpanded jokers) and match against official SSR/SR Support Cards."""
from __future__ import annotations
import json, pathlib, re, urllib.request

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
MOD = WS / "UmaSeasonExpanded"
BASE = WS / "reference_base_mod" / "CallMeJoel-UmaJokers"
PACK = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\4d0a9753-6258-4a76-b037-16153bb8e6a5\scratch\uma_official_pack")

def norm(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", s.lower())

# 1. Excluded keys
core = (MOD / "src" / "core.lua").read_text(encoding="utf-8")
excl = set(re.findall(r"j_[a-z0-9_]+", re.search(r"UmaX\.EXCLUDED_JOKER_KEYS\s*=\s*\{([\s\S]*?)\}", core).group(1)))

# 2. Parse localization names
def parse_loc_names(path: pathlib.Path) -> dict[str, str]:
    txt = path.read_text(encoding="utf-8", errors="ignore")
    out = {}
    for m in re.finditer(r"(j_uma[x]?_[a-z0-9_]+)\s*=\s*\{\s*name\s*=\s*\"([^\"]+)\"", txt):
        out[m.group(1)] = m.group(2)
    return out

en_names = {}
en_names.update(parse_loc_names(BASE / "localization" / "en-us.lua"))
en_names.update(parse_loc_names(MOD / "localization" / "en-us.lua"))
zh_names = {}
zh_names.update(parse_loc_names(BASE / "localization" / "zh_CN.lua"))
zh_names.update(parse_loc_names(MOD / "localization" / "zh_CN.lua"))

# 3. Parse ALL base mod jokers (including jokers.lua and fuku.lua or any SMODS.Joker)
base_keys = []
for p in sorted(BASE.rglob("*.lua")):
    t = p.read_text(encoding="utf-8", errors="ignore")
    for m in re.finditer(r"SMODS\.Joker\s*[\(\{]([\s\S]{0,600})", t):
        km = re.search(r"key\s*=\s*['\"]([a-z0-9_]+)['\"]", m.group(1))
        if km:
            k = "j_uma_" + km.group(1)
            if k not in base_keys:
                base_keys.append(k)

# Also check en-us.lua in BASE for any j_uma_* we might have missed
base_loc_keys = [k for k in parse_loc_names(BASE / "localization" / "en-us.lua") if k.startswith("j_uma_")]
for k in base_loc_keys:
    if k not in base_keys:
        print("  [BASE LOC ONLY]", k, en_names.get(k))

# 4. Parse ALL mod jokers (SMODS.Joker, reg_v2_joker, reg_v4_joker, reg_legacy_joker, etc.)
mod_keys = []
for fn in ["jokers_legacy_13.lua", "jokers_p1_p4.lua", "jokers_p5_p8.lua", "jokers_v4_37.lua"]:
    t = (MOD / "src" / fn).read_text(encoding="utf-8")
    for m in re.finditer(r"(?:SMODS\.Joker|reg_[a-z0-9_]*joker)\s*\(\s*\{([\s\S]{0,500})", t):
        km = re.search(r"key\s*=\s*['\"]([a-z0-9_]+)['\"]", m.group(1))
        if km:
            k = "j_umax_" + km.group(1)
            if k not in mod_keys:
                mod_keys.append(k)

active_base = [k for k in base_keys if k not in excl]
all_keys = active_base + mod_keys

awake_txt = (MOD / "src" / "awakening_engine.lua").read_text(encoding="utf-8")
awake_block = re.search(r"UmaX\.AWAKENING_DEFS\s*=\s*\{([\s\S]*?)\n\}", awake_txt).group(1)
awake_keys = re.findall(r"^\s+(j_uma[x]?_[a-z0-9_]+)\s*=\s*\{", awake_block, re.M)
awake_set = set(awake_keys)

print(f"Base total={len(base_keys)}, excluded={sorted(excl)}, active_base={len(active_base)}")
print(f"Mod total={len(mod_keys)}, GRAND TOTAL ACTIVE={len(all_keys)}, EXISTING AWAKE={len(awake_keys)}")
pending = [k for k in all_keys if k not in awake_set]
print(f"PENDING AWAKENINGS={len(pending)}")

# 5. Match against support_cards_parsed.json
by_char = json.loads((PACK / "support_cards_parsed.json").read_text(encoding="utf-8"))
char_norm_map = {norm(cn): cn for cn in by_char}

# Known spelling aliases between Balatro mod EN names and umamusu.wiki names
NAME_ALIASES = {
    "j_uma_goldship": "Gold Ship",
    "j_uma_maruzensky": "Maruzensky",
    "j_uma_chiyono": "Sakura Chiyono O",
    "j_uma_seek": "Seeking the Pearl",
    "j_uma_twin": "Twin Turbo",
    "j_uma_tannhauser": "Matikanetannhauser",
    "j_uma_fukukitaru": "Matikanefukukitaru",
    "j_uma_mayano": "Mayano Top Gun",
    "j_uma_kawakami": "Kawakami Princess",
    "j_uma_curren": "Curren Chan",
    "j_uma_creek": "Super Creek",
    "j_uma_rudolf": "Symboli Rudolf",
    "j_uma_opera": "TM Opera O",
    "j_uma_tachyon": "Agnes Tachyon",
    "j_uma_digital": "Agnes Digital",
    "j_uma_scarlet": "Daiwa Scarlet",
    "j_uma_biwa": "Biwa Hayahide",
    "j_uma_nature": "Nice Nature",
    "j_uma_groove": "Air Groove",
    "j_uma_flower": "Nishino Flower",
    "j_uma_laurel": "Sakura Laurel",
    "j_uma_helio": "Daitaku Helios",
    "j_uma_helios": "Daitaku Helios",
    "j_uma_kiseki": "Fuji Kiseki",
    "j_uma_falcon": "Smart Falcon",
    "j_uma_flash": "Eishin Flash",
    "j_uma_mcqueen": "Mejiro McQueen",
    "j_uma_bourbon": "Mihono Bourbon",
    "j_uma_bakushin": "Sakura Bakushin O",
    "j_uma_teio": "Tokai Teio",
    "j_uma_haru": "Haru Urara",
    "j_uma_tamamo": "Tamamo Cross",
    "j_uma_oguri": "Oguri Cap",
    "j_uma_doto": "Meisho Doto",
    "j_uma_vodka": "Vodka",
    "j_umax_ksmiracle": "K.S. Miracle",
    "j_umax_cb": "Mr. C.B.",
    "j_umax_kris": "Symboli Kris S",
    "j_umax_machan": "Aston Machan",
    "j_umax_robroy": "Zenno Rob Roy",
    "j_umax_ntr": "Narita Top Road",
    "j_umax_kraft": "Rhein Kraft",
    "j_umax_sounds": "Sounds of Earth",
    "j_umax_lovesonly": "Loves Only You",
    "j_umax_still": "Still in Love",
    "j_umax_groove": "Admire Groove",
    "j_umax_calstone": "Calstone Light O",
    "j_umax_winvar": "Win Variation",
    "j_umax_chitose": "Sakura Chitose O",
    "j_umax_marche": "Marche Lorraine",
    "j_umax_phala": "Phalaenopsis",
    "j_umax_marilyn": "Win Marilyn",
    "j_umax_venus": "Venus Paques",
    "j_umax_godolphin": "Godolphin Barb",
    "j_umax_byerley": "Byerley Turk",
    "j_umax_darley": "Darley Arabian",
    "j_umax_samson": "Samson Big",
    "j_umax_gran": "Gran Alegria",
    "j_umax_epiphaneia": "Epiphaneia",
    "j_umax_victoire": "Victoire Pisa",
    "j_umax_efforia": "Efforia",
    "j_umax_titleholder": "Titleholder",
    "j_umax_haiseiko": "Haiseiko",
    "j_umax_maurice": "Maurice",
    "j_umax_kiseki": "Kiseki",
    "j_umax_ruby": "Daiichi Ruby",
    "j_umax_royce": "Royce and Royce",
    "j_umax_bubblegum": "Bubble Gum Fellow",
    "j_umax_zephyr": "Yamanin Zephyr",
    "j_umax_blast": "Blast Onepiece",
    "j_umax_believe": "Believe",
    "j_umax_genuine": "Genuine",
    "j_umax_daringheart": "Daring Heart",
    "j_umax_meek": "Happy Meek",
    "j_umax_glasse": "Bitter Glasse",
    "j_umax_cocon": "Little Cocon",
    "j_umax_rigantona": "Rigantona",
    "j_umax_sonon": "Sonon Elfie",
    "j_umax_sugarlights": "Sugar Lights",
    "j_umax_saintlite": "Saint Lite",
    "j_umax_speedsymboli": "Speed Symboli",
    "j_umax_northflight": "North Flight",
    "j_umax_logotype": "Logotype",
    "j_umax_rosekingdom": "Rose Kingdom",
    "j_umax_rulership": "Rulership",
}

matched_ssr, matched_sr_r, unmatched = [], [], []
full_report = []
for k in pending:
    en = en_names.get(k, "")
    zh = zh_names.get(k, "")
    target = NAME_ALIASES.get(k, en)
    nt = norm(target)
    cname = char_norm_map.get(nt)
    if not cname and en:
        cname = char_norm_map.get(norm(en))
    if not cname:
        # careful substring match only if unambiguous & not Kiseki vs Fuji Kiseki
        cands = [cn for cn in by_char if nt and (nt == norm(cn) or (len(nt) >= 6 and (nt in norm(cn) or norm(cn) in nt)))]
        if len(cands) == 1:
            cname = cands[0]
    if cname:
        cards = by_char[cname]
        ssrs = [c for c in cards if c["rarity"] == "SSR"]
        srs = [c for c in cards if c["rarity"] == "SR"]
        best = ssrs[0] if ssrs else (srs[0] if srs else cards[0])
        rec = {"key": k, "en": en, "zh": zh, "matched_char": cname, "rarity": best["rarity"], "id": best["id"], "subtitle": best["subtitle"], "ssr_count": len(ssrs), "total_cards": len(cards)}
        if ssrs:
            matched_ssr.append(rec)
        else:
            matched_sr_r.append(rec)
        full_report.append(rec)
    else:
        rec = {"key": k, "en": en, "zh": zh, "matched_char": None, "rarity": None, "id": None}
        unmatched.append(rec)
        full_report.append(rec)

print(f"\n=== Cached support_cards_parsed.json Coverage (out of {len(pending)} pending) ===")
print(f"Matched SSR: {len(matched_ssr)}")
print(f"Matched SR/R only: {len(matched_sr_r)}")
for r in matched_sr_r:
    print(f"  [SR/R] {r['key']:22s} | {r['en']:22s} | {r['zh']:10s} -> {r['matched_char']} ({r['rarity']} {r['id']})")
print(f"Unmatched in cached DB: {len(unmatched)}")
for r in unmatched:
    print(f"  [MISS] {r['key']:22s} | {r['en']:22s} | {r['zh']:10s}")

(WS / "tests" / "pending_ssr_coverage.json").write_text(json.dumps({
    "active_base_count": len(active_base),
    "mod_count": len(mod_keys),
    "total_active": len(all_keys),
    "existing_awake": len(awake_keys),
    "pending_count": len(pending),
    "matched_ssr": matched_ssr,
    "matched_sr_r": matched_sr_r,
    "unmatched": unmatched,
    "all_active_keys": all_keys,
}, ensure_ascii=False, indent=2), encoding="utf-8")
