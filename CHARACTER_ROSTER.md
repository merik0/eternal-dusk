# Eternal Dusk — Six-Hero Roster (Design Draft)

## Core party rule

The game has **six playable main heroes in total**. Before a battle, the player chooses **three of the six** to form the active combat team. The remaining three stay out of that battle and can be swapped at the camp / party-management screen. This is a deliberate variety-first structure inspired by the flexibility of ensemble RPGs such as Expedition 33, while keeping Eternal Dusk's own world, characters, story, and mechanics original.

The six heroes should have distinct combat identities, silhouettes, faces, outfits, animations, and progression choices. The three active slots must support meaningful team combinations rather than one mandatory lineup.

## 1. Kael Veyr — The Oathbound
- **Combat identity:** Defensive vanguard; protection, guarding, and controlled counterattacks.
- **Silhouette:** Broad shoulder line, long split travel coat, layered shoulder mantle.
- **Face and hair:** Calm, angular face; dark ash-brown hair, slightly long and swept back.
- **Palette:** Charcoal, weathered silver, muted blue-green.
- **Signature visual:** Fractured-circle insignia on the mantle; restrained metal trim.
- **Personality direction:** Reserved, dependable, carries the burden of a broken oath.

## 2. Lyra Venn — The Star Archivist
- **Combat identity:** Arcane support; recovery, team enhancements, and resource manipulation.
- **Silhouette:** Layered high-collar robe, asymmetrical short cloak, fine hanging details.
- **Face and hair:** Thoughtful expression; dark auburn hair tied back with loose strands.
- **Palette:** Deep teal, faded ivory, pale gold.
- **Signature visual:** Constellation stitching and a small illuminated archive charm.
- **Personality direction:** Curious, analytical, compassionate beneath a guarded exterior.

## 3. Soren Ashfall — The Dusk Wanderer
- **Combat identity:** Agile striker; flexible damage, evasion, and disruption.
- **Silhouette:** Light travel layers, hooded half-cloak, long scarf with a distinct trailing shape.
- **Face and hair:** Observant expression; black curls, one side tucked back.
- **Palette:** Slate, muted plum, ash-white accents.
- **Signature visual:** Weathered map case and a broken compass motif.
- **Personality direction:** Wry, independent, gradually learns to trust the group.

## 4. Eira Solenne — The Frostbound Seer
- **Combat identity:** Control specialist; slows, weakens, and reshapes enemy turns.
- **Silhouette:** Tall, flowing layered mantle with crystalline fabric accents; elegant but practical travel boots.
- **Face and hair:** Composed expression; pale-blonde braid with loose framing strands.
- **Palette:** Frosted blue, soft grey, muted lavender.
- **Signature visual:** A fractured glass pendant that catches light.
- **Personality direction:** Patient, perceptive, cautious about the future she can glimpse.

## 5. Dain Orvek — The Ironwild
- **Combat identity:** Heavy breaker; stagger pressure, area impact, and risk-reward attacks.
- **Silhouette:** Compact powerful frame, asymmetrical leather-and-metal armor, rugged shoulder guard.
- **Face and hair:** Weathered face; close-cropped dark hair and a short beard.
- **Palette:** Rust, dark umber, aged bronze.
- **Signature visual:** Salvaged armor plates marked with old expedition symbols.
- **Personality direction:** Blunt, resourceful, protective of people who cannot defend themselves.

## 6. Nym Aurel — The Veilkeeper
- **Combat identity:** Tactical trickster; decoys, marks, and combo setup for allies.
- **Silhouette:** Slim layered outfit, split short coat, flowing translucent-looking scarf (use restrained geometry/materials).
- **Face and hair:** Alert expression; silver-black bob with a distinctive side part.
- **Palette:** Ink violet, smoke grey, pale rose accents.
- **Signature visual:** Small floating-looking talisman pieces attached physically to the belt and sleeves.
- **Personality direction:** Playful but guarded, clever, notices details others overlook.

## Team-building goals

- Each hero should contribute a distinct tactical role, but no hero should be mandatory.
- Build at least several viable three-hero combinations through complementary abilities.
- Include party synergies: protection + counter, control + burst, marks + follow-up, and support + sustained pressure.
- Make each hero's skill tree and equipment choices meaningfully alter play style.
- Provide clear character-specific tutorials and readable combat feedback.
- Allow party selection/swapping at camp; save the chosen lineup.

## Shared art direction

- Semi-stylized high-quality 3D fantasy, expressive readable faces, strong silhouettes, believable layered fabrics and armor.
- Avoid exaggerated proportions and noisy ornamentation.
- Each character must remain recognizable in the mobile battle camera.
- Use a shared shader family and optimized texture atlases, with restrained transparency.
- Keep consistent lighting and color grading across portraits, camp scenes, and battle scenes.

## Production approach

1. Inspect actual licensed base meshes, outfits, and animation files before selecting the final pipeline.
2. Prototype one representative hero and verify skeleton, materials, scale, and animation playback in Godot 4.
3. Establish a reusable character scene and material/rig workflow.
4. Create/import all six distinct heroes using that verified pipeline.
5. Build a party-selection screen with six hero cards and three active slots.
6. Connect the selected lineup to turn-based battle setup and save data.
7. Do not mark a hero integrated until actual model files are committed and checked.

## Status

- [x] Six-hero total roster rule recorded.
- [x] Three-of-six active battle selection rule recorded.
- [x] Six initial character identities and combat roles drafted.
- [ ] Final models selected.
- [ ] Character files imported.
- [ ] Rig and animation playback verified.
- [ ] Six-character roster/three-slot selection screen connected.
- [ ] Party selection saved and restored.
