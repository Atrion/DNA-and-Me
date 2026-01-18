#!/usr/bin/env python3
import argparse, random, hashlib

def palette_from_hex(hexsha):
    rnd = random.Random(int(hexsha, 16))
    def col(): return "#{:02x}{:02x}{:02x}".format(rnd.randrange(256), rnd.randrange(256), rnd.randrange(256))
    return [col() for _ in range(6)]

def make_svg(hexsha, cols=3, rows=2, cell=64, margin=8):
    colors = palette_from_hex(hexsha)
    W = cols*cell + (cols+1)*margin
    H = rows*cell + (rows+1)*margin
    svg = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}">']
    svg.append(f'<rect width="{W}" height="{H}" fill="#ffffff"/>')
    k=0
    for r in range(rows):
        for c in range(cols):
            x = margin + c*(cell+margin)
            y = margin + r*(cell+margin)
            fill = colors[k % len(colors)]
            svg.append(f'<rect x="{x}" y="{y}" width="{cell}" height="{cell}" rx="12" ry="12" fill="{fill}" />')
            k+=1
    svg.append("</svg>")
    return "\n".join(svg)

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description="Generate a simple SVG spritesheet from a hash seed (no external deps).")
    ap.add_argument("--hash", required=True, help="hex SHA-256 seed")
    ap.add_argument("--out", required=True, help="output SVG path")
    args = ap.parse_args()
    svg = make_svg(args.hash)
    with open(args.out, "w", encoding="utf-8") as f:
        f.write(svg)
    print(f"Wrote {args.out}")
