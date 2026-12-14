#!/bin/bash
# Regenerate Resources/AppIcon.icns from Resources/AppIcon-source.jpeg (or a path you pass).
# Requires Python 3 + Pillow (created in a local .tmp-venv if missing).
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

SRC="${1:-Resources/AppIcon-source.jpeg}"
if [[ ! -f "$SRC" ]]; then
    echo "Source image not found: $SRC" >&2
    exit 1
fi

VENV="$ROOT/.tmp-venv"
if [[ ! -x "$VENV/bin/python" ]]; then
    python3 -m venv "$VENV"
    "$VENV/bin/pip" install -q Pillow
fi

"$VENV/bin/python" - "$SRC" <<'PY'
import os
import sys
from PIL import Image

src_path = sys.argv[1]
src = Image.open(src_path).convert("RGBA")
w, h = src.size
pixels = src.load()

out = Image.new("RGBA", (w, h))
out_px = out.load()
for y in range(h):
    for x in range(w):
        r, g, b, _ = pixels[x, y]
        dist = ((255 - r) ** 2 + (255 - g) ** 2 + (255 - b) ** 2) ** 0.5
        chroma = max(r, g, b) - min(r, g, b)
        if dist < 18 and chroma < 12:
            out_px[x, y] = (0, 0, 0, 0)
        elif dist < 55 and chroma < 20:
            alpha = int(max(0, min(255, (dist - 18) / 37 * 220)))
            out_px[x, y] = (r, g, b, alpha)
        else:
            out_px[x, y] = (r, g, b, 255)

bbox = out.getbbox()
if not bbox:
    raise SystemExit("No opaque content found after background removal")
cropped = out.crop(bbox)

canvas_size = 1024
pad = int(canvas_size * 0.04)
max_dim = canvas_size - 2 * pad
cw, ch = cropped.size
scale = min(max_dim / cw, max_dim / ch)
nw, nh = int(cw * scale), int(ch * scale)
resized = cropped.resize((nw, nh), Image.Resampling.LANCZOS)

master = Image.new("RGBA", (canvas_size, canvas_size), (0, 0, 0, 0))
master.paste(resized, ((canvas_size - nw) // 2, (canvas_size - nh) // 2), resized)

os.makedirs("Resources", exist_ok=True)
master_path = "Resources/AppIcon-1024.png"
master.save(master_path, "PNG")
print(f"Wrote {master_path}")

iconset = "Resources/AppIcon.iconset"
os.makedirs(iconset, exist_ok=True)
sizes = [
    ("icon_16x16.png", 16),
    ("icon_16x16@2x.png", 32),
    ("icon_32x32.png", 32),
    ("icon_32x32@2x.png", 64),
    ("icon_128x128.png", 128),
    ("icon_128x128@2x.png", 256),
    ("icon_256x256.png", 256),
    ("icon_256x256@2x.png", 512),
    ("icon_512x512.png", 512),
    ("icon_512x512@2x.png", 1024),
]
for name, size in sizes:
    path = os.path.join(iconset, name)
    master.resize((size, size), Image.Resampling.LANCZOS).save(path, "PNG")
print(f"Wrote {iconset}/")
PY

# iconutil is picky about PNG encoding; re-encode with sips first.
TMP_ICONSET="$(mktemp -d)/AppIcon.iconset"
mkdir -p "$TMP_ICONSET"
for f in Resources/AppIcon.iconset/*.png; do
    sips -s format png "$f" --out "$TMP_ICONSET/$(basename "$f")" >/dev/null
done
iconutil -c icns -o Resources/AppIcon.icns "$TMP_ICONSET"
rm -rf "$(dirname "$TMP_ICONSET")"
echo "Wrote Resources/AppIcon.icns"
