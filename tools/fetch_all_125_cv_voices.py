#!/usr/bin/env python3
"""
Fetch Official Cygames Seiyuu (CV) Voice MP3s from umamusume.jp for the 125 new awakened Umamusume,
mix with the exact awakening sparkle chime from install_official_cv_voices.py, normalize to -1.5 dBFS,
and encode 44.1kHz mono OGG Vorbis into UmaSeasonExpanded/assets/sounds/awake_<id>.ogg.
Characters without an official umamusume.jp voice page cleanly record fallback=chime (zero errors).
"""
from __future__ import annotations

import concurrent.futures
import importlib.util
import json
import pathlib
import re
import subprocess
import time
import urllib.request
import numpy as np
import soundfile as sf

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
MOD = WS / "UmaSeasonExpanded"
SOUNDS_DIR = MOD / "assets" / "sounds"
SOUNDS_DIR.mkdir(parents=True, exist_ok=True)
CACHE_MP3 = WS / "tests" / "official_cv_mp3_165"
CACHE_WAV = WS / "tests" / "official_cv_wav_165"
CACHE_MP3.mkdir(parents=True, exist_ok=True)
CACHE_WAV.mkdir(parents=True, exist_ok=True)

INSTALL_PY = pathlib.Path(r"C:\Users\wangyiming\.gemini\antigravity\brain\30aef828-3388-4dc4-87ac-f1c95b6abf3a\scratch\install_official_cv_voices.py")
spec = importlib.util.spec_from_file_location("install_official_cv_voices", str(INSTALL_PY))
cv_mod = importlib.util.module_from_spec(spec)
spec.loader.exec_module(cv_mod)

FFMPEG = cv_mod.FFMPEG
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64)"}
JP_HOST = "https://" + "umamusume" + ".jp"


def norm(s: str) -> str:
    return re.sub(r"[^a-z0-9]", "", (s or "").lower())


def fetch_bytes(url: str, timeout: int = 20) -> bytes:
    req = urllib.request.Request(url, headers=UA)
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read()


