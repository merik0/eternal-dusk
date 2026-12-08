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
| Main character bases | Quaternius — Universal Base Characters | https://quaternius.com/packs/universalbasecharacters.html | CC0; 6 rigged humanoid bases; glTF and FBX; compatible with the Universal Animation Library. | Technical rig test only — not final hero art |
| Character clothing | Quaternius — Modular Character Outfits: Fantasy | https://quaternius.com/packs/modularcharacteroutfitsfantasy.html | CC0; 12 modular outfits / 62 parts; glTF and FBX; humanoid rig retargeting. | Technical rig test only — not final hero art |
| Character animation | Quaternius — Universal Animation Library | https://quaternius.com/packs/universalanimationlibrary.html | CC0; 120+ humanoid animations; includes glTF/GLB and Godot-tested exports. | Free Standard tier: technical animation test only; not approved for final |
| Forest and natural regions | Quaternius — Stylized Nature MegaKit | https://quaternius.com/packs/stylizednaturemegakit.html | CC0; 116 textured nature models; glTF available; source version includes Godot implementation. | Greybox/background only; not approved for final foreground |
| Medieval settlement / architecture | Quaternius — Medieval Village MegaKit | https://quaternius.com/packs/medievalvillagemegakit.html | CC0; 300+ modular pieces; glTF available; grid-based construction; source version includes Godot implementation. | Greybox/background only; not approved for final architecture |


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
| Medieval/fantasy props and set dressing | Quaternius — Fantasy Props MegaKit | https://quaternius.com/packs/fantasypropsmegakit.html | Publisher lists CC0, 200+ low-poly props, shared texture sets, FBX/OBJ/glTF/Blend. The free Standard download is a subset; Source version adds engine scenes/collisions. Check the exact downloaded archive and its included license. | Prototype/set-dressing only; not approved for final hero assets |
| Dark fantasy 2D UI | Amompharetus — Classic Dark Fantasy RPG UI Kit | https://amompharetus.itch.io/classic-dark-fantasy-rpg-ui-kit | Publisher page describes 114 PNGs, 98 SVGs, Godot 4 theme/demo, CC0 art; bundled fonts use SIL OFL 1.1. Verify archive contents and font notices before shipping. This is a 2D UI kit, not 3D art. | Candidate — not imported |

## Scope and quality notes

- The current shortlist is a useful starter library, not a complete production-ready asset set for a cinematic, Expedition 33-inspired visual target.
- Quaternius packs are stylized/low-poly. They can help with blockout, prototypes, props and selected background assets, but they may not meet the final character/hero quality target without substantial art direction, material work, rig/animation checks and replacement of unsuitable assets.
- Poly Haven and ambientCG are material/environment support sources; they do not provide a complete cast, bespoke hero animations, narrative scenes or a finished game world.
- The UI kit is a visual starting point only. It must be adapted for the project's Android screen sizes, touch targets and established UI design.
- Before integration, check each asset's exact license, formats, polygon/texture budgets, skeleton compatibility, scale, Android rendering cost and whether it matches Eternal Dusk's art direction.
- No listed pack is claimed to be downloaded, integrated, tested or shipped unless the project contains the actual files and the relevant checks have passed.



## Additional source categories and gap review (checked 2026-12-08)

The current list is a **starter shortlist, not a complete production asset library**. Keep using the existing sources first; do not replace them or add duplicates without a concrete gap.

### Character animation

| Purpose | Existing candidate | Source | License / compatibility notes | Status |
|---|---|---|---|---|
| Humanoid animation set | Quaternius — Universal Animation Library | https://quaternius.com/packs/universalanimationlibrary.html | The publisher page describes 120+ retargetable humanoid animations and a CC0 license, with Godot-compatible exports. Verify the exact downloaded archive, included license, rig mapping and clip quality against Eternal Dusk's six character bases. | Already listed above — candidate only; not imported or approved for final use |

**Gap decision:** No extra animation publisher is needed yet. First test the already-listed Quaternius animation candidate with one representative character. The Character Asset Plan's “no animation pack approved yet” means no pack has passed the project's integration/quality gate; it does not mean the source is missing from this shortlist.

### Visual effects (supplementary 2D source)

| Purpose | Asset pack | Source | License / compatibility notes | Status |
|---|---|---|---|---|
| Particle textures / 2D VFX masks | Kenney — Particle Pack | https://kenney.nl/assets/particle-pack | Publisher lists 80 particle assets and CC0. This is a supplementary 2D texture source for particle materials/masks; it is **not** a complete 3D spell/VFX library. Check texture dimensions, style fit and Android cost. | Not approved for final VFX; optional technical prototype only |

### Audio

