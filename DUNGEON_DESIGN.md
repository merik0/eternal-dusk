# Eternal Dusk — Dungeon Design Bible
## Six regional dungeons, room flow, puzzles, encounters, mini-bosses and rewards

> **Production status:** This is a detailed design specification. It does not mean the dungeons are already built in Godot. Room geometry, art, animation, combat implementation, audio, save-state handling and playtesting remain production tasks.

## Global dungeon rules

### Player experience
- The game is a mobile 3D turn-based RPG. Exploration rooms must be readable on a phone screen, with clear landmarks and a limited number of simultaneous interactable objects.
- The active battle party is always three heroes selected from the six-character roster. No puzzle or boss requires one exact hero; every character-specific interaction has a non-character-specific alternative.
- A dungeon should take approximately 25–45 minutes on a first visit, excluding optional branches and retries. This is a pacing target, not a timer.
- Each dungeon has one main route, at least one optional branch, one safe checkpoint before its final section, one shortcut that loops toward its entrance, and one guaranteed completion reward.
- Dungeons can be revisited after completion. Story-critical state changes persist; ordinary enemies may reset according to the encounter-reset rules, but one-time chests and unique rewards never respawn.
- Do not use forced precision platforming, long unskippable traversal, or environmental hazards that randomly remove player control.
- Every puzzle communicates its rules through environmental clues and a journal hint. An optional hint becomes available after a reasonable period of unsuccessful interaction; the player is never permanently blocked by a hidden pixel-perfect clue.
- Combat spaces support a maximum of four standard enemies at once. Elite encounters use one elite and no more than two supporting enemies.
- No dungeon requires Legendary equipment. Fixed Epic-or-lower rewards and the shared level progression must be sufficient for the main story.
- Optional routes can reward extra materials, lore, cosmetics or build choices, but never hide a required main-story key item behind an obscure optional puzzle.

### Standard room grammar
1. **Threshold:** visual introduction, entrance landmark and safe orientation.
2. **Teaching room:** introduces one dungeon-specific interaction without a demanding battle.
3. **Combination room:** combines a known interaction with a standard enemy encounter.
4. **Optional branch:** contains lore, a chest, a shortcut mechanism or a crafting resource.
5. **Checkpoint:** clear rest point and a readable preview of the next challenge.
6. **Trial room:** tests the dungeon's central mechanic.
7. **Mini-boss arena:** a distinct encounter with a mechanic previewed earlier.
8. **Anchor chamber:** story interaction, main boss route or region-anchor aftermath.

### Reward rules
- Each main dungeon grants one guaranteed first-clear equipment reward of Rare or Epic rarity, appropriate to story stage.
- Each grants a fixed amount of XP and Soluk Akçe, plus at least one guaranteed crafting material.
- Optional chests use fixed contents. No random chance is required to obtain a named reward.
- Dungeon-only crafting materials can be gathered again from ordinary exploration nodes after the first clear, but unique chest rewards cannot be farmed.
- Legendary items remain tied to the already planned optional super-bosses, hidden quests or endgame trials.

### Technical and accessibility requirements
- Use modular room chunks and shared props, but preserve each dungeon's distinct silhouette, lighting and material language.
- Provide a high-contrast interaction outline and a short interaction label.
- Use camera volumes to prevent walls obscuring the party in narrow rooms.
- Keep combat arenas wide enough for three party members, enemy intent indicators and touch UI.
- Save puzzle state after each completed major mechanism. A player who exits or closes the app should not need to repeat a long puzzle sequence.
- Checkpoints restore party state using the game's established rest rules; they must not duplicate consumables or unique rewards.
- Use subtitle-first dialogue. Voice acting is a later production layer and must not be required to understand a clue.
- Provide reduced camera shake and optional effects intensity settings.

---

