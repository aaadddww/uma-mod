#!/usr/bin/env python3
"""Inspect GameTora supports page script to locate the live support card catalog."""
from __future__ import annotations
import json, pathlib, re, urllib.request

WS = pathlib.Path(r"D:\ai\uma_expansion_workspace")
UA = {"User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36"}
BASE = "https://gametora.com"

def fetch(path: str) -> str:
    req = urllib.request.Request(BASE + path, headers=UA)
    return urllib.request.urlopen(req, timeout=25).read().decode("utf-8", errors="ignore")

html = fetch("/umamusume/supports")
scripts = sorted(set(re.findall(r'/_next/static/[^\s"\'<>]+?\.js', html)))
for sc in scripts:
    if "supports" in sc or "pages/" in sc or "webpack" in sc:
        js = fetch(sc)
        m = re.search(r'.{0,200}support-cards.{0,200}', js)
        if m:
            print("FOUND in", sc, "->")
            print(" ", m.group(0))
        jsons = sorted(set(re.findall(r'[a-zA-Z0-9_./-]+\.json', js)))
        if jsons:
            print("JSONs in", sc, ":", jsons[:15])
        # Also check buildManifest
        if "umamusume/supports" in js:
            m2 = re.search(r'.{0,120}umamusume/supports.{0,120}', js)
            print("ROUTE in", sc, ":", m2.group(0) if m2 else "")
