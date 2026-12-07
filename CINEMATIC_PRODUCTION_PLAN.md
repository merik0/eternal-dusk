# Eternal Dusk — Cinematic Production Plan
## Mid-game story scenes, companion moments, finale and in-engine staging

> **Status:** Production-ready narrative and staging specification. These are not rendered videos or completed Godot cutscenes. Camera animation, character rigs, facial animation, VFX, audio, subtitles and scene triggers still need implementation and testing.

## 1. Direction rules

- All cinematics are real-time in-engine sequences using the actual game world and character models.
- Keep the visual language consistent with `OPENING_CINEMATIC.md`: warm amber at The Last Hearth, cold blue-grey in exposed regions, restrained black-violet for the Dusk.
- The player may skip every cinematic. Important information must also be available in the quest journal or archive.
- Dialogue subtitles are on by default, with adjustable size and background contrast. Speaker names remain visible.
- Do not rely on facial close-ups that the current character models cannot support. Use silhouette, posture, hands, props and camera framing until facial rigs exist.
- No rapid flashing, extreme camera shake, graphic imagery or prolonged unskippable exposition.
- On mobile, keep the speaking character and important prop inside the central safe area.
- Use short shots and deliberate camera movement. A cinematic should not become a substitute for playable exploration.
- A companion who is not in the active three-hero party may still appear in a story cinematic when the story requires it. Party selection must not break story continuity.
- If a shot is not ready, use a simple camera move and character idle pose. Never substitute a random unrelated video.

## 2. Cinematic inventory and target lengths

| ID | Sequence | Trigger | Target |
|---|---|---|---:|
| C01 | A Beacon Goes Dark | Opening quest 01 | Existing opening script: 2:40–3:10 |
| C02 | The Six Marks Remember | Quest 09, Six Marks, One Light | 1:45 |
| C03 | The Road to Eclipse | Quest 10 | 1:20 |
| C04 | The Last Keeper | Enter Eclipse Throne | 2:10 |
| C05 | Beyond the Veil | Final boss phase transition | 0:45 |
| C06 | A Living Dawn | Final victory | 2:30 |
| C07 | The Hearth Afterward | Post-credits return | 1:00 |
| C08 | Companion memory scenes | Companion quest milestones | 0:35–1:00 each |

C01 remains authored in `OPENING_CINEMATIC.md`. This document adds the later sequences and production requirements.

---

# C02 — The Six Marks Remember
**Trigger:** Main quest 09, after all six regional Anchor-Marks have been recovered and the party returns to The Last Hearth.  
**Location:** The Last Hearth beacon chamber.  
**Cast:** Kael, Lyra, Soren, Eira, Dain, Nym.  
**Target duration:** 1 minute 45 seconds.  
**Purpose:** Reunite all six heroes, connect each regional story to the central mystery, and reveal that the anchors are meant to be renewed by living communities.

### Shot 1 — The gathering (00:00–00:18)
**Camera:** Wide shot from behind the beacon mechanism. The six heroes enter the chamber from different doorways. The camera slowly moves toward the circular floor pattern.

**Audio:** Familiar beacon hum from the opening, now layered with six distinct soft tones.

**Soren:** “Six roads. Six marks. And somehow, they all lead back here.”

**Dain:** “The mechanism was built for a gathering. Not for one keeper.”

### Shot 2 — The marks answer (00:18–00:42)
**Camera:** Medium shots of each hero placing their Anchor-Mark into a visible recess. Each symbol lights in sequence. Avoid a rapid montage; hold each mark long enough to read.

**Lyra:** “Oath was a promise. Root was memory. Echo was a voice carried forward.”

**Eira:** “Frost held possibilities. It was never meant to choose one future.”

**Dain:** “Resonance joined what no single person could carry.”

**Nym:** “And Tide kept the paths between them open.”

### Shot 3 — The incomplete circle (00:42–01:12)
**Camera:** Overhead view. Six marks illuminate a ring, but the centre remains dark. A projection of the old guardians appears around the circle. One silhouette stands apart, facing the veil.

**Kael:** “They built this together. Why was one left behind?”

**Lyra:** “The records don't say. They stop just before the final vow.”

**Nym:** “Someone removed the last page. It wasn't lost.”

### Shot 4 — A road appears (01:12–01:45)
**Camera:** The beacon's light travels across the floor and forms a distant doorway shape. Cut to the six heroes looking toward it. The map table updates with a new route.

**Soren:** “I can find a road through that.”

**Eira:** “Not what waits at the end.”

**Kael:** “Then we'll meet it together.”

**On-screen title:** SIX MARKS, ONE LIGHT

**Gameplay handoff:** Restore player control in the beacon chamber. The Eclipse route is now visible on the world map. The player may talk to companions and prepare before departing.

---

