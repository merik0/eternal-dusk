# Eternal Dusk — Character Asset Plan

## Visual target

Three distinct party members in one coherent dark-fantasy world. Characters must read clearly at mobile screen size and remain visually consistent with the environments. Do not lock a final character design based only on a pack thumbnail: inspect the actual model, materials, rig, and animation deformation first.

## First asset pipeline candidate

**Base:** Quaternius — Universal Base Characters  
https://quaternius.com/packs/universalbasecharacters.html

- Six humanoid bases with Regular, Superhero, and Teen proportions.
- Humanoid rig designed for animation retargeting.
- Average base mesh: approximately 13k triangles.
- glTF and FBX formats; publisher states Godot 4.3 implementation.
- CC0 license according to the publisher's pack page.

**Clothing:** Quaternius — Modular Character Outfits: Fantasy  
https://quaternius.com/packs/modularcharacteroutfitsfantasy.html

- 12 outfits assembled from 62 modular parts.
- Three texture variations per outfit.
- Designed to work with Universal Base Characters and a humanoid rig.
- glTF and FBX formats; CC0 according to the publisher.

**Animation:** Quaternius — Universal Animation Library  
https://quaternius.com/packs/universalanimationlibrary.html

- 120+ humanoid animations.
- Includes locomotion in multiple directions and general movement/action clips.
- Publisher states that exports were tested in Godot.
- GLB/FBX formats; CC0 according to the publisher.

## Party differentiation

Keep the three heroes in the same art direction, but distinguish them through:
- different outfit silhouettes and layered clothing;
- different hair and head silhouettes;
- controlled, distinct material/color palettes;
- different idle poses and movement animation choices where available.

Do not finalize names, biographies, facial details, or exact outfits in this technical asset plan. Those belong to the character-design stage.

## Quality gate before replacing the player placeholder

1. Obtain the actual free/standard files from the publisher pages.
2. Preserve the included license/readme files.
3. Inspect the glTF/GLB models and textures; confirm no paid-only source files are required.
4. Import one representative base character into Godot 4.
5. Check scale, skeleton mapping, materials, skin deformation, and animation playback.
6. Check readability and performance on a phone-sized display.
7. If the pack's visual style does not meet the intended dark-fantasy quality, keep it as a temporary rig/pipeline reference and find a better-matching licensed character pack before locking the final art.

## Current status

- [x] Candidate pipeline researched.
- [x] License and format information checked against publisher pages.
- [ ] Asset archives downloaded into the project.
- [ ] First character imported into Godot.
- [ ] Animation retargeting checked.
- [ ] Mobile visual/performance check completed.
- [ ] Three final hero designs approved.

**Important:** The models are selected as the first pipeline candidate, not yet integrated. No imported character or runtime test is claimed until the actual asset files are in the repository and inspected.