# Dungeon 1 — Oathlands: The Oathvault
**Dungeon type:** Buried watch-fort and oath archive  
**Story access:** Available after the first Oathlands exploration objective reveals the sealed watchpost stair. Recommended early-game content; no hard level lock.  
**Narrative purpose:** Reveal that the Oathlands' protective oath was a shared promise to defend ordinary people, not a command to obey a ruler. The vault contains one of the oldest surviving records of the Oath anchor.  
**Visual identity:** Weathered limestone, faded blue cloth, rusted mechanisms, shallow dust, warm light from narrow ceiling cracks.  
**Dungeon-specific mechanic:** **Oath seals** — three-part mechanisms that respond to a sequence of protect, witness and release symbols. The symbols are shown in murals and repeated in the room's architecture.

## Room-by-room route

### O1 — Fallen Watch Threshold
- **Purpose:** Establish scale and orientation.
- **Content:** A broken watch banner, a sealed inner door and a side alcove with a readable mural.
- **Interaction:** Inspect the mural to learn the three Oathvault symbols. The journal records the order as visual icons, not a text-only riddle.
- **Encounter:** None.
- **Exit:** The inner door opens after the mural is inspected; no item pickup is required.

### O2 — Hall of Witnesses
- **Purpose:** Teach the seal interaction.
- **Content:** Three stone plates face a central empty plinth.
- **Puzzle:** Activate the plates in the order shown by the mural: witness, protect, release. Each plate gives a distinct light and sound response. Wrong order resets the sequence without damage or penalty.
- **Clue:** Three statues show a witness holding a lamp, a guardian raising a shield, and a traveller opening a gate.
- **Reward:** Fixed small Soluk Akçe cache.

### O3 — Barracks of the Unsworn
- **Purpose:** First tactical combination.
- **Encounter:** Oathless Sentry x2 and Ashfang Scavenger x1.
- **Battle lesson:** The sentries guard one another; defeating or interrupting the supporting scavenger makes the formation easier to break.
- **Optional find:** A soldier's note explaining that the garrison was ordered to protect evacuees.

### O4 — The Broken Muster Yard (optional branch)
- **Purpose:** Reward exploration and add human context.
- **Encounter:** One Ruin-Captain elite with one Oathless Sentry.
- **Mechanic:** The captain raises a visible guard stance. Players can defend through its announced counter or break the stance with coordinated attacks.
- **Reward:** Guaranteed weapon-upgrade material and a lore entry. This branch is not required to open the main route.

### O5 — The Sealed Record Room
- **Purpose:** Deliver the central story clue.
- **Content:** A checkpoint beacon, three damaged record shelves and a locked archive door.
- **Puzzle:** Find three record plates in the room and place them in slots matching their engraved edge patterns. The correct slots are visually distinct; no inventory sorting puzzle.
- **Story reveal:** The old oath was written as a reciprocal duty between guardians and communities.
- **Checkpoint:** Activating the beacon saves the completed room state.

### O6 — Trial of the Shield
- **Purpose:** Test the dungeon's mechanic in combat.
- **Encounter:** Hollow Bell Adept x1 and Oathless Sentry x2.
- **Mechanic:** The Adept announces a pulse that strengthens guarded enemies. The player can interrupt the charge, defeat the Adept first, or prepare defensive turns.
- **Optional interaction:** A side lever opens a return shortcut to O1 after the encounter.

### O7 — Captain Without a Banner (mini-boss)
- **Arena:** A circular command chamber with a cracked banner pole in the centre.
- **Mini-boss identity:** **Muster Warden**, an oathbound commander who continues to defend an empty formation.
- **Phases:**
  1. Uses a marked single-target challenge and a defensive formation.
  2. Calls two spectral shield markers that reduce incoming damage until their visible links are broken.
- **Readable cues:** A raised blade marks a single-target strike; a planted shield signals the formation barrier.
- **Counterplay:** Guard the marked hero, use team attacks to break the linked markers, or control the boss's support turn.
- **No hard counter:** No specific hero or status effect is mandatory.