# C03 — The Road to Eclipse
**Trigger:** Main quest 10, after the player activates the route and confirms departure.  
**Location:** The threshold road between the known world and the sealed realm.  
**Cast:** Active party plus all companions in a short group establishing shot.  
**Target duration:** 1 minute 20 seconds.  
**Purpose:** Make the final journey feel earned without revealing the final keeper's full history too early.

### Shot 1 — The last camp (00:00–00:20)
**Camera:** Static wide shot at a small camp. The six heroes are present in the background preparing supplies. The active trio is foregrounded.

**Dain:** “The old network was never meant to run without people maintaining it.”

**Nym:** “And someone has been maintaining it alone.”

**Lyra:** “For longer than any record can explain.”

### Shot 2 — The threshold (00:20–00:48)
**Camera:** Rear tracking shot as the party walks toward a monumental arch. Beyond it, the sky is still and the horizon appears folded. Keep the effect subtle and readable.

**Eira:** “I can't see what comes after this point.”

**Soren:** “For once, that's probably a good thing.”

**Kael:** “We don't need to know every step. Just the next one.”

### Shot 3 — The choice to continue (00:48–01:20)
**Camera:** Slow push toward the arch as the six Anchor-Marks glow. The route opens without an explosion or sudden flash.

**Lyra:** “Whatever we find, the truth comes back with us.”

**Gameplay handoff:** Control returns just before the first Eclipse approach area. The player can retreat to prepare until the final encounter is deliberately started.

---

# C04 — The Last Keeper
**Trigger:** The player enters the Duskbound Sovereign's audience chamber after completing the Eclipse approach.  
**Location:** Eclipse Throne.  
**Cast:** Six heroes; Duskbound Sovereign.  
**Target duration:** 2 minutes 10 seconds.  
**Purpose:** Reveal the Sovereign's motive as tragic preservation, not simple destruction, while keeping the Hollow Quiet distinct from the keeper.

### Shot 1 — The still throne (00:00–00:25)
**Camera:** Wide symmetrical shot. The throne chamber is silent. The Sovereign stands beside the throne, not seated. Six dim symbols are embedded in the floor.

**Sovereign:** “You brought them back.”

**Kael:** “They belong to the people who kept them alive.”

### Shot 2 — The old record (00:25–00:58)
**Camera:** Slow orbit around a floating memory projection. Show the seven original figures only as restrained silhouettes. The six guardians pass their marks into the circle. The final keeper remains as the veil closes.

**Sovereign:** “They left. The world moved on. I stayed.”

**Lyra:** “You were meant to be relieved.”

**Sovereign:** “There was no one left to take the watch.”

### Shot 3 — The frozen promise (00:58–01:32)
**Camera:** Close framing on the Sovereign's hand hovering above a memory projection of a small settlement. The image remains peaceful but motionless.

**Sovereign:** “I kept every name I could. Every voice. If nothing changed, nothing else would be lost.”

**Nym:** “You kept their reflections. Not their lives.”

**Dain:** “A burden that never passes to another person becomes a prison.”

### Shot 4 — The refusal (01:32–02:10)
**Camera:** The six heroes form a line. No hero speaks for the entire group; each has a brief reaction shot.

**Kael:** “We won't let the world become a memory.”

**Sovereign:** “Then you will lose things.”

**Lyra:** “Yes. But we will remember honestly.”

The Sovereign raises a hand. The six floor symbols dim, and the battle arena forms.

**On-screen title:** THE LAST KEEPER

**Gameplay handoff:** Start the final boss battle. Show the boss name and first-phase tutorial hint. Do not make the player repeat the cinematic on retry; a short optional recap is available from the journal.

---

# C05 — Beyond the Veil
**Trigger:** Final boss transitions from phase two to phase three for the first time in a run.  
**Target duration:** 45 seconds.  
**Purpose:** Reveal the Hollow Quiet as the force beyond the veil without turning the scene into a graphic or confusing spectacle.

### Shot 1 — The broken pattern (00:00–00:15)
**Camera:** The six marks around the arena lose synchronization. The Sovereign steps back. The background sound narrows to a low pulse.

**Sovereign:** “I can no longer hold it.”

### Shot 2 — The presence (00:15–00:30)
**Camera:** The veil behind the throne opens as a deep, quiet absence. Do not show a detailed humanoid monster reveal. Show distant stars and fragments of memory losing their outlines.

**Lyra:** “The Hollow Quiet…”

**Eira:** “It isn't a future. It's what remains when every path is erased.”

### Shot 3 — The answer (00:30–00:45)
**Camera:** The six Anchor-Marks reappear around the party, each one steadying a section of the arena.

**Kael:** “Then we give the world its paths back.”

**Gameplay handoff:** Phase three begins. The player's goal is to break the visible veil links and complete the established final combat pattern. All mechanics must be telegraphed; the cutscene itself does not inflict damage.

