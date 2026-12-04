#!/usr/bin/env python3
"""Emit the canonical brand SVGs from the same geometry as the Dart painter.

The Dart CustomPainter in lib/brand/brand_marks.dart is the in-app source of
truth; these SVGs are the icon-production source (adaptive icon foreground,
store icon, proof plate). Coordinates match the painter exactly.
"""
import os

OUT = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "assets", "brand")
os.makedirs(OUT, exist_ok=True)

T, R, B, L, L2, B2, R2 = (50, 8), (86, 29), (50, 50), (14, 29), (14, 71), (50, 92), (86, 71)


def rounded_poly(pts, radius):
    n = len(pts)
    parts = []
    for i in range(n):
        prev, cur, nxt = pts[(i - 1) % n], pts[i], pts[(i + 1) % n]
        v1 = (cur[0] - prev[0], cur[1] - prev[1])
        v2 = (nxt[0] - cur[0], nxt[1] - cur[1])
        d1 = (v1[0] ** 2 + v1[1] ** 2) ** 0.5
        d2 = (v2[0] ** 2 + v2[1] ** 2) ** 0.5
        p1 = (cur[0] - v1[0] * radius / d1, cur[1] - v1[1] * radius / d1)
        p2 = (cur[0] + v2[0] * radius / d2, cur[1] + v2[1] * radius / d2)
        if i == 0:
            parts.append(f"M{p1[0]:.2f},{p1[1]:.2f}")
        else:
            parts.append(f"L{p1[0]:.2f},{p1[1]:.2f}")
        parts.append(f"Q{cur[0]:.2f},{cur[1]:.2f} {p2[0]:.2f},{p2[1]:.2f}")
    parts.append("Z")
    return " ".join(parts)


def sparkle(cx, cy, radius):
    inner = radius * 0.26
    top, right, bottom, left = (cx, cy - radius), (cx + radius, cy), (cx, cy + radius), (cx - radius, cy)
    tr, br, bl, tl = (cx + inner, cy - inner), (cx + inner, cy + inner), (cx - inner, cy + inner), (cx - inner, cy - inner)
    return (f"M{top[0]:.2f},{top[1]:.2f} Q{tr[0]:.2f},{tr[1]:.2f} {right[0]:.2f},{right[1]:.2f} "
            f"Q{br[0]:.2f},{br[1]:.2f} {bottom[0]:.2f},{bottom[1]:.2f} "
            f"Q{bl[0]:.2f},{bl[1]:.2f} {left[0]:.2f},{left[1]:.2f} "
            f"Q{tl[0]:.2f},{tl[1]:.2f} {top[0]:.2f},{top[1]:.2f} Z")


def left_rule(y, height, x0=20, x1=42):
    slope = 21 / 36
    dy = (x1 - x0) * slope
    return f"M{x0},{y} L{x1},{y+dy:.2f} L{x1},{y+dy+height:.2f} L{x0},{y+height} Z"


def svg(variant, field, glyph="#FFFFFF"):
    sil = rounded_poly([T, R, R2, B2, L2, L], 5)
    parts = [f'<rect width="100" height="100" fill="{field}"/>',
             f'<path d="{sil}" fill="{glyph}"/>',
             f'<path d="M{L[0]+1},{L[1]} L{B[0]},{B[1]} M{R[0]-1},{R[1]} L{B[0]},{B[1]} M{B[0]},{B[1]} L{B2[0]},{B2[1]}" '
             f'stroke="{field}" stroke-width="2.6" stroke-linecap="round" fill="none"/>']
    if variant == "bargon-full":
        for i in range(3):
            parts.append(f'<path d="{left_rule(40 + i*12, 5)}" fill="{field}"/>')
        parts.append(f'<path d="M66,18.4 Q80,24 78.4,33.6" stroke="{field}" stroke-width="2.6" stroke-linecap="round" fill="none"/>')
        parts.append(f'<path d="{sparkle(7, 21, 6.5)}" fill="{glyph}"/>')
    elif variant == "bargon-small":
        parts.append(f'<path d="{left_rule(38, 8, 19, 43)}" fill="{field}"/>')
        parts.append(f'<path d="{left_rule(56, 8, 19, 43)}" fill="{field}"/>')
        parts.append(f'<path d="M67,19 L79,33" stroke="{field}" stroke-width="3" stroke-linecap="round" fill="none"/>')
    elif variant == "byteforce":
        parts.append(f'<path d="M20,36 L25,36 L25,68 L20,68 Z" fill="{field}"/>')
        parts.append(f'<path d="M20,36 L42,48.8 L42,53.8 L20,41 Z" fill="{field}"/>')
        parts.append(f'<path d="M20,50 L38,60.5 L38,65.5 L20,55 Z" fill="{field}"/>')
        parts.append(f'<path d="{sparkle(7, 21, 6.5)}" fill="{glyph}"/>')
    body = "\n".join(parts)
    return (f'<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100" width="100" height="100">\n'
            f"{body}\n</svg>\n")


def main():
    with open(os.path.join(OUT, "bargon-mark.svg"), "w") as f:
        f.write(svg("bargon-full", "#D21A3E"))
    with open(os.path.join(OUT, "byteforce-mark.svg"), "w") as f:
        f.write(svg("byteforce", "#0048B7"))
    print("wrote", os.listdir(OUT))


if __name__ == "__main__":
    main()