### O8 — Oath Record Chamber
- **Purpose:** Story resolution and route back.
- **Interaction:** Recover the Oath anchor record and activate the chamber's return lift.
- **Story beat:** A short memory echo shows a guardian choosing to stay behind so a group of civilians could escape. It is a restrained visual memory, not a graphic scene.
- **Guaranteed first-clear reward:** **Watchkeeper's Edge** (Rare weapon choice: one of two compatible weapon types), fixed XP, Soluk Akçe and Oath-Iron.
- **World state:** The Oathlands archive mural gains its missing inscription. The main Oath-Eater story boss remains a separate encounter.

---

# Dungeon 2 — Verdant Reach: The Rootbound Reliquary
**Dungeon type:** Living root temple beneath the ancient forest  
**Story access:** Entrance appears after the Rootbound Gate exploration and first forest anchor clue.  
**Narrative purpose:** Show that the forest guardian tried to preserve memory by binding every living thing to one unchanging moment.  
**Visual identity:** Huge roots, pale moss, amber sap, stone rings, floating spores and soft shafts of canopy light.  
**Dungeon-specific mechanic:** **Root resonance** — redirect a gentle light pulse through root nodes to open paths. The path is always visible as a faint line; the puzzle is about selecting the correct node order.

## Room-by-room route

### V1 — Rootbound Descent
- **Purpose:** Establish the living temple.
- **Content:** A natural root bridge descends into a broad chamber. The exit is blocked by a closed root lattice.
- **Interaction:** A nearby root node demonstrates that light travels only along connected root veins.
- **Encounter:** None.

### V2 — Saplight Gallery
- **Purpose:** Teach root resonance.
- **Puzzle:** Rotate two large root nodes so the light path reaches the sealed door. Node rotation is limited to clear quarter-turns; the path preview updates before confirmation.
- **Clue:** Carved leaves show the direction in which the light should flow.
- **Failure handling:** Reset is immediate and harmless.

### V3 — The Listening Grove
- **Purpose:** Introduce enemy pressure without obscuring the puzzle.
- **Encounter:** Spore Lantern x1, Thorn Prowler x1 and Rootbound Brute x1.
- **Mechanic:** The Spore Lantern announces a field that strengthens the other enemies. The Prowler marks a vulnerable target before moving.
- **Optional lore:** A seed vessel contains a memory of the forest before the Dusk spread.

### V4 — The Split Canopy (optional branch)
- **Purpose:** Optional traversal and resource reward.
- **Puzzle:** Find two visible root switches on separate raised platforms. The player can use the main path and a short side ramp; no precision jump is required.
- **Encounter:** One Pale Spore-Mother elite.
- **Reward:** Guaranteed Verdant Resin and a cosmetic camp planter.

### V5 — Heartwood Rest
- **Purpose:** Safe pause before the trial.
- **Content:** A quiet chamber with a checkpoint, a readable forest map and a sealed stone seed pod.
- **Interaction:** The seed pod opens after the player has activated both resonance nodes in earlier rooms.
- **Story clue:** The forest anchor preserved memories, but the memory has begun to overwrite the present.

### V6 — The Three Seasons
- **Purpose:** Test observation and sequence.
- **Puzzle:** Three root panels show bud, leaf and fallen leaf. A wall relief depicts the natural cycle. Activate the panels in the cycle's order: bud, leaf, fallen leaf. A journal hint appears if the player requests help.
- **Encounter after puzzle:** Mossback Guardian x2.
- **Combat lesson:** Guardians alternate between guarding and charging. Their intent cues encourage turn planning rather than brute force.

### V7 — Rootheart Sentinel (mini-boss)
- **Arena:** A circular chamber with a central tree stump and three root pylons.
- **Mini-boss identity:** **Reliquary Keeper**, an ancient guardian grown around the temple's lock.
- **Phases:**
  1. The Keeper links to one root pylon and gains a shield.
  2. It changes the active pylon and sends a visible root sweep across the arena.