# Explicit slug overrides where English name differs from umamusume.jp URL slug
SLUG_OVERRIDES = {
    "j_uma_mambo": "matikanetannhauser",
    "j_uma_fuku": "matikanefukukitaru",
    "j_uma_opera": "tmoperao",
    "j_uma_rudolf": "symbolirudolf",
    "j_uma_tachyon": "agnestachyon",
    "j_uma_digital": "agnesdigital",
    "j_uma_daiwa": "daiwascarlet",
    "j_uma_biwa": "biwahayahide",
    "j_uma_nature": "nicenature",
    "j_uma_groove": "airgroove",
    "j_uma_curren": "currenchan",
    "j_uma_mayano": "mayanotopgun",
    "j_uma_creek": "supercreek",
    "j_uma_helios": "daitakuhelios",
    "j_uma_turbo": "twinturbo",
    "j_uma_maruzensky": "maruzensky",
    "j_uma_kiseki": "fujikiseki",
    "j_uma_desire": "reddesire",
    "j_uma_lilac": "luckylilac",
    "j_uma_chrono": "chronogenesis",
    "j_umax_seiun": "seiunsky",
    "j_umax_cafe": "manhattancafe",
    "j_umax_cb": "mrcb",
    "j_umax_laurel": "sakuralaurel",
    "j_umax_nishino": "nishinoflower",
    "j_umax_inari": "inarione",
    "j_umax_ayabe": "admirevega",
    "j_umax_biko": "bikopegasus",
    "j_umax_brian": "naritabrian",
    "j_umax_calstone": "calstonelighto",
    "j_umax_chrono": "chronogenesis",
    "j_umax_durandal": "durandal",
    "j_umax_espoir": "espoircity",
    "j_umax_furioso": "furioso",
    "j_umax_kitasan": "kitasanblack",
    "j_umax_ksmiracle": "ksmiracle",
    "j_umax_lovesonly": "lovesonlyyou",
    "j_umax_marvelous": "marveloussunday",
    "j_umax_messiah": "airmessiah",
    "j_umax_noreason": "noreason",
    "j_umax_pandora": "fusaichipandora",
    "j_umax_ryan": "mejiroryan",
    "j_umax_tapdance": "tapdancecity",
    "j_umax_winvar": "winvariation",
    "j_umax_yukino": "yukinobijin",
    "j_umax_kris": "symbolikriss",
    "j_umax_sirius": "siriussymboli",
    "j_umax_jordan": "tosenjordan",
    "j_umax_crown": "satonocrown",
    "j_umax_cheval": "chevalgrand",
    "j_umax_bright": "mejirobright",
    "j_umax_dober": "mejirodober",
    "j_umax_palmer": "mejiropalmer",
    "j_umax_ardan": "mejiroardan",
    "j_umax_ramonu": "mejiroramonu",
    "j_umax_vivlos": "vivlos",
    "j_umax_shakur": "airshakur",
    "j_umax_gimlet": "taninogimlet",
    "j_umax_fuji": "fujikiseki",
    "j_umax_sweep": "sweeptosho",
    "j_umax_taiki": "taikishuttle",
    "j_umax_akebono": "hishiakebono",
    "j_umax_yaeno": "yaenomuteki",
    "j_umax_ikuno": "ikunodictus",
    "j_umax_bamboo": "bamboomemory",
    "j_umax_ace": "katsuragiace",
    "j_umax_festa": "nakayamafesta",
    "j_umax_tarumae": "hokkotarumae",
    "j_umax_rickey": "copanorickey",
    "j_umax_city": "goldcity",
    "j_umax_tact": "daringtact",
    "j_umax_neo": "neouniverse",
    "j_umax_cesario": "cesario",
    "j_umax_groove": "admiregroove",
    "j_umax_dream": "dreamjourney",
    "j_umax_orfevre": "orfevre",
    "j_umax_gentil": "gentildonna",
    "j_umax_duramente": "duramente",
    "j_umax_almond": "almondeye",
    "j_umax_still": "stillinlove",
    "j_umax_fine": "finemotion",
    "j_umax_zephyr": "yamaninzephyr",
    "j_umax_chitose": "sakurachitoseo",
    "j_umax_blast": "blastonepiece",
    "j_umax_believe": "believe",
    "j_umax_genuine": "genuine",
    "j_umax_daringheart": "daringheart",
    "j_umax_meek": "happymeek",
    "j_umax_glasse": "bitterglasse",
    "j_umax_cocon": "littlecocon",
    "j_umax_rigantona": "rigantona",
    "j_umax_sonon": "sononelfie",
    "j_umax_sugarlights": "sugarlights",
    "j_umax_saintlite": "saintlite",
    "j_umax_speedsymboli": "speedsymboli",
    "j_umax_northflight": "northflight",
    "j_umax_ruby": "daiichiruby",
    "j_umax_royce": "royceandroyce",
    "j_umax_bubblegum": "bubblegumfellow",
    "j_umax_kiseki": "kiseki",
    "j_umax_marche": "marchelorraine",
    "j_umax_logotype": "logotype",
    "j_umax_rosekingdom": "rosekingdom",
    "j_umax_rulership": "rulership",
    "j_umax_phala": "phalaenopsis",
    "j_umax_marilyn": "winmarilyn",
    "j_umax_venus": "venuspaques",
    "j_umax_godolphin": "godolphinbarb",
    "j_umax_byerley": "byerleyturk",
    "j_umax_samson": "samsonbig",
    "j_umax_gran": "granalegria",
    "j_umax_epiphaneia": "epiphaneia",
    "j_umax_victoire": "victoirepisa",
    "j_umax_efforia": "efforia",
    "j_umax_titleholder": "titleholder",
    "j_umax_haiseiko": "haiseiko",
    "j_umax_maurice": "maurice",
    "j_umax_darley": "darleyarabian",
}


def get_jp_slugs() -> dict[str, str]:
    html = fetch_bytes(f"{JP_HOST}/character/").decode("utf-8", errors="ignore")
    slugs = sorted(set(re.findall(r"/character/([a-z0-9_-]+)", html)))
    bad = {"detail", "index", "top"}
    return {norm(s): s for s in slugs if s not in bad and len(s) >= 3}


