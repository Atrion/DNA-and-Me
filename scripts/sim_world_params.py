#!/usr/bin/env python3
import argparse, random, json

def world_from_hex(hexsha):
    rnd = random.Random(int(hexsha, 16))
    biomes = ["plains","forest","desert","tundra","mountains","wetlands","savanna","coast"]
    palette = ["#{:02x}{:02x}{:02x}".format(rnd.randrange(256), rnd.randrange(256), rnd.randrange(256)) for _ in range(5)]
    params = {
        "seed_hex": hexsha,
        "agent_count": rnd.randint(5, 50),
        "biomes": rnd.sample(biomes, k=4),
        "noise": {
            "scale": round(rnd.uniform(0.5, 5.0), 3),
            "octaves": rnd.randint(1, 6),
            "persistence": round(rnd.uniform(0.2, 0.9), 3),
            "lacunarity": round(rnd.uniform(1.5, 3.5), 3)
        },
        "palette": palette
    }
    return params

if __name__ == "__main__":
    ap = argparse.ArgumentParser(description="Generate deterministic world parameters JSON from a hex hash.")
    ap.add_argument("--hash", required=True, help="hex SHA-256 seed")
    ap.add_argument("--out", required=True, help="output JSON path")
    args = ap.parse_args()
    data = world_from_hex(args.hash)
    with open(args.out, "w", encoding="utf-8") as f:
        json.dump(data, f, indent=2)
    print(f"Wrote {args.out}")