- **Counterplay:** Interact with a pylon during a safe opening or focus attacks on the linked pylon. The boss never requires a particular element.
- **Accessibility:** The sweep is telegraphed with ground markings and a full turn of warning.

### V8 — Seed of the First Memory
- **Purpose:** Resolve the dungeon's story.
- **Interaction:** Recover a preserved seed-memory and choose to release it from the reliquary, not destroy it.
- **Story beat:** The echo reveals that the forest's guardian once accepted change as part of life.
- **Guaranteed first-clear reward:** **Heartwood Charm** (Rare accessory), fixed XP, Soluk Akçe and Verdant Resin.
- **World state:** A blocked root passage in the overworld opens as a permanent shortcut.

---

# Dungeon 3 — Gloamspire: The Bellfound Crypt
**Dungeon type:** Fortress chapel and buried bell mechanism  
**Story access:** Open after the player reaches Gloamspire's Outer Bailey and discovers the chapel's bell records.  
**Narrative purpose:** Expose how the old kingdom altered public records to make the Dusk Accord appear to be a royal command.  
**Visual identity:** Black stone, tarnished brass, faded crimson banners, dust-filled shafts of light and enormous silent bells.  
**Dungeon-specific mechanic:** **Resonant bells** — strike or silence bells in a pattern indicated by their engraved rings. The player can hear and see a short demonstration before repeating it.

## Room-by-room route

### G1 — Chapel Undercroft
- **Purpose:** Introduce the crypt's scale and route.
- **Content:** A broken altar, stairs down and a bell-shaped seal.
- **Interaction:** Inspect the seal to learn that each bell has a different ring count.
- **Encounter:** None.

### G2 — The Bell Sequence
- **Purpose:** Teach the sound-and-symbol puzzle.
- **Puzzle:** Three small bells display one, two or three engraved rings. A wall relief shows the sequence two, one, three. Activate them in that order.
- **Accessibility:** Each bell also flashes a matching number of light bands; sound is not the only clue.
- **Reward:** Fixed archive token.

### G3 — Scriptorium of Ash
- **Purpose:** Reveal altered records.
- **Encounter:** Hex Scribe x1, Echo Wraith x1, Gloam Guard x1.
- **Mechanic:** The Hex Scribe marks a hero and announces a delayed curse. Players can interrupt it or guard the marked hero.
- **Story object:** Two versions of the same decree, with one line changed.

### G4 — The Sealed Ossuary (optional branch)
- **Purpose:** Side challenge and lore.
- **Encounter:** Chapel Revenant elite.
- **Puzzle:** Open a side reliquary by matching three family emblems to the corresponding stone niches. Emblems are shown in the corridor; there is no hidden code.
- **Reward:** Guaranteed Gloamsteel and a lore entry about the chapel's caretakers.

### G5 — Bellkeeper's Rest
- **Purpose:** Checkpoint and narrative pause.
- **Content:** A checkpoint, a silent bell, and a damaged mural showing civilians gathering beneath the chapel.
- **Interaction:** The player can read a short optional testimony before moving on.
- **Shortcut:** A side door opens to the Outer Bailey after pulling the return lever.

### G6 — The Weight of a Name
- **Purpose:** Puzzle combining the bell and archive themes.
- **Puzzle:** Four nameplates must be placed beneath the correct bell symbols. The order is shown by a mural depicting the names being spoken and then recorded.
- **Wrong choice:** The room gives a soft correction cue; no combat punishment.
- **Encounter:** Bannerbound Knight x2 after the puzzle is solved.

### G7 — The Last Bellkeeper (mini-boss)
- **Arena:** A high circular bell chamber, with three large bells visible behind the boss.
- **Mini-boss identity:** **Crypt Bellwarden**, a former keeper whose duty is trapped in a repeating alarm.
- **Phases:**
  1. Uses a slow, announced bell pulse that increases enemy defence.
  2. Activates one of three bells; its ring pattern announces whether the next effect is a team strike, a guard stance or a turn-delay pulse.
