# Eternal Dusk — Character Asset Plan

## Visual target

The roster contains six playable heroes; the player selects three for each battle. Assets and rigs must support six distinct characters without multiplying memory use unnecessarily.

Six distinct playable heroes in one coherent dark-fantasy world. Characters must read clearly at mobile screen size and remain visually consistent with the environments. Do not lock a final character design based only on a pack thumbnail: inspect the actual model, materials, rig, and animation deformation first.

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

**Animation:** No animation pack is approved yet. First priority is to obtain clean idle, walk, run, turn, and non-combat expressive clips that can be used safely and retargeted to the selected rig. Any animation source must be reviewed clip-by-clip and its license preserved. Do not import unrelated or unsuitable clips merely because they are bundled together.

## Six-hero roster and asset variation

Keep the six heroes in the same art direction, but distinguish them through:
- six distinct outfit silhouettes and layered clothing;
- six different hair and head silhouettes;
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

- [x] Candidate character mesh/clothing pipeline researched.
- [ ] Suitable non-combat animation set selected.
- [x] License and format information checked against publisher pages.
- [ ] Asset archives downloaded into the project.
- [ ] First character imported into Godot.
- [ ] Animation retargeting checked.
- [ ] Mobile visual/performance check completed.
- [ ] Six final hero designs approved.

**Important:** The models are selected as the first pipeline candidate, not yet integrated. No imported character or runtime test is claimed until the actual asset files are in the repository and inspected.


## Visual quality decision — 2026-12-08

The Quaternius base characters, outfits and animation archive remain technical pipeline candidates only, not approved final hero art. Their free/CC0 status does not establish that their appearance meets the approved cinematic, semi-stylized dark-fantasy target.

- Do not replace the capsule placeholder with these models as final heroes solely because they are free or easy to rig.
- They may be used for a temporary rig/retargeting test only if useful; keep them out of final presentation if they look generic, low-poly or toy-like.
- Final six hero visuals require a coherent premium-looking style, distinct silhouettes, convincing materials, good facial/cloth detail and polished animation, while remaining mobile performant.
- Do not search for paid alternatives. If no suitable $0 licensed candidate is found, record the gap and propose an original lightweight workflow.
- Before any import, show a representative sample and obtain the user's explicit approval.