---

# C06 — A Living Dawn
**Trigger:** First victory over the Duskbound Sovereign and completion of the final battle.  
**Location:** Eclipse Throne, then The Last Hearth.  
**Cast:** Six heroes and the released keeper.  
**Target duration:** 2 minutes 30 seconds.  
**Purpose:** Resolve the main story with hope while acknowledging that not every loss can be undone.

### Shot 1 — The silence after battle (00:00–00:25)
**Camera:** Wide shot. The arena is quiet. The veil closes gradually. The Sovereign is no longer surrounded by the six corrupted marks.

**Sovereign:** “I thought… if I remembered everything, nothing would truly be gone.”

**Lyra:** “Remembering matters. But it cannot make time stand still.”

### Shot 2 — The marks are shared (00:25–01:00)
**Camera:** Each hero approaches one section of the circle. Their marks glow, then project outward toward distant settlements. Show small visual glimpses of people in the six regions noticing the returning light.

**Dain:** “The network is responding.”

**Nym:** “Not to one keeper. To all of them.”

**Eira:** “The future is moving again.”

### Shot 3 — The keeper is released (01:00–01:35)
**Camera:** Medium shot of the Sovereign lowering their hand. The old armour's dark glow fades. Keep the character's design consistent; do not suddenly transform them into an unrelated person.

**Sovereign:** “I don't remember my name.”

**Kael:** “Then you don't have to carry it alone.”

The Sovereign walks with the group toward the exit. No instant restoration of every lost memory is shown.

### Shot 4 — The beacon (01:35–02:10)
**Camera:** Match the opening cinematic's original aerial view of The Last Hearth. This time the beacon's light is steady and travels outward along six visible routes.

**Soren:** “It doesn't look like a wall anymore.”

**Lyra:** “It never should have been one.”

### Shot 5 — The living dawn (02:10–02:30)
**Camera:** The six heroes stand in the square as residents gather. Hold on the beacon, then fade to the title.

**On-screen title:** A LIVING DAWN

**Credits transition:** Begin the credits over a quiet view of the six regions. Music resolves the opening theme with a warmer arrangement.

---

# C07 — The Hearth Afterward
**Trigger:** After credits, when the player returns to The Last Hearth.  
**Target duration:** 1 minute.  
**Purpose:** Establish post-game free exploration and show that the world has changed without implying that every problem has vanished.

### Shot 1 — A changed square (00:00–00:25)
**Camera:** Slow daytime view of the square. NPCs from different regions are visible exchanging goods and stories. The beacon remains lit.

**Resident:** “The roads are open again.”

**Another resident:** “Not every road. But more than yesterday.”

### Shot 2 — The companions (00:25–00:45)
**Camera:** The six heroes gather near the map table.

**Dain:** “There are still records to restore.”

**Nym:** “And places that were hidden for a reason.”

**Soren:** “Good. I was getting tired of standing still.”

### Shot 3 — Player control (00:45–01:00)
**Camera:** Pull back to normal gameplay camera. The world map opens with post-game icons for companion quests, optional super-boss clues and remaining exploration.

**On-screen objective:** THE WORLD REMAINS

**Gameplay handoff:** Full post-game control. Main story is complete; optional content remains available.

---

# C08 — Companion memory scenes

These are short in-engine scenes attached to companion quest milestones. They must not be required for the main story ending, but they deepen each hero's arc. Each scene can use the active party or a fixed story staging group; party selection never changes the result.

## Kael — A Promise Rewritten
**Location:** Oathlands memorial wall.  
**Target:** 45 seconds.  
**Visual:** Kael removes an old insignia from a damaged shield and places it beside a new community marker.

**Kael:** “I thought keeping the oath meant never changing it.”

**Lyra:** “And now?”

**Kael:** “Now I know who it was for.”

## Lyra — The Honest Archive
**Location:** Gloamspire archive.  
**Target:** 50 seconds.  
**Visual:** Lyra places the original and altered records side by side, then opens the archive doors to the public.

**Lyra:** “Some truths hurt.”

**Nym:** “Hiding them gives the hurt more time.”

**Lyra:** “Then the record stays open.”

## Soren — No Map for This
**Location:** Verdant Reach overlook.  
**Target:** 40 seconds.  
**Visual:** Soren folds his old map and follows the companions along a newly opened path.

**Soren:** “I used to mark every exit.”

**Kael:** “And now?”

**Soren:** “Now I know who I'd turn back for.”

## Eira — A Future with Room
**Location:** Palecrag observatory.  
**Target:** 45 seconds.  
**Visual:** Eira closes the lens shutters and watches the real sunrise rather than a projection.

**Eira:** “I don't need to see every ending.”

**Dain:** “What do you need?”

**Eira:** “A reason to meet the next day.”