- **Counterplay:** Silence the active bell using the nearby lever during its exposed window, or defend and defeat the boss directly.
- **No audio-only mechanic:** Visual ring symbols always show the upcoming effect.

### G8 — The Unaltered Decree
- **Purpose:** Story resolution.
- **Interaction:** Recover the original decree and compare it with the altered royal version.
- **Story beat:** The record confirms that the Accord was consent shared among guardians, not an order issued by the throne.
- **Guaranteed first-clear reward:** **Bellkeeper's Guard** (Rare armor), fixed XP, Soluk Akçe and Gloamsteel.
- **World state:** The Fallen Chapel's public record board gains the corrected names.

---

# Dungeon 4 — Palecrag: The White Bell Observatory
**Dungeon type:** Mountain observatory and weather station  
**Story access:** Open after the Windbreak Refuge route and the first White Bell Summit clue.  
**Narrative purpose:** Reveal that the Frost anchor was used to preserve warnings and possible futures, but the Dusk distorted possibility into certainty.  
**Visual identity:** Blue ice, dark slate, wind-carved metal, frozen lenses and warm amber lamps in sheltered rooms.  
**Dungeon-specific mechanic:** **Lens alignment** — rotate large mirrors to direct a visible beam through the observatory. Snow and wind are atmospheric only; they never randomly alter puzzle states.

## Room-by-room route

### P1 — The Windlocked Door
- **Purpose:** Introduce the observatory.
- **Content:** A frozen outer door and a sheltered control alcove.
- **Interaction:** Clear the frost from a broad control wheel; the player sees the lens system activate.
- **Encounter:** None.

### P2 — Mirror Hall
- **Purpose:** Teach lens alignment.
- **Puzzle:** Rotate two mirrors to connect the beacon beam to the door receiver. The beam path is previewed before confirming.
- **Clue:** Wall diagrams show the beam bouncing off polished surfaces.
- **Reward:** Small fixed Soluk Akçe cache.

### P3 — Expedition Gallery
- **Purpose:** Battle and environmental story.
- **Encounter:** Frostbitten Hunter x2 and Glacier Moth x1.
- **Mechanic:** The Moth announces a slowing field; Hunters mark a hero before their focused attack.
- **Story object:** An expedition log describing three different possible outcomes of the same storm.

### P4 — The Frozen Supply Wing (optional branch)
- **Purpose:** Optional resource challenge.
- **Encounter:** Icebound Pilgrim elite.
- **Puzzle:** Two supply lockers open by matching simple snowflake symbols shown on their handles. One contains a fixed upgrade material; the other contains a lore note.
- **Reward:** Guaranteed Palecrag Alloy and one consumable recipe.

### P5 — Astronomer's Refuge
- **Purpose:** Checkpoint.
- **Content:** A sheltered observatory room with a checkpoint and a map of the mountain routes.
- **Interaction:** Activate the warm beacon to save progress.
- **Story clue:** The Frost anchor stored possible futures as warnings, not promises.

### P6 — The Three Horizons
- **Purpose:** Test the lens system at a larger scale.
- **Puzzle:** Align three lenses to project three horizon symbols onto a circular floor. The wall mural shows their relative height; no colour-only clue is used.
- **Encounter:** Avalanche Sentinel x2 after the alignment.
- **Combat lesson:** Sentinels announce a heavy action and can be interrupted or guarded against.

### P7 — Horizon Keeper (mini-boss)
- **Arena:** Open observatory dome with a protected central lens.
- **Mini-boss identity:** **Rimeglass Warden**, an ancient weather sentinel.
- **Phases:**
  1. Projects a visible frost line that marks the next pressured lane.
  2. Rotates the central lens and changes the marked lane; the attack remains telegraphed for a full turn.
- **Counterplay:** Use guard/support actions, disrupt the lens during its exposed turn, or focus the boss.
- **Fairness:** No forced movement off cliffs and no instant-kill weather event.

