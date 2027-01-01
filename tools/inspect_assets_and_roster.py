#!/usr/bin/env python3
"""Fetch GameTora full support card list JSON + test full-bleed artwork URLs."""
import json, re, urllib.request
from PIL import Image
import io

UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}
def get(url):
    req = urllib.request.Request(url, headers=UA)
    return urllib.request.urlopen(req, timeout=20).read()

html = get("https://gametora.com/umamusume/supports").decode("utf-8", "ignore")
nd = json.loads(re.search(r'<script id="__NEXT_DATA__"[^>]*>([\s\S]*?)</script>', html).group(1))
print("buildId:", nd.get("buildId"), "props keys:", list(nd.get("props", {}).keys()))
# Find JSON data URLs in JS chunks or __NEXT_DATA__
js_urls = sorted(set(re.findall(r'/_next/static/[^\s"\'<>]+?\.js', html)))
print("JS count:", len(js_urls))
# Look for support-cards.json or data/umamusume in JS bundles
data_paths = set()
for ju in js_urls:
    if any(k in ju for k in ["supports", "pages/", "chunks/"]):
        try:
            js = get("https://gametora.com" + ju).decode("utf-8", "ignore")
            for m in re.findall(r'["\']([^"\']*support[^"\']*\.json[^"\']*)["\']', js):
                data_paths.add(m)
            for m in re.findall(r'["\'](/images/umamusume/supports/[^"\']+)["\']', js):
                data_paths.add(m)
            for m in re.findall(r'data/umamusume/[a-z0-9_/-]+\.json', js):
                data_paths.add(m)
        except Exception:
            pass
print("Found data/image paths:", sorted(data_paths)[:20])

# Test direct image endpoints for card 30138 (SSR)
for path in [
    "/images/umamusume/supports/tex_support_card_30138.png",
    "/images/umamusume/supports/tex_support_card_30138.webp",
    "/images/umamusume/supports/support_card_s_30138.png",
]:
    try:
        b = get("https://gametora.com" + path)
        im = Image.open(io.BytesIO(b))
        print(f"IMG OK {path}: {im.size} {im.mode} ({len(b)} bytes)")
    except Exception as e:
        print(f"IMG ERR {path}: {e}")
