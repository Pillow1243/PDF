#!/usr/bin/env python3
"""Generate Android adaptive/legacy mipmap icons from the brand mark PNG."""
from pathlib import Path
from PIL import Image

SRC = Path(__file__).resolve().parents[1] / "docs" / "goldens" / "brand" / "bargon-full-512.png"
OUT = Path(__file__).resolve().parents[1] / "android" / "app" / "src" / "main" / "res"

mipmap_sizes = {
    "mipmap-mdpi": 48,
    "mipmap-hdpi": 72,
    "mipmap-xhdpi": 96,
    "mipmap-xxhdpi": 144,
    "mipmap-xxxhdpi": 192,
}

img = Image.open(SRC).convert("RGBA")

for folder, size in mipmap_sizes.items():
    d = OUT / folder
    d.mkdir(parents=True, exist_ok=True)
    img.resize((size, size), Image.LANCZOS).save(d / "ic_launcher.png")
    img.resize((size, size), Image.LANCZOS).save(d / "ic_launcher_round.png")

# Adaptive icon XML
adaptive = OUT / "mipmap-anydpi-v26"
adaptive.mkdir(parents=True, exist_ok=True)
(adaptive / "ic_launcher.xml").write_text(
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
    '    <background android:drawable="@drawable/launch_background"/>\n'
    '    <foreground android:drawable="@mipmap/ic_launcher_foreground"/>\n'
    '</adaptive-icon>\n'
)
(adaptive / "ic_launcher_round.xml").write_text(
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">\n'
    '    <background android:drawable="@drawable/launch_background"/>\n'
    '    <foreground android:drawable="@mipmap/ic_launcher_foreground_round"/>\n'
    '</adaptive-icon>\n'
)

# Foreground drawables (monochrome white silhouette on transparent)
fg = Image.open(SRC).convert("L").point(lambda p: 255 if p > 10 else 0).convert("RGBA")
white = Image.new("RGBA", fg.size, (255, 255, 255, 255))
foreground = Image.composite(white, Image.new("RGBA", fg.size, (0, 0, 0, 0)), fg)

for name in ["ic_launcher_foreground", "ic_launcher_foreground_round"]:
    for folder, size in mipmap_sizes.items():
        d = OUT / folder
        d.mkdir(parents=True, exist_ok=True)
        # scale foreground to fit 66dp safe zone inside 108dp viewport
        safe = int(size * 66 / 108)
        foreground.resize((safe, safe), Image.LANCZOS).save(d / f"{name}.png")

# Launch background drawable: red field
bg = OUT / "drawable"
bg.mkdir(parents=True, exist_ok=True)
(bg / "launch_background.xml").write_text(
    '<?xml version="1.0" encoding="utf-8"?>\n'
    '<layer-list xmlns:android="http://schemas.android.com/apk/res/android">\n'
    '    <item>\n'
    '        <color android:color="@color/launch_red"/>\n'
    '    </item>\n'
    '</layer-list>\n'
)

print("mipmaps, foregrounds, adaptive xml, launch_background written")
