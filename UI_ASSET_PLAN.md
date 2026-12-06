# Eternal Dusk — UI Art Direction & Asset Plan

## Status
Design direction selected for implementation planning. The UI pack below is a researched candidate; it has **not** been downloaded or imported yet.

## Visual identity
- Mood: dark, ancient, mysterious fantasy; readable and restrained rather than visually crowded.
- Main palette: charcoal / obsidian, aged silver, muted turquoise accents, and pale antique gold for important highlights.
- Materials: dark slate, forged-metal borders, subtle engraved details, parchment only for lore and journal content.
- Typography: elegant fantasy-style headings paired with a highly legible body font. Keep small-screen text clear.
- Motion: short, subtle fades and restrained highlights; avoid heavy effects that hurt mobile performance.

## Primary UI asset candidate
**Classic Dark Fantasy RPG UI Kit**
- Source: https://amompharetus.itch.io/classic-dark-fantasy-rpg-ui-kit
- Publisher listing describes 114 transparent PNG assets, 98 editable SVGs, two fonts, and a Godot 4 theme.
- Listing states CC0 1.0 for the UI artwork/theme; bundled fonts are listed under SIL Open Font License 1.1.
- Includes scalable 9-slice panels, button states, inventory slots, equipment silhouettes, status frames, and a title-screen frame.
- Status: Candidate only. Before importing, download from the publisher and verify the included license files, package contents, and actual Godot version compatibility. Keep the license files in the repository.

## Screen plan
1. **App icon** — a simple eclipse / broken-ring emblem in aged silver on a near-black field, with one muted turquoise glint. Must remain recognizable at small launcher sizes.
2. **Main menu** — atmospheric 3D scene behind a restrained UI: distant fortress silhouette, low fog, and the three heroes shown as small readable silhouettes. Buttons: New Game, Continue, Load Game, Settings.
3. **Party / character screen** — three hero portraits or 3D previews, names, level, role, core stats, and equipment access.
4. **Inventory and equipment** — clear grid, item details, rarity borders, compare/equip actions, and large touch targets.
5. **Quest journal and map** — readable objective list, region map, quest markers, and lore pages.
6. **Combat HUD** — three party members, health/resource bars, turn order, action choices, target selection, and clear status effects.
7. **Camp / save screen** — party overview, rest and save interaction, and access to character management.
8. **Settings** — graphics quality, frame-rate option where supported, audio, language, camera sensitivity, and touch-control sizing.

## Mobile usability rules
- Design for portrait and landscape only after the intended gameplay orientation is finalized; combat and exploration layouts must remain usable on common phone aspect ratios.
- Use Godot Control nodes, containers, anchors, and a shared Theme resource.
- Use 9-slice panels so borders do not stretch awkwardly.
- Keep touch targets comfortably large, text readable, and important controls away from screen edges and device cutouts.
- Provide scalable layouts for different aspect ratios; avoid baking all UI into one fixed-size image.
- Prefer lightweight PNG/SVG UI elements and avoid expensive full-screen effects.

## Implementation order
1. Verify and obtain the UI pack and its license.
2. Add the shared Godot Theme and a reusable panel/button component.
3. Build the main menu layout and connect its buttons to real scene flow.
4. Build the icon and title-screen art as separate assets.
5. Add party, inventory, journal, combat HUD, camp, and settings screens one at a time.
6. Check scene paths, resource references, and mobile scaling after each stage.

## References
- Godot UI controls and scalable layout: https://docs.godotengine.org/en/stable/tutorials/ui/index.html
- Godot multiple resolutions and mobile aspect ratios: https://docs.godotengine.org/en/stable/tutorials/rendering/multiple_resolutions.html

## Important
This plan does not claim any UI art has been downloaded, imported, or tested in the game. The first implementation stage is to verify the pack contents and then integrate only the assets actually obtained.
