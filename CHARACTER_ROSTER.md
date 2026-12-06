# Eternal Dusk — Main Party Roster (Design Draft)

The battle party remains exactly three characters. These are the initial creative direction for the main cast; final face meshes, proportions, and outfit assets are selected only after inspecting actual imported models.

## 1. Kael Veyr — The Oathbound
- **Party role:** Defensive front-line protector; helps the team withstand pressure.
- **Silhouette:** Broad shoulder line, long split travel coat, layered shoulder mantle.
- **Face and hair:** Calm, angular face; dark ash-brown hair, slightly long and swept back.
- **Palette:** Charcoal, weathered silver, muted blue-green.
- **Signature visual:** A small fractured-circle insignia on the mantle; restrained metal trim.
- **Personality direction:** Reserved, dependable, carries the burden of a broken oath.

## 2. Lyra Venn — The Star Archivist
- **Party role:** Support and arcane specialist; team recovery and tactical enhancements.
- **Silhouette:** Narrower profile, layered high-collar robe, asymmetrical short cloak.
- **Face and hair:** Thoughtful expression; dark auburn hair tied back with loose strands.
- **Palette:** Deep teal, faded ivory, pale gold.
- **Signature visual:** Fine constellation stitching and a small illuminated archive charm.
- **Personality direction:** Curious, analytical, compassionate beneath a guarded exterior.

## 3. Soren Ashfall — The Dusk Wanderer
- **Party role:** Agile specialist; adaptable damage and disruption.
- **Silhouette:** Light travel layers, hooded half-cloak, long scarf with a distinct trailing shape.
- **Face and hair:** Youthful but weathered expression; black curls, one side tucked back.
- **Palette:** Slate, muted plum, ash-white accents.
- **Signature visual:** A weathered map case and a broken compass motif.
- **Personality direction:** Wry, observant, independent, gradually learns to trust the group.

## Shared art direction
- Semi-stylized 3D fantasy, readable facial features, strong silhouettes, believable layered fabrics.
- Avoid exaggerated proportions and noisy ornamentation.
- Each character must remain recognizable in a small mobile battle camera.
- Keep materials economical: shared shader family, limited texture atlases, restrained transparency.
- Use consistent lighting and color grading across portraits, camp scenes, and battle scenes.

## Production approach
1. Use the Quaternius base-character and fantasy outfit packs as a rig/mesh starting candidate only; inspect the actual downloads before deciding whether their low-poly style meets the target.
2. Build three distinct silhouettes with modular clothing and palette changes.
3. Replace or refine any pieces that look too generic for the game's intended presentation.
4. Import one hero first, verify skeleton/material scale in Godot, then repeat the proven pipeline for the other two.
5. Do not mark any hero as integrated until the actual model files are committed and opened successfully in Godot.

## Status
- [x] Three-person party requirement retained.
- [x] Initial visual identities and gameplay roles drafted.
- [ ] Final models selected.
- [ ] Character files imported.
- [ ] Rig and non-combat animation playback verified.
- [ ] Portraits and character-select screen connected.