### P8 — The Unfixed Future
- **Purpose:** Story resolution.
- **Interaction:** Recover the Frost memory and choose to preserve multiple possible outcomes rather than one fixed prediction.
- **Story beat:** Eira can comment if present, but the scene works with any party.
- **Guaranteed first-clear reward:** **Horizon Lens** (Rare relic component; not a Legendary relic), fixed XP, Soluk Akçe and Palecrag Alloy.
- **World state:** A safe mountain route toward Veil-Tide Coast is permanently marked.

---

# Dungeon 5 — The Underdeep: The Resonance Archive
**Dungeon type:** Ancient subterranean record engine  
**Story access:** Available after the Shattered Lift is repaired enough to reach the Crystal Galleries.  
**Narrative purpose:** Explain how memories were stored in resonance crystals and how the Echo anchor began confusing preserved voices with living people.  
**Visual identity:** Vast crystal ribs, underground streams, suspended walkways, dark stone machinery and reflected points of light.  
**Dungeon-specific mechanic:** **Echo matching** — activate crystal nodes in the order of a visible sound-wave pattern. The same pattern is represented visually for players who play without audio.

## Room-by-room route

### U1 — Lift Arrival
- **Purpose:** Orientation and safe entry.
- **Content:** A wide lift platform, map marker and inactive archive door.
- **Interaction:** Inspect the door's three resonance sockets.
- **Encounter:** None.

### U2 — Crystal Tuning Hall
- **Purpose:** Teach echo matching.
- **Puzzle:** Three crystals pulse in a sequence. Repeat the sequence using three large floor nodes. The pattern is displayed as expanding rings as well as sound.
- **Failure handling:** A wrong sequence resets immediately; no enemy spawn or resource loss.

### U3 — Buried Processional
- **Purpose:** First combined battle.
- **Encounter:** Shard Husk x2 and Gloom Leech x1.
- **Mechanic:** The Leech announces a resource-drain attempt; the Husks protect one another while their crystal links remain active.
- **Optional lore:** A work roster records the names of the people who built the archive.

### U4 — The Prism Galleries (optional branch)
- **Purpose:** Exploration and elite encounter.
- **Encounter:** Prism Warden elite with one Shard Husk.
- **Puzzle:** Redirect a beam through three visible crystal faces to open a side vault.
- **Reward:** Guaranteed Resonant Shard bundle and a relic-upgrade material.

### U5 — Archivist's Rest
- **Purpose:** Checkpoint and story pause.
- **Content:** A dry platform above the underground river, checkpoint beacon and a readable map.
- **Interaction:** A crystal playback shows the same short sentence spoken by different people across different years.
- **Story clue:** Preserving a voice does not preserve the person who spoke it.

### U6 — The Repeated Voice
- **Purpose:** Test memory distinction.
- **Puzzle:** Four crystal records play short, distinct phrases. Match each phrase to the symbol carved beside its original speaker. The phrase is subtitled and shown as a symbol card; hearing is not mandatory.
- **Encounter:** Deepstone Sentinel x2 after the records are matched.
- **Combat lesson:** Sentinels protect the archive nodes; defeating the linked guard exposes the support unit.

### U7 — Echo Custodian (mini-boss)
- **Arena:** A circular archive engine with three floating crystal nodes.
- **Mini-boss identity:** **Resonance Custodian**, an engine guardian repeating the last command it received.
- **Phases:**
  1. Repeats a clearly telegraphed single-target command.
  2. Activates two echo copies that repeat a weaker version of the previous action after a delay.
- **Counterplay:** Break the active node, defend against the delayed copy, or control the Custodian's turn.
- **Fairness:** Repeated actions have visible markers and cannot trigger without warning.

### U8 — The Living Record
- **Purpose:** Story resolution.
- **Interaction:** Separate the preserved memories from the archive's active command loop.
- **Story beat:** The Echo anchor was intended to help communities remember one another, not trap the voices of the past in endless repetition.
- **Guaranteed first-clear reward:** **Archivist's Focus** (Rare accessory), fixed XP, Soluk Akçe and Resonant Shards.
- **World state:** A new archive terminal becomes available in The Last Hearth for reading collected memory records.

