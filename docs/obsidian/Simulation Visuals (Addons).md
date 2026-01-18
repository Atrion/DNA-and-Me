---
title: "Simulation Visuals (Addons)"
tags: [obsidian, simulation, svg]
---

# Simulation Visuals (Seed → SVG spritesheet & world params)

These tools derive visuals and world parameters from a **hex SHA-256** seed (e.g., from `dna_to_hash.py`).  
They do **not** reveal genotypes.

## Commands
```bash
# Avatar sprite (SVG)
python scripts/sim_avatar_sprite.py --hash <hexsha> --out artifacts/avatar.svg

# World params (JSON)
python scripts/sim_world_params.py --hash <hexsha> --out artifacts/world.json
```

Open the SVG in a browser or Inkscape. The JSON holds deterministic world settings (biomes, noise seeds, palettes).
