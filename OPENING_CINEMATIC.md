# Eternal Dusk — Opening Cinematic

## Purpose and runtime
- Target duration: 2 minutes 40 seconds to 3 minutes 10 seconds.
- Format: real-time in-engine cinematic using the game's environments, character models, lighting, camera rails, animation, and audio.
- Tone: quiet, mysterious, melancholic, then urgent. Avoid explaining the entire mythology in the opening.
- The cinematic introduces The Last Hearth, the failing beacon, and the first three playable heroes.
- It ends directly in player control; no long unskippable exposition.

## Visual and audio direction
- Aspect ratio: render for the active device screen; compose important subjects near the center-safe area for both landscape and possible crop variations.
- Camera movement: slow and deliberate during the opening; become more active only when the beacon fails.
- Color: warm amber in The Last Hearth, cold blue-grey beyond the walls, restrained black-violet in the Dusk.
- Sound: wind, distant settlement ambience, a low beacon hum, subtle bell resonance, then a brief near-silence when the Dusk arrives.
- Music: sparse original orchestral texture, gradually adding low strings and restrained percussion. Leave room for dialogue.
- Do not use graphic imagery. Convey danger through light, sound, expressions, and environmental changes.

## Scene 1 — The last light (00:00–00:25)
**Picture:** Black screen. A faint wind. One small bell rings.

Fade in on a wide aerial view of The Last Hearth at night. The settlement rests beneath dark hills. Warm windows form a small island of light. At its center, the old beacon rises above the rooftops.

The camera glides toward the beacon. Its light pulses steadily, then briefly falters.

**Narration — Lyra (quiet, reflective):**
“People say the beacon has never gone dark. Not once, since the first walls were raised.”

Cut to the beacon flame reflected in a rain-darkened stone.

**Lyra:**
“They say it keeps the night beyond our gates.”

## Scene 2 — A forgotten promise (00:25–00:55)
**Picture:** Inside a small archive room. Lyra studies a damaged page covered in six faded symbols. Most of the writing has worn away. A constellation charm at her collar gives a faint glimmer.

Kael stands by the doorway, watching the street through a narrow window. Soren sits on a table, turning a broken compass in his hand.

**Kael:**
“The beacon is weakening. The watch reports movement on the western road.”

**Soren:**
“Movement, or another story to keep the gates closed?”

Lyra turns the page toward them. Six symbols are visible: Oath, Root, Echo, Frost, Resonance, Tide.

**Lyra:**
“These marks appear in records from every region. The same warning, copied by people who never met.”

**Kael:**
“What warning?”

Lyra finds a final line, barely legible.

**Lyra:**
“‘When the six fall silent, the veil will open.’”

A low tremor passes through the room. The beacon hum outside drops in pitch.

## Scene 3 — The Dimming (00:55–01:35)
**Picture:** The camera moves outside into the main square. Lantern flames shrink. A dog stops barking. Snow-like ash drifts upward instead of down. The settlement's ambient sound fades until footsteps and breathing are almost all that remain.

The beacon flickers. Its light sweeps across the rooftops, but the next pulse is weaker.

A distant watch bell rings once, then cuts off.

A resident in the square looks at a familiar doorway, confused.

**Resident:**
“Was… was this always our street?”

Kael steps forward and signals the others to stay close.

**Kael:**
“Everyone inside. Now.”

At the western gate, silhouettes move through the mist. Do not show a full monster reveal yet. Show only a shield edge, a slow step, and a faint mark glowing on old armor.

**Soren (quietly):**
“Those aren't patrol colors.”

## Scene 4 — The first stand (01:35–02:20)
**Picture:** The three heroes take position in the square. The camera introduces them with brief, grounded character shots:
- Kael raises his guard; the fractured-circle insignia on his mantle catches the beacon's last light.
- Lyra opens her hand; a small arcane pattern forms above her archive charm.
- Soren draws one blade and checks the broken compass before putting it away.

A small group of Oathless Sentries emerges from the mist. Their movements are deliberate, almost as if following an old command.

**Kael:**
“Hold the square. We find out what happened at the watchpost.”

**Lyra:**
“And the page?”

She looks down. The six symbols have begun to glow faintly.

**Soren:**
“Bring it. If the world is ending, I'd rather know why.”

A sentry advances. The camera pushes toward the heroes, then cuts to a clear, readable battle formation.

## Scene 5 — Control passes to the player (02:20–02:55)
**Picture:** Freeze the camera briefly on the three-hero formation. The battle interface fades in cleanly.

**On-screen objective:** **Defend The Last Hearth**

**Tutorial prompts:**
1. Select a hero.
2. Choose an action.
3. Watch enemy intent before committing.

The first battle is a short tutorial encounter against a small group of Oathless Sentries. Keep enemy intent readable and the encounter forgiving.

After victory, the camera returns to the square. The beacon gives one weak pulse, then steadies at a much dimmer level.

Lyra looks toward the western road.

**Lyra:**
“The Broken Watch. If the old records are right, the answer begins there.”

**Quest title:** **A Beacon Goes Dark**

Player control is fully restored. The player can explore the square, speak to nearby residents, and prepare the party before leaving for the Broken Watch.

## Direction and production notes
- Use existing planned character designs: Kael, Lyra, and Soren. Do not introduce Eira, Dain, or Nym in the opening cinematic.
- Keep the six anchor symbols visually consistent with the later region story arcs.
- The opening should hint at the Hollow Quiet without naming or explaining it.
- Do not reveal the Duskbound Sovereign in the opening.
- The first enemies are Oathless Sentries; Oath-Eater remains a later regional boss encounter.
- The cinematic should be skippable. On replay, offer a “Skip” prompt after the first establishing shot.
- Dialogue subtitles must be enabled by default, with adjustable size and background contrast.
- Camera cuts must avoid rapid flashing, extreme shake, and tiny text so the sequence remains comfortable on mobile.
- If a cinematic animation or camera shot is not ready, use a simple in-engine camera move and character idle animation rather than a placeholder video.

## Transition into the first mission
The first playable objective is to leave The Last Hearth and investigate the Broken Watch. The first mission should introduce exploration, one optional side path, a readable standard encounter, and the first damaged record about the six anchors. It must not reveal the full truth behind the Dusk Accord yet.

## Implementation status
This is a complete opening cinematic script and staging plan. It is not yet a rendered video or an implemented Godot cutscene. Camera animation, character animation, voice acting, subtitles, sound, and gameplay handoff still need to be implemented and tested in-engine.