---

# Dungeon 6 — Veil-Tide Coast: The Drowned Observatory
**Dungeon type:** Coastal tide observatory and submerged sanctuary  
**Story access:** Available after the coast's safe landing route is opened. The lower entrance is reached at a predictable low-tide window indicated by a visible tide gauge.  
**Narrative purpose:** Reveal that the Tide anchor linked distant communities and routes; the Dusk twisted those connections into isolation and false reflections.  
**Visual identity:** Saltglass, worn bronze, shallow water, sea caves, pale lanterns and large tide wheels.  
**Dungeon-specific mechanic:** **Tide routing** — turn large wheels to raise or lower water in connected basins. Water levels change only after an explicit interaction and never on a random timer.

## Room-by-room route

### C1 — Drowned Landing
- **Purpose:** Introduce the tide system.
- **Content:** A safe dock, visible tide gauge and sealed inner gate.
- **Interaction:** Read the gauge to see the current basin state and the two possible water levels.
- **Encounter:** None.

### C2 — The Three Basins
- **Purpose:** Teach tide routing.
- **Puzzle:** Turn a large wheel to direct water into one of three visible channels. Open the route by filling the shallow basin, then draining the side basin.
- **Clue:** A floor map shows the channels and the intended water level.
- **Failure handling:** The wheel can always be reset from the same platform.

### C3 — Saltglass Passage
- **Purpose:** First encounter and visual storytelling.
- **Encounter:** Drowned Drifter x2 and Reef Stalker x1.
- **Mechanic:** The Stalker marks a target before moving; Drifters announce a group pressure action.
- **Story object:** A saltglass panel depicts ships travelling between settlements before the Dusk.

### C4 — Sea Cave Storehouse (optional branch)
- **Purpose:** Optional elite and fixed reward.
- **Encounter:** Tideworn Herald elite with one Drowned Drifter.
- **Puzzle:** Open the storehouse by matching three tide symbols on the door to the same symbols on visible wall markers.
- **Reward:** Guaranteed Saltglass Alloy and a coastal equipment recipe.

### C5 — Lantern Mooring
- **Purpose:** Checkpoint.
- **Content:** A dry platform, rest point and a line of lanterns showing the way back.
- **Interaction:** Light the mooring lantern to save progress.
- **Story clue:** The lanterns once guided travellers to one another, not merely to safe harbour.

### C6 — The Tidal Lenses
- **Purpose:** Combine tide routing and observation.
- **Puzzle:** Set two basins to the heights shown in a wall relief, then rotate a lens to project a route symbol onto the far gate.
- **Encounter:** Barnacle Colossus x1 and Saltveil Siren x1.
- **Combat lesson:** The Siren announces a control effect; the Colossus prepares a slow heavy action. Players can interrupt one or defend against the other.

### C7 — Keeper of the Low Tide (mini-boss)
- **Arena:** A broad circular tide chamber with a central wheel and four shallow channels.
- **Mini-boss identity:** **Tideglass Sentinel**, a guardian of the observatory's water routes.
- **Phases:**
  1. Marks one channel before sending a visible water surge along it.
  2. Changes the basin height and exposes one of the four channel controls.
- **Counterplay:** Use the exposed control to redirect the surge, guard the marked hero, or focus the boss.
- **Fairness:** The water remains shallow and never causes instant defeat or forced character loss.

### C8 — The Shared Current
- **Purpose:** Story resolution.
- **Interaction:** Restore the Tide memory route and activate the coast return lift.
- **Story beat:** The Tide anchor once connected distant communities so help could travel between them. The Dusk made each reflection appear separate.
- **Guaranteed first-clear reward:** **Tidebound Compass** (Rare accessory), fixed XP, Soluk Akçe and Saltglass Alloy.
- **World state:** A permanent boat route connects the coast to the Underdeep river exit after the main story route has made it safe.

