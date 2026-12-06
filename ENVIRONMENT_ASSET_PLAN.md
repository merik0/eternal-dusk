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

**Planned use:** camp details, interiors, shops, quest locations, and environmental storytelling.

### 4. Castle walls and stone architecture
**loafbrr — Castle Wall Kit**  
https://getassetpack.com/asset/castle-wall-kit

- 116 modular pieces according to the asset listing.
- Walls, gates, windows, and doors.
- Listed as CC0 and compatible with Godot.
- Exact archive contents and license text must still be preserved and checked at download time.

**Planned use:** castle perimeter, ruined fortifications, gates, and stone boundaries. Use only architectural/environment pieces.

### 5. Underground mines and cave passages
**loafbrr — Mines and Cave Modular Set**  
https://opengameart.org/content/mines-and-cave-set

- 178 objects; GLB and FBX formats.
- 1K textures and four materials.
- CC0 according to the OpenGameArt listing.
- The author describes a Godot setup; no rig or animation is included.

**Planned use:** mine tunnels, underground passages, cave chambers, and rock interiors.

**Alternative:** Kenney — Modular Cave Kit  
https://kenney.nl/assets/modular-cave-kit

- 40 modular cave pieces.
- GLB, FBX, and OBJ formats.
- CC0 1.0 according to the pack listing.

**Planned use:** modular cave corridors and rooms. Inspect actual models before choosing between this and the mine set.

### 6. Snowy mountains
**Cenji — Low Poly Winter Nature Pack**  
https://cenjiyt.itch.io/low-poly-winter-nature-pack-100-free-assets

- Publisher listing describes 100 low-poly winter assets, with free FBX and GLB exports.
- Includes snowy trees, rocks, cliffs, snow terrain, frozen water, winter vegetation, and props.
- The public listing summary does not establish the exact license terms clearly enough for approval.

**Status:** candidate only. Do not import into the project until the original download's license is inspected and saved.

### 7. Forgotten coast
**Poly Haven — Coast Rocks / Coastal Cliff models**  
https://polyhaven.com/

- CC0 models are available in GLTF and other formats.
- Some coastal examples are extremely high-detail, high-polygon 8K models.

**Planned use:** reference or selected distant landmarks only after reduction/LOD and texture optimization. Do not place raw high-poly 8K models throughout a mobile level.

## Region coverage plan

| Region | Visual needs | Current sourcing status |
|---|---|---|
| Main city / settlements | Modular medieval buildings, streets, props, interiors | Village MegaKit + Fantasy Props candidates |
| Ancient forest | Trees, undergrowth, rocks, grass, fallen logs | Stylized Nature MegaKit candidate |
| Dark castle | Distinct castle walls, gates, towers, ruined stonework | Castle Wall Kit candidate + village architecture |
| Snowy mountains | Snow-covered trees, cliffs, ice, winter ground materials | Winter Nature Pack candidate; license check pending |
| Underground world | Cave walls, tunnels, mine structures, dungeon props | Mines and Cave Set + Kenney Modular Cave Kit candidates |
| Forgotten coast | Cliffs, shoreline rocks, coastal vegetation, ruins | Poly Haven candidates; heavy models need optimization |

## Quality and integration rules

1. Prefer glTF/GLB for Godot imports where practical.
2. Keep original package license/readme files in the repository.
3. Confirm the exact free/standard download contents; do not assume a free listing includes paid Source files.
4. Inspect scale, texture resolution, material setup, collision, polygon count, and mobile rendering cost.
5. Build a small representative test area before populating full regions.
6. Avoid obvious repetition through asset variants, layout changes, lighting, fog, weather, and region-specific set dressing.
7. Do not claim assets are integrated until their actual files have been added and inspected.
8. Do not import high-poly or 8K models into mobile scenes without an optimization pass.
9. A candidate with unclear licensing remains excluded until its original license is verified.

## Status

- [x] Initial environment sources researched.
- [x] Candidate packs and license notes documented.
- [x] Initial sources identified for castle, snow, underground, and coast regions.
- [ ] Exact package archives obtained.
- [ ] License files saved alongside assets.
- [ ] Sample models imported into Godot 4.
- [ ] Materials and collisions checked.
- [ ] Mobile performance checked.
- [ ] First region blockout assembled.

**Note:** This is a sourcing plan. The candidate assets are not yet part of the project files.