| Purpose | Asset pack / source | Source | License / compatibility notes | Status |
|---|---|---|---|---|
| Menu and interface feedback | Kenney — Interface Sounds | https://kenney.nl/assets/interface-sounds | Publisher lists 100 audio assets and CC0. Keep the pack's license file and inspect the actual OGG/WAV contents before use. | Optional UI sound test only; not approved until auditioned |
| Short event cues | Kenney — Music Jingles | https://kenney.nl/assets/music-jingles | Publisher lists 85 short audio jingles and CC0. These are brief event cues, **not** a full looping soundtrack. | Temporary short cue only; not approved as soundtrack |
| Background music discovery | OpenGameArt | https://opengameart.org/ | Discovery source only. Every individual track must be checked on its own source page; do not assume the site or a collection page gives every track the same license. Prefer clearly documented CC0 tracks for the simplest project attribution workflow. | Discovery reference — no track selected |

### Fonts and text

| Purpose | Source | License / compatibility notes | Status |
|---|---|---|---|
| Readable UI / title fonts | Google Fonts | https://fonts.google.com/ — select only a family whose own files/page clearly identify SIL Open Font License 1.1 (OFL). Verify Turkish glyph coverage (ğ, Ğ, ş, Ş, ı, İ, ö, Ö, ü, Ü, ç, Ç), weights, readability at phone size and font file size. Preserve the exact OFL and copyright notices. | Discovery source — no font selected |

### New source review rules

1. These additions are **proposals/candidates**, not user-approved imports. Do not download, import, or replace existing assets without the user's explicit approval.
2. Check the exact publisher page and the exact archive's included license at download time. A platform, publisher, or collection's general license statement is not a substitute for the individual asset's license.
3. Preserve license/readme/attribution notices and record the exact asset version/date.
4. Test a small sample in the existing Godot 4 project before any bulk import. Check rig/material compatibility, texture memory, draw calls, shader cost, audio size and Android performance.
5. Avoid mixing packs with visibly incompatible art styles. Prefer the existing art direction and adjust materials/lighting rather than building a patchwork of unrelated packs.
6. Do not treat a particle texture pack as finished VFX, short jingles as a full soundtrack, or an animation library as final character animation without in-project review.
7. Before searching for more sources, inspect this file and the three asset plans. Search externally only for a clearly documented missing category or a quality gap in an existing candidate.


## Zero-budget quality policy — user requirement (2026-12-08)

**Hard budget: $0 for every asset used in Eternal Dusk.** Never recommend paid tiers, subscriptions, paid plugins, Patreon-only files, or trial-only resources. Optional donations are acceptable only when the download itself is free. For mixed free/paid packs, use only the exact free tier and record its limitations. Verify the exact archive and license at download time.

### Free candidates and limitations
- **Quaternius Universal Animation Library** — free Standard download is the candidate; its Pro and Source archives are paid and excluded. Do not describe the whole 120+ collection as free. Test the Standard archive on one project character for rig/retargeting compatibility. Official page: https://quaternius.com/packs/universalanimationlibrary.html
- **Kenney Particle Pack** — official pack page lists 80 particle assets at 512×512, CC0/free. Useful as 2D textures/masks, not a finished 3D VFX system. https://kenney.nl/assets/particle-pack
- **Kenney Interface Sounds** — official page lists 100 UI sounds, CC0/free. https://kenney.nl/assets/interface-sounds
- **Kenney Music Jingles** — official page lists 85 short jingles, CC0/free. Event cues only; not a looping soundtrack. https://kenney.nl/assets/music-jingles
- **Kenney Impact Sounds** — free CC0 candidate for general impact/foley; select only sounds fitting the game's tone. https://kenney.nl/assets/impact-sounds
- **Kenney UI Pack** — 430 UI assets, CC0/free candidate; check visual fit before use. https://kenney.nl/assets/ui-pack
- **Google Fonts** — catalogue, not a blanket license. Verify the individual font's SIL OFL 1.1 (or compatible) license and Turkish glyphs ğ Ğ ş Ş ı İ ö Ö ü Ü ç Ç; retain its license. https://fonts.google.com/
- **OpenGameArt** — discovery only. For each music track, verify exact $0 download, individual license, and game/commercial-use permission. Reject unclear, non-commercial, paid, or missing-license tracks.

### Approval gate (every candidate)
1. Exact archive costs $0; no subscription or paid account.
2. Exact archive license permits intended game use; retain LICENSE/README/attribution.
3. Free tier actually contains the needed files (no Pro/Source assumptions).
4. Test in Godot 4 and on Android; check style, compatibility, and performance.
5. User explicitly approves before download/import.

If no high-quality free candidate fits a category, document the gap and consider an original lightweight Godot solution. Do not silently substitute a paid asset.


## Visual quality cleanup — user instruction (2026-12-08)

The user explicitly rejected cheap-looking / low-quality graphics. The approved target is cinematic, atmospheric, semi-stylized high-quality original dark fantasy, inspired only at a broad presentation level by reference image 1 / Expedition 33. Free is mandatory, but free alone is never a reason to accept an asset.

### Status correction: no junk assets were imported
All items in this document are source candidates only. No third-party pack from this list has been downloaded or imported into the game. Therefore there were no imported assets to delete. The cleanup below changes candidate status so prototype-oriented packs are not mistaken for final-quality production art.

