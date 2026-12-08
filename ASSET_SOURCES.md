# Eternal Dusk — Asset Sources

This file records candidate third-party assets before they are imported. Every pack must be checked again at download/import time, and its included license file must be kept with the project.

## Selection rules

- Prefer ready-made, high-quality assets over hand-made placeholders.
- Prefer glTF/GLB for 3D assets where available.
- Confirm the exact pack's license, file formats, Godot compatibility, and mobile performance before integration.
- Keep source URLs and license notes here; do not assume every pack from one publisher has the same license.
- Use original project code and adapt assets only within their license terms.

## Initial shortlist

| Purpose | Asset pack | Source | License / compatibility notes | Status |
|---|---|---|---|---|
| Main character bases | Quaternius — Universal Base Characters | https://quaternius.com/packs/universalbasecharacters.html | CC0; 6 rigged humanoid bases; glTF and FBX; compatible with the Universal Animation Library. | Candidate |
| Character clothing | Quaternius — Modular Character Outfits: Fantasy | https://quaternius.com/packs/modularcharacteroutfitsfantasy.html | CC0; 12 modular outfits / 62 parts; glTF and FBX; humanoid rig retargeting. | Candidate |
| Character animation | Quaternius — Universal Animation Library | https://quaternius.com/packs/universalanimationlibrary.html | CC0; 120+ humanoid animations; includes glTF/GLB and Godot-tested exports. | Candidate |
| Forest and natural regions | Quaternius — Stylized Nature MegaKit | https://quaternius.com/packs/stylizednaturemegakit.html | CC0; 116 textured nature models; glTF available; source version includes Godot implementation. | Candidate |
| Medieval settlement / architecture | Quaternius — Medieval Village MegaKit | https://quaternius.com/packs/medievalvillagemegakit.html | CC0; 300+ modular pieces; glTF available; grid-based construction; source version includes Godot implementation. | Candidate |


## Additional high-quality environment sources

| Purpose | Source | License / compatibility notes | Status |
|---|---|---|---|
| Environment models, HDRIs and textures | https://polyhaven.com/ | Published assets are CC0; verify each asset page and preserve source metadata. Prefer optimized glTF/GLB where offered. | Candidate |
| PBR materials, ground surfaces and environment textures | https://ambientcg.com/ | CC0 asset library; verify downloaded asset metadata and retain license information. | Candidate |
| Engine implementation reference | https://docs.godotengine.org/en/stable/ | Official Godot documentation; documentation reference, not a game asset. | Reference |

## Integration checklist

- [ ] Download the selected free package from its publisher page.
- [ ] Preserve the package's license text and record the download/version date.
- [ ] Inspect model scale, materials, skeleton, animation clips, and texture sizes.
- [ ] Import a small representative sample into Godot 4 before bulk integration.
- [ ] Check mobile rendering cost and memory use.
- [ ] Replace the current capsule player placeholder only after a suitable character is imported and checked.
- [ ] Record final imported paths and any required attribution here.

## Important

These are researched candidates, not yet imported assets. No third-party model or animation is claimed to be integrated until the actual files are present in the repository and verified.


## Additional shortlisted packs (checked 2026-12-08)

| Purpose | Asset pack | Source | License / compatibility notes | Status |
|---|---|---|---|---|
| Medieval/fantasy props and set dressing | Quaternius — Fantasy Props MegaKit | https://quaternius.com/packs/fantasypropsmegakit.html | Publisher lists CC0, 200+ low-poly props, shared texture sets, FBX/OBJ/glTF/Blend. The free Standard download is a subset; Source version adds engine scenes/collisions. Check the exact downloaded archive and its included license. | Candidate — not imported |
| Dark fantasy 2D UI | Amompharetus — Classic Dark Fantasy RPG UI Kit | https://amompharetus.itch.io/classic-dark-fantasy-rpg-ui-kit | Publisher page describes 114 PNGs, 98 SVGs, Godot 4 theme/demo, CC0 art; bundled fonts use SIL OFL 1.1. Verify archive contents and font notices before shipping. This is a 2D UI kit, not 3D art. | Candidate — not imported |

## Scope and quality notes

- The current shortlist is a useful starter library, not a complete production-ready asset set for a cinematic, Expedition 33-inspired visual target.
- Quaternius packs are stylized/low-poly. They can help with blockout, prototypes, props and selected background assets, but they may not meet the final character/hero quality target without substantial art direction, material work, rig/animation checks and replacement of unsuitable assets.
- Poly Haven and ambientCG are material/environment support sources; they do not provide a complete cast, bespoke hero animations, narrative scenes or a finished game world.
- The UI kit is a visual starting point only. It must be adapted for the project's Android screen sizes, touch targets and established UI design.
- Before integration, check each asset's exact license, formats, polygon/texture budgets, skeleton compatibility, scale, Android rendering cost and whether it matches Eternal Dusk's art direction.
- No listed pack is claimed to be downloaded, integrated, tested or shipped unless the project contains the actual files and the relevant checks have passed.