## Dain — Shared Weight
**Location:** Underdeep lift platform.  
**Target:** 50 seconds.  
**Visual:** Dain lets two other expedition members help secure a heavy mechanism.

**Dain:** “I thought asking for help meant I had failed.”

**Soren:** “Looks like the lift disagrees.”

**Dain:** “It usually does.”

## Nym — Names Returned
**Location:** Veil-Tide Coast record wall.  
**Target:** 55 seconds.  
**Visual:** Nym adds recovered names to a public memorial and leaves space for names still unknown.

**Nym:** “I kept these records because I was afraid of what people would do with them.”

**Lyra:** “And now?”

**Nym:** “Now they can decide what remembering means.”

---

## 3. Godot implementation blueprint

### Recommended scene structure
- `scenes/cinematics/` — cinematic scene roots and timeline scenes.
- `scenes/cinematics/sets/` — reusable staging areas or set variants.
- `scripts/cinematics/cinematic_controller.gd` — play, skip, pause, finish and gameplay handoff.
- `scripts/cinematics/cinematic_timeline.gd` — ordered shot and dialogue events.
- `scripts/cinematics/cinematic_trigger.gd` — quest flag and one-time playback checks.
- `resources/cinematics/` — dialogue, subtitle and shot data resources.
- `assets/audio/music/cinematics/` — original score stems.
- `assets/audio/foley/cinematics/` — footsteps, props and environmental cues.

### Required controller behavior
1. Check whether the cinematic has already been completed.
2. Save the player's current control state and camera state.
3. Disable gameplay input without disabling the pause/skip control.
4. Play camera shots and dialogue in deterministic order.
5. Keep subtitle timing linked to dialogue events.
6. Allow skip after a brief opening beat; never skip the required quest-state update.
7. On completion or skip, set the completion flag exactly once.
8. Restore gameplay camera, input and audio state.
9. Trigger the next objective only after the handoff is complete.
10. Handle app pause/resume and scene changes without duplicating rewards or quest progress.

### Suggested persistent flags
- `cinematic_opening_seen`
- `cinematic_six_marks_seen`
- `cinematic_road_to_eclipse_seen`
- `cinematic_last_keeper_seen`
- `cinematic_beyond_veil_seen`
- `cinematic_living_dawn_seen`
- `cinematic_hearth_afterward_seen`
- `companion_kael_scene_seen`
- `companion_lyra_scene_seen`
- `companion_soren_scene_seen`
- `companion_eira_scene_seen`
- `companion_dain_scene_seen`
- `companion_nym_scene_seen`

### Subtitle and accessibility requirements
- Subtitle text must be readable on a small phone screen.
- Offer text size and background opacity settings.
- Do not communicate a required clue using audio alone.
- Offer skip and replay from the archive after a scene has been seen.
- Keep speaker identification visible.
- Avoid rapid flashes, prolonged camera shake and forced camera motion.

### Asset requirements
- Six hero rigs with stable idle, walk, turn, gesture and simple prop interaction animations.
- Sovereign rig with restrained gesture and phase-transition animations.
- Reusable camera rails and camera target markers.
- Beacon, six Anchor-Mark props, memory projection effects and veil effect.
- Ambient sound beds and original music cues.
- Subtitle localization data and speaker metadata.

## 4. Production checklist

### Narrative and staging
- [x] Opening cinematic exists in `OPENING_CINEMATIC.md`.
- [x] Six Marks reunion scene scripted.
- [x] Final journey scene scripted.
- [x] Duskbound Sovereign reveal scripted.
- [x] Final phase transition scripted.
- [x] Main ending and post-credits scene scripted.
- [x] Six companion memory scenes scripted.
- [x] Gameplay handoffs and skip rules defined.

### Still required in Godot
- [ ] Create cinematic controller and timeline resources.
- [ ] Build camera rails and shot markers.
- [ ] Stage all scenes using actual character rigs and props.
- [ ] Implement dialogue/subtitle playback and localization.
- [ ] Create or integrate licensed/original animations, VFX and audio.
- [ ] Connect each cinematic to main quest and companion quest flags.
- [ ] Test skip, replay, pause/resume, save/load and scene transitions.
- [ ] Test subtitle readability and performance on target Android devices.

## 5. Continuity guardrails

- The Duskbound Sovereign is the last keeper, not the Hollow Quiet itself.
- The Hollow Quiet is the force beyond the veil; its reveal remains restrained until C05.
- The six regional guardians are corrupted custodians or remnants of the anchor system, not unrelated villains.
- The six heroes contribute to the story even when not selected in the active battle trio.
- The two optional super-bosses remain optional and do not appear as prerequisites in these cinematics.
- The main story remains beatable without Legendary equipment.
- The ending renews the pact through living communities; it does not magically restore every lost person or memory.
