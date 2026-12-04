#!/usr/bin/env python3
"""Render the brand marks with PIL (supersampled) for the proof plate and
legacy mipmaps. Draws the same polygon geometry as the Dart painter / SVGs.
"""
import os
from PIL import Image, ImageDraw

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "docs", "goldens", "brand")
os.makedirs(OUT, exist_ok=True)

T, R, B, L, L2, B2, R2 = (50, 8), (86, 29), (50, 50), (14, 29), (14, 71), (50, 92), (86, 71)
SS = 4  # supersample


def sparkle_pts(cx, cy, radius):
    inner = radius * 0.26
    return [(cx, cy - radius), (cx + inner, cy - inner), (cx + radius, cy),
            (cx + inner, cy + inner), (cx, cy + radius), (cx - inner, cy + inner),
            (cx - radius, cy), (cx - inner, cy - inner)]


def left_rule(y, height, x0=20, x1=42):
    slope = 21 / 36
    dy = (x1 - x0) * slope
    return [(x0, y), (x1, y + dy), (x1, y + dy + height), (x0, y + height)]


def draw_mark(variant, field, size=512):
    img = Image.new("RGB", (size, size), field)
    d = ImageDraw.Draw(img)
    s = size * SS / 100
    big = Image.new("RGB", (size * SS, size * SS), field)
    bd = ImageDraw.Draw(big)

    def P(p):
        return (p[0] * s, p[1] * s)

    def poly(pts, fill):
        bd.polygon([P(p) for p in pts], fill=fill)

    def line(a, b, fill, w=2.6):
        bd.line([P(a), P(b)], fill=fill, width=int(w * s), joint="curve")

    white = (255, 255, 255)
    # Silhouette (rounded corners approximated by the polygon; supersampling
    # softens it. The shipped vector has true quadratic corners.)
    poly([T, R, R2, B2, L2, L], white)
    # Divisions
    line((L[0] + 1, L[1]), B, field)
    line((R[0] - 1, R[1]), B, field)
    line(B, B2, field)
    if variant == "bargon-full":
        for i in range(3):
            poly(left_rule(40 + i * 12, 5), field)
        line((66, 18.4), (78.4, 33.6), field)
        poly(sparkle_pts(7, 21, 6.5), white)
    elif variant == "bargon-small":
        poly(left_rule(38, 8, 19, 43), field)
        poly(left_rule(56, 8, 19, 43), field)
        line((67, 19), (79, 33), field, 3)
    elif variant == "byteforce":
        poly([(20, 36), (25, 36), (25, 68), (20, 68)], field)
        poly([(20, 36), (42, 48.8), (42, 53.8), (20, 41)], field)
        poly([(20, 50), (38, 60.5), (38, 65.5), (20, 55)], field)
        poly(sparkle_pts(7, 21, 6.5), white)
    return big.resize((size, size), Image.LANCZOS)


def main():
    red = (0xD2, 0x1A, 0x3E)
    blue = (0x00, 0x48, 0xB7)
    draw_mark("bargon-full", red).save(os.path.join(OUT, "bargon-full-512.png"))
    draw_mark("bargon-small", red).save(os.path.join(OUT, "bargon-small-512.png"))
    draw_mark("byteforce", blue).save(os.path.join(OUT, "byteforce-512.png"))
    draw_mark("mono", (21, 23, 26)).save(os.path.join(OUT, "mono-512.png"))
    print("rendered", os.listdir(OUT))


if __name__ == "__main__":
    main()