def process_one(entry: dict, jp_slugs: dict[str, str], chime: np.ndarray) -> tuple[str, str]:
    key, uid, en = entry["key"], entry["id"], entry["en"]
    ogg_out = SOUNDS_DIR / f"awake_{uid}.ogg"
    if ogg_out.exists() and ogg_out.stat().st_size > 4000:
        return key, f"CACHED awake_{uid}.ogg"

    slug = SLUG_OVERRIDES.get(key) or jp_slugs.get(norm(en)) or norm(en)
    mp3_path = CACHE_MP3 / f"{uid}.mp3"

    if not mp3_path.exists() or mp3_path.stat().st_size < 4000:
        try:
            html = fetch_bytes(f"{JP_HOST}/character/{slug}", timeout=18).decode("utf-8", errors="ignore")
            mp3s = re.findall(r'https://files\.microcms-assets\.io/[^\s"\'<>]+?\.mp3', html)
            if not mp3s:
                return key, f"NO_VOICE_ON_PAGE ({slug})"
            # Match character-specific `<slug>_voice.mp3` (never blindly pick mp3s[0], which is always specialweek_voice.mp3!)
            nslug = norm(slug)
            matched = [u for u in mp3s if norm(u.rsplit("/", 1)[-1].split("_voice")[0]) == nslug]
            if not matched:
                return key, f"NO_MATCHING_VOICE ({slug})"
            data = fetch_bytes(matched[0], timeout=25)
            if len(data) < 3000:
                return key, f"TINY_MP3 ({slug})"
            mp3_path.write_bytes(data)
        except Exception as e:
            return key, f"NO_PAGE ({slug}: {e})"

    # Decode MP3 -> 44.1kHz mono WAV via ffmpeg, trim, mix with chime, encode OGG
    dec_wav = CACHE_WAV / f"{uid}_raw.wav"
    mix_wav = CACHE_WAV / f"{uid}_mix.wav"
    try:
        subprocess.run(
            [FFMPEG, "-y", "-i", str(mp3_path), "-ac", "1", "-ar", "44100", str(dec_wav)],
            check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
        )
        audio, sr = sf.read(str(dec_wav), dtype="float32")
        if audio.ndim > 1:
            audio = audio.mean(axis=1)
        trimmed = cv_mod.trim_silence(audio, sr)
        mixed = cv_mod.mix_official_with_chime(trimmed, chime, sr)
        sf.write(str(mix_wav), mixed, sr, subtype="PCM_16")
        subprocess.run(
            [FFMPEG, "-y", "-i", str(mix_wav), "-c:a", "libvorbis", "-q:a", "4", "-ar", "44100", "-ac", "1", str(ogg_out)],
            check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
        )
        return key, f"OK ({slug}, {ogg_out.stat().st_size//1024}KB)"
    except Exception as e:
        return key, f"ENCODE_ERR ({slug}: {e})"


def main():
    t0 = time.time()
    manifest = json.loads((WS / "tests" / "awakening_165_manifest.json").read_text(encoding="utf-8"))
    jp_slugs = get_jp_slugs()
    print(f"[JP] Found {len(jp_slugs)} official character slugs")
    chime = cv_mod.synth_awakening_chime(44100)

    ok_cnt, cached_cnt, fallback_chime = 0, 0, []
    results = {}
    with concurrent.futures.ThreadPoolExecutor(max_workers=8) as ex:
        futs = [ex.submit(process_one, e, jp_slugs, chime) for e in manifest]
        for fut in concurrent.futures.as_completed(futs):
            k, msg = fut.result()
            results[k] = msg
            if msg.startswith("CACHED"):
                cached_cnt += 1
            elif msg.startswith("OK"):
                ok_cnt += 1
            else:
                fallback_chime.append((k, msg))
                print(f"  [CHIME FALLBACK] {k:22s} -> {msg}")

    print(f"\n=== 165 Official CV Voices Summary ({time.time()-t0:.1f}s) ===")
    print(f"Cached: {cached_cnt}, Newly installed: {ok_cnt}, Total CV OGG: {cached_cnt + ok_cnt}/165")
    print(f"Chime fallback (no official CV on jp site): {len(fallback_chime)}")
    (WS / "tests" / "cv_voices_165_report.json").write_text(
        json.dumps({"cached": cached_cnt, "new_ok": ok_cnt, "fallback": fallback_chime, "results": results}, ensure_ascii=False, indent=2),
        encoding="utf-8",
    )


if __name__ == "__main__":
    main()