---

# Optional dungeon challenge — The Unwritten Knight's Trial
**Type:** Hidden optional challenge room, not one of the six main regional dungeons.  
**Access:** Secret entrance in Oathlands, discoverable through environmental clues. Once found, its location appears on the map. The challenge can be attempted early; difficulty is the barrier, not a story lock.  
**Encounter:** Unwritten Knight, a multi-phase mastery fight with clearly announced guard breaks and counter windows.  
**Reward:** Guaranteed Legendary weapon on first victory, as already specified in the secret boss design. No repeat farming for the unique reward.  
**Rules:** Not required for any main quest, regional dungeon, or story ending. It must remain possible to finish the main story without entering this trial.

# Optional archive challenge — Starless Archivist
**Type:** Hidden optional archive chamber connected thematically to The Underdeep.  
**Access:** Discovered by combining clues from archive records and coastal/underground exploration. Clues guide the player but are not mandatory key items. Once the entrance is found, it appears on the map.  
**Encounter:** Starless Archivist, a high-difficulty encounter built around readable memory echoes and turn-order changes.  
**Reward:** Guaranteed Legendary accessory on first victory. No repeat farming for the unique reward.  
**Rules:** Optional and independent of the main ending. No mandatory story key or main-dungeon route is placed behind this challenge.

---

# Dungeon quest and implementation data

Each dungeon should be represented by data rather than hard-coded dialogue branches wherever practical.

## Required data fields
- dungeon_id
- display_name
- region_id
- recommended_story_flag
- entrance_scene
- room_sequence
- optional_room_ids
- checkpoint_room_ids
- puzzle_ids
- encounter_ids
- miniboss_id
- completion_flag
- return_shortcut_flag
- fixed_first_clear_rewards
- unique_chest_flags
- journal_entries
- world_state_changes
- post_story_revisit_enabled

## Room data
Each room needs:
- room_id and scene reference
- entry and exit spawn points
- camera bounds
- enemy encounter trigger
- interactable object IDs
- puzzle state ID, if any
- checkpoint/save flag, if any
- return shortcut target, if any
- lighting/audio profile
- optional lore object IDs

## Puzzle data
- Puzzle instructions must be available in the journal after the first clue.
- State must save after successful completion.
- A reset control must be available where a puzzle changes multiple objects.
- Puzzle clues must use at least two channels (for example, symbol plus light, or subtitle plus visual pulse).
- No puzzle depends on colour perception alone, sound alone, or precise timing.
- No failure should consume a rare item or permanently close a route.

## Encounter data
- Every boss/miniboss telegraph needs an icon, target marker and short text label.
- Enemy intent must remain readable at phone resolution.
- Boss phase changes need a short, skippable transition.
- Victory rewards are granted once and recorded by a persistent clear flag.
- Returning to a completed dungeon must not duplicate unique equipment or story rewards.

## Production checklist

### Design completed in this document
- [x] Six regional main dungeons defined.
- [x] Eight room beats per dungeon, including optional branch and final chamber.
- [x] Six dungeon-specific puzzle mechanics defined.
- [x] Six named mini-boss concepts and their phase mechanics defined.
- [x] Fixed first-clear rewards defined.
- [x] Checkpoints, shortcuts, story reveals and world-state changes specified.
- [x] Optional super-boss challenge rooms kept separate from main progression.
- [x] Mobile readability, accessibility and save-state requirements specified.

### Still required before these are playable
- [ ] Build each room as a Godot scene and connect entrances/exits.
- [ ] Create modular environment art, props, lighting and VFX.
- [ ] Implement puzzle interaction scripts and persistent state.
- [ ] Implement mini-boss combat data, animations and telegraphs.
- [ ] Add dialogue, journal entries, subtitles and audio.
- [ ] Add chest and reward persistence.
- [ ] Connect dungeon completion flags to the main quest and world map.
- [ ] Test on target Android devices for performance, readability and save/load reliability.
