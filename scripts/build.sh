#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SDK="${GHSDK_PATH:?Set GHSDK_PATH to your guitar-hero-sdk directory}/sdk.js"
mkdir -p "$ROOT/dist"

python3 - "$ROOT/KineticSlashUI/KineticSlashUI.txt" <<'PY'
import re, sys, pathlib
p = pathlib.Path(sys.argv[1])
raw = p.read_bytes()
assert not [b for b in raw if b >= 128], "Non-ASCII byte found!"
text = raw.decode("ascii")
for m in re.finditer(r':a\{(.*?):a\}', text, re.S):
    assert ',' not in re.sub(r'%vec[23]\([^)]*\)', '', m.group(1)), f"Comma in array: {m.group(0)[:60]}"
assert not re.findall(r'\*\s*%vec[23]\(', text), "Reversed scalar * vec multiplication found!"
print("Lint OK")
PY

node "$SDK" compile "$ROOT/KineticSlashUI/KineticSlashUI.txt"

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
cp "$ROOT/KineticSlashUI/KineticSlashUI.qb.xen" "$TMP/"
node "$SDK" decompile "$TMP/KineticSlashUI.qb.xen"

VER="$(grep -m1 '^Version=' "$ROOT/KineticSlashUI/Mod.ini" | cut -d= -f2 | tr -d '\r')"
OUT="$ROOT/dist/KineticSlashUI_v${VER}_Nexus.zip"
python3 - "$ROOT" "$OUT" <<'PY'
import sys, zipfile, pathlib
root, out = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
with zipfile.ZipFile(out, "w", zipfile.ZIP_DEFLATED) as zf:
    zf.write(root / "KineticSlashUI/Mod.ini", arcname="KineticSlashUI/Mod.ini")
    zf.write(root / "KineticSlashUI/KineticSlashUI.qb.xen", arcname="KineticSlashUI/KineticSlashUI.qb.xen")
    zf.write(root / "KineticSlashUI/kinetic_fc_medal.img.xen", arcname="KineticSlashUI/kinetic_fc_medal.img.xen")
print(f"Built {out} ({out.stat().st_size} bytes)")
PY
