# Eternal Dusk — Environment Asset Plan

## World art direction

A coherent dark-fantasy 3D world made of large connected regions, not one endless open-world map. Environment packs are selected for modularity and reuse, but lighting, fog, weather, composition, and region-specific set dressing must keep each region visually distinct.

## Verified candidate packs

### 1. Forest and natural regions
**Quaternius — Stylized Nature MegaKit**  
https://quaternius.itch.io/stylized-nature-megakit  
https://store.godotengine.org/asset/quaternius/stylized-nature-megakit/

- 116 nature models: 40 trees, 35 plants/flowers, 27 rocks, plus grass and bushes.
- Textured models; tree leaf variants allow visual variation.
- FBX, OBJ, and glTF formats.
- CC0 1.0 Universal according to the publisher.
- Publisher's Source version includes a Godot project with wind-aware grass and foliage shaders.
- Important: the Godot Asset Store listing is the Standard portion and does not include the full Godot source project; it is marked unstable there. Inspect before use.

**Planned use:** ancient forest, forest edges, overgrown ruins, natural set dressing.

### 2. Settlements and modular architecture
**Quaternius — Medieval Village MegaKit**  
https://quaternius.itch.io/medieval-village-megakit  
https://store.godotengine.org/asset/quaternius/medieval-village-megakit/

- 300+ modular environment pieces: walls, floors, stairs, roofs, doors, windows, and related parts.
- FBX, OBJ, and glTF formats.
- Grid-based modular design.
- CC0 1.0 Universal according to the publisher.
- Publisher's Source version includes a Godot project, custom shaders, and optimized collisions.
- Important: the free Standard portion is not the full Source project; the Godot Asset Store listing is marked unstable. Inspect before use.

**Planned use:** main settlement, small villages, town streets, selected castle structures after visual review.

### 3. Interior and world props
**Quaternius — Fantasy Props MegaKit**  
https://quaternius.itch.io/fantasy-props-megakit  
https://store.godotengine.org/asset/quaternius/fantasy-props-megakit/

- 200+ stylized fantasy props.
- FBX, OBJ, and glTF formats.
- CC0 1.0 Universal according to the publisher.
- Publisher's Source version includes Godot implementation and simple collisions.

**Planned use:** camp details, interiors, shops, quest locations, treasure containers, and environmental storytelling.

## Region coverage plan

| Region | Visual needs | Current sourcing status |
|---|---|---|
| Main city / settlements | Modular medieval buildings, streets, props, interiors | Village MegaKit + Fantasy Props candidates |
| Ancient forest | Trees, undergrowth, rocks, grass, fallen logs | Stylized Nature MegaKit candidate |
| Dark castle | Distinct castle architecture, halls, towers, ruined stonework | More sourcing required |
| Snowy mountains | Snow-covered rocks, cliffs, conifers, icy materials | More sourcing required |
| Underground world | Cave walls, crystals, underground vegetation, dungeon architecture | More sourcing required |
| Forgotten coast | Cliffs, shoreline rocks, coastal vegetation, ruins | More sourcing required |

## Quality and integration rules

1. Prefer glTF/GLB for Godot imports where practical.
2. Keep original package license/readme files in the repository.
3. Confirm the exact free/standard download contents; do not assume a free listing includes paid Source files.
4. Inspect scale, texture resolution, material setup, collision, polygon count, and mobile rendering cost.
5. Build a small representative test area before populating full regions.
6. Avoid obvious repetition through asset variants, layout changes, lighting, fog, weather, and region-specific set dressing.
7. Do not claim assets are integrated until their actual files have been added and inspected.

## Status

- [x] Initial environment sources researched.
- [x] Candidate packs and license notes documented.
- [ ] Exact package archives obtained.
- [ ] Sample models imported into Godot 4.
- [ ] Materials and collisions checked.
- [ ] Mobile performance checked.
- [ ] Castle, snow, underground, and coast sources selected.
- [ ] First region blockout assembled.

**Note:** This is a sourcing plan. The candidate assets are not yet part of the project files.