### Demoted — prototype/reference only, not final art approval
- Quaternius stylized/low-poly environment and prop packs (Stylized Nature, Medieval Village, Fantasy Props): optional blockout, greybox, distant/background or rig-pipeline references only. Do not use as final hero/foreground art unless a representative in-engine sample demonstrably reaches the approved visual bar after materials, lighting and set dressing.
- Quaternius Universal Base Characters / free Standard animation archive / modular outfits: technical rig and animation-pipeline candidates only. Not approved as final playable hero visuals. The free Standard archive is the only permitted animation tier; paid Pro/Source tiers are excluded.
- Kenney Particle Pack: removed from the visual-quality shortlist; generic 2D particle textures are not an acceptable substitute for bespoke cinematic 3D VFX. Reconsider only for technical masks/prototyping if explicitly useful.
- Kenney UI Pack and Fantasy UI Borders: not approved as the game's visual identity. Generic UI pieces may be used only for temporary wireframes.
- Kenney Music Jingles: optional temporary UI/event placeholder only, not soundtrack or final score.
- Cenji Low Poly Winter Nature Pack: excluded from active sourcing because the exact license was not sufficiently established and the low-poly look is not a fit for final foreground art.
- OpenGameArt: discovery catalogue only, not an approved source pack. Individual track/model licenses and quality must be checked separately; unclear-license assets are excluded.
- Google Fonts: font discovery only, not a visual asset pack. Select a specific family only after license, Turkish glyph coverage and phone readability are checked.

### Still worth evaluating as focused candidates (not approved or imported)
- Poly Haven — CC0 PBR materials/HDRIs and selected environment models. High-detail models and large textures need mobile optimization; realistic materials can help a coherent scene.
- ambientCG — CC0 PBR surface materials. Supporting material library, not a source of finished characters or environments.
- Classic Dark Fantasy RPG UI Kit by Amompharetus — strongest current UI candidate because its publisher listing describes a Godot 4 theme and coherent dark-fantasy UI set. Inspect actual files at phone resolution; reject if generic, cluttered or cheap.
- Dark Fantasy FREE UI & HUD Kit by AnnoMotion — supplementary UI candidate only; compare actual assets against the primary kit before choosing one. Do not combine packs just to increase quantity.
- Quaternius and other stylized packs must pass a representative in-game quality review; free Standard availability does not imply final-art approval.

### Strict visual acceptance test (must pass every item)
1. Representative screenshot in the actual Godot project looks coherent with the approved cinematic dark-fantasy target — not like a generic low-poly mobile game or mixed asset-store demo.
2. Character silhouettes, faces, clothing, materials and animation deformation look intentional at phone resolution.
3. Environment assets have believable scale, surface response, variation, lighting and composition; no obvious repeated modular seams or toy-like proportions.
4. UI looks bespoke and readable, with restrained ornament, consistent iconography and proper touch spacing; no mismatched pack collage.
5. VFX and audio are polished and tonally consistent; no generic/cartoon effects merely because they are free.
6. Godot 4 import, Android frame-time, memory and texture budgets are acceptable.
7. Exact free download tier and license are verified and preserved.
8. User sees and approves the representative sample before any bulk integration.

Decision rule: If a candidate fails the visual test, reject it even if free and CC0. Leave the category open and research another genuinely free source or create an original lightweight solution. Never lower the quality bar to fill a checklist.


## Final-art candidate status — authoritative cleanup (2026-12-08)

This section overrides any older generic "Candidate" wording above. The user requires $0 assets **and** a premium, coherent cinematic dark-fantasy result. No third-party pack listed here has been imported. There was no low-quality imported content to delete; this is a source-list cleanup only.

- Quaternius Universal Base Characters, Fantasy Outfits and Universal Animation Library (free Standard tier only): technical rig/retargeting tests, not approved final hero models, outfits or animation presentation.
- Quaternius Stylized Nature, Medieval Village and Fantasy Props: greybox, layout, distant/background or carefully selected set-dressing only. Not approved as final foreground/world identity.
- Kenney Particle Pack: not approved as final VFX. Kenney generic UI packs/borders are not approved as final UI identity. Kenney Interface Sounds and Music Jingles may be auditioned as temporary placeholders only; reject if they sound/look mismatched.
- Cenji Low Poly Winter Nature Pack: excluded pending clear license and quality proof.
- Poly Haven and ambientCG: supporting CC0 PBR/HDRI/material sources only, not complete character/world kits; optimize for Android.
- Amompharetus Classic Dark Fantasy RPG UI Kit: primary UI candidate to inspect, not approved. AnnoMotion Dark Fantasy FREE UI/HUD Kit: secondary candidate, not approved. Do not combine them without a visual reason.
- OpenGameArt and Google Fonts are discovery catalogues only; each individual item/license/glyph set must be verified.

**Nothing is approved for production art until an actual representative sample is shown in Godot at phone resolution, passes style/quality/mobile/license checks, and the user explicitly approves it.** If no free candidate passes, leave the art gap open and create original lightweight assets; never lower the quality bar or use paid content.
