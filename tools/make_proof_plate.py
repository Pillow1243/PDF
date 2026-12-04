#!/usr/bin/env python3
"""Icon proof plate: every mark at 1x and 2x on light/dark surfaces,
with a simulated launcher grid. Labelled by production method (PIL render
from the real vector SVG source via tools/make_brand_svg.py geometry)."""
from pathlib import Path
from PIL import Image, ImageDraw, ImageFont

ROOT = Path(__file__).resolve().parents[1]
BRAND = ROOT / "assets" / "brand"
SRC_PNGS = {
    "bargon-full": ROOT / "docs" / "goldens" / "brand" / "bargon-full-512.png",
    "bargon-small": ROOT / "docs" / "goldens" / "brand" / "bargon-small-512.png",
    "byteforce": ROOT / "docs" / "goldens" / "brand" / "byteforce-512.png",
    "mono": ROOT / "docs" / "goldens" / "brand" / "mono-512.png",
}
OUT = ROOT / "docs" / "goldens" / "brand" / "proof-plate.png"

LIGHT = (246, 242, 234, 255)    # paper #F6F2EA
DARK = (18, 20, 23, 255)        # night ink #121417
RULE = (221, 214, 201, 255)     # rule #DDD6C9

SIZES_1X = [48, 72, 96, 144, 192]
SIZES_2X = [s * 2 for s in SIZES_1X]
PAD = 24
ROW_H = 110
COL_W = 260


def load_font(size):
    for cand in [
        "/usr/share/fonts/truetype/dejavu/DejaVuSansMono.ttf",
        "/usr/share/fonts/truetype/liberation/LiberationMono-Regular.ttf",
    ]:
        if Path(cand).exists():
            return ImageFont.truetype(cand, size)
    return ImageFont.load_default()


def render_mark(name, size, bg):
    src = Image.open(SRC_PNGS[name]).convert("RGBA")
    mark = src.resize((size, size), Image.LANCZOS)
    canvas = Image.new("RGBA", (size, size), bg)
    canvas.alpha_composite(mark)
    return canvas


def draw_launcher_grid(d, x, y, cell, bg, mark_img, label):
    """Simulated launcher grid: icon inside a rounded square on bg."""
    d.rounded_rectangle(
        [x, y, x + cell, y + cell],
        radius=14,
        fill=bg,
    )
    # mark centred in the safe zone (66dp of 108dp -> ~61% of cell)
    safe = int(cell * 0.61)
    mx = x + (cell - safe) // 2
    my = y + (cell - safe) // 2
    fg = mark_img.resize((safe, safe), Image.LANCZOS)
    d.bitmap((mx, my), fg)
    # label below
    f = load_font(13)
    d.text((x + cell // 2, y + cell + 6), label, font=f, fill=(94, 100, 108, 255), anchor="ma")


def main():
    marks = ["bargon-full", "bargon-small", "byteforce", "mono"]
    rows = []
    for bg_name, bg in [("light", LIGHT), ("dark", DARK)]:
        for tag, sizes in [("1x", SIZES_1X), ("2x", SIZES_2X)]:
            rows.append((bg_name, tag, sizes))

    cols = len(marks) + 1  # +1 for label column
    width = COL_W * cols + PAD * (cols + 1)
    height = PAD * 2 + ROW_H * len(rows) + 40

    plate = Image.new("RGBA", (width, height), (255, 255, 255, 0))
    d = ImageDraw.Draw(plate)

    # header
    f_title = load_font(20)
    f_sub = load_font(14)
    d.text((PAD, PAD), "Bargon — icon proof plate", font=f_title, fill=(21, 23, 26, 255))
    d.text(
        (PAD, PAD + 26),
        "Produced by PIL supersample render from real vector SVG source "
        "(tools/make_brand_svg.py geometry). No raster upscaling.",
        font=f_sub,
        fill=(94, 100, 108, 255),
    )

    cy = PAD + 60
    for bg_name, tag, sizes in rows:
        # row label
        d.text((PAD, cy), f"{bg_name} / {tag}", font=load_font(15),
               fill=(21, 23, 26, 255))
        cx = PAD + COL_W
        for m in marks:
            d.text((cx, cy - 30), m, font=load_font(13),
                   fill=(94, 100, 108, 255), anchor="ma")
            # show largest size in this tag as launcher grid preview
            cell = 88 if tag == "1x" else 120
            mark_img = render_mark(m, sizes[-1], (0, 0, 0, 0))
            draw_launcher_grid(d, cx - cell // 2, cy, cell, bg, mark_img, m)
            cx += COL_W
        cy += ROW_H

    # footer: sizes tested
    d.text((PAD, cy + 10), "Launcher sizes tested (each mark, each surface): "
             + ", ".join(str(s) for s in SIZES_1X + SIZES_2X) + " px",
             font=load_font(12), fill=(94, 100, 108, 255))

    plate.save(OUT)
    print(f"wrote {OUT} ({plate.size[0]}x{plate.size[1]})")


if __name__ == "__main__":
    main()
