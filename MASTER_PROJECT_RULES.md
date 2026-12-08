# ETERNAL DUSK — MASTER PROJECT RULES & NEW-CHAT HANDOFF

> **READ THIS FIRST IN EVERY NEW CHAT.** This is the canonical project handoff and AI instruction file. Read it before proposing, editing, generating, or implementing anything. The user is building a **mobile phone game**, not a PC-first game.
>
> Last consolidated: 2026-12-08.

## 1. Non-negotiable instructions for every AI assistant

1. **Do not redesign the game independently.** Do not invent, rename, remove, replace, rebalance, or add core mechanics, characters, currencies, regions, bosses, story events, equipment systems, platform targets, or progression rules without asking the user and receiving explicit approval.
2. **Do not treat an idea as approved just because it sounds useful.** Suggestions must be clearly labelled “PROPOSAL — NOT APPROVED”. Wait for the user's approval before incorporating them into canon or code.
3. **The repository is the source of truth.** Read this file, README.md, and the relevant canonical design documents before continuing. If an old chat summary, assistant-generated recap, or memory conflicts with repository documents, follow the repository and flag the conflict to the user rather than silently choosing.
4. **Preserve existing decisions and code.** Inspect current files before editing. Make small, focused changes. Do not replace whole systems or files unnecessarily. Do not remove existing mechanics while implementing a new feature.
5. **Never claim work that was not done.** Separate: (a) designed/documented, (b) coded, (c) imported asset, (d) automated check passed, and (e) tested on a real Android device. These are different statuses. A successful CI check is not proof of full gameplay or phone testing.
6. **Do not invent GitHub files, commits, tests, links, asset integrations, or results.** Verify them in the repository/tool result first. If access fails, say so.
7. **Do not silently change numerical targets.** Any number in the canonical documents (hero count, party size, level cap, currencies, item counts, quest counts, regions, bosses, etc.) is fixed unless the user explicitly approves a change.
8. **Keep the game original.** Expedition 33 is an inspiration reference for selected presentation/atmosphere/combat feel only. Do not copy its characters, story, setting, art, dialogue, assets, or proprietary content.
9. **Keep all project work mobile-first.** Every control, UI, camera, encounter, VFX, texture, scene, loading transition, and performance decision must be designed and tested for Android phones. Do not turn it into a PC-first project. Do not assume landscape/portrait until the project decision is verified.
10. **Ask only when a genuine decision is missing.** Do not ask the user to repeat rules already recorded here. When uncertain, preserve the current design and ask one concise question before making a consequential change.

## 2. Project identity and platform

- Project title: **Eternal Dusk**.
- Genre: original dark-fantasy 3D RPG.
- Engine: **Godot 4**.
- Target: **Android / mobile-first phone game**.
- Initial renderer baseline: **GL Compatibility**.
- Combat design: turn-based tactical combat.
- World design: connected substantial regions, not one enormous seamless open world.
- Mobile requirements: touch controls, readable small-screen UI, scalable layouts, limited simultaneous objects/enemies, efficient assets, memory/performance budgets, save/resume reliability, and actual Android device testing.
- Screen orientation is not declared fixed here. Do not decide it without approval/testing.

## Approved visual direction — confirmed 2026-12-08

The user approved the first reference image as the visual target and described the desired presentation as **Expedition 33-like**. Treat this as a high-level mood and presentation reference only, not a request to reproduce that game's protected content.

- Target: cinematic, atmospheric, semi-stylized high-quality 3D dark fantasy.
- Priorities: expressive but original character designs, detailed believable materials, strong silhouettes, layered lighting, atmospheric depth/fog, dramatic but readable combat framing, polished environmental composition, and clear mobile UI.
- Keep the established Eternal Dusk identity, six original heroes, six canonical regions, story, bosses, combat rules and progression.
- Do not copy Expedition 33 characters, creatures, costumes, environments, story, dialogue, UI, assets, animations or distinctive designs.
- Build an original visual identity using the existing CHARACTER_ROSTER.md, ENVIRONMENT_ASSET_PLAN.md and UI_ASSET_PLAN.md as the source of truth.
- This is an approved visual target, not a claim that these graphics or assets have already been produced or integrated.
- Optimize every visual decision for Android performance and small-screen readability. Preserve the project's existing renderer/platform decisions.

## 3. Fixed roster and party rules

There are **exactly six playable main heroes**:
1. Kael Veyr — The Oathbound: defensive vanguard, protection, guarding, counterattacks.
2. Lyra Venn — The Star Archivist: arcane support, recovery, team enhancements, resource manipulation.
3. Soren Ashfall — The Dusk Wanderer: agile striker, evasion, disruption.
4. Eira Solenne — The Frostbound Seer: control, slows, enemy-turn manipulation.
5. Dain Orvek — The Ironwild: heavy breaker, stagger pressure, area impact, risk/reward.
6. Nym Aurel — The Veilkeeper: tactical trickster, decoys, marks, combo setup.

**Battle party = exactly three active heroes selected from the six.** The other roster members are inactive for that encounter and can be swapped at camp/party management. Do not change six or three.

### Recruitment plan
- Kael, Lyra, Soren: available from the opening.
- Eira: joins after the second major region's main quest.
- Dain: meet him and complete his introduction mission, then recruit for **8,000 Soluk Akçe**.
- Nym: find the hidden archive and complete Nym's companion quest in a later region.
- All six are obtainable through normal gameplay. No hero is paid-only or permanently missable. Optional recruitment quests remain available after the main story.
- The 8,000 Soluk Akçe cost is an initial balancing target to be tuned only after playtesting, not an invitation to change the unlock model.

Do not replace the hero names, roles, recruitment conditions, or six-hero/three-active structure.

## 4. World, hub and regions

- The central hub is **The Last Hearth**.
- The world consists of six major connected regions:
  1. Oathlands — settlement outskirts; first exploration region; main boss Oath-Eater.
  2. Verdant Reach — ancient forest; main boss Verdant Matriarch.
  3. Gloamspire — dark castle; main boss Hollow Castellan.
  4. Palecrag — snowy mountains; main boss Pale Avalanche.
  5. The Underdeep — underground world; main boss Buried Choir.
  6. Veil-Tide Coast — forgotten coast; main boss Veil-Tide Sovereign.
- Use the exact canonical region, route, landmark and boss details in WORLD_MAP_AND_REGIONS.md and ENEMIES_AND_BOSSES.md. Do not invent replacement region names or a new map structure.
- Region connections allow backtracking. Opened routes stay open. Fast travel only reveals/displays discovered waypoints; it must not reveal undiscovered secrets.
- The Last Hearth contains party preparation, equipment/build management, companion interactions, services, training, quest board, world map of known routes, rest and fast travel.

## 5. Story and quest structure

- The story connects all six regions and six marks: **Oath, Root, Echo, Frost, Resonance, Tide**.
- Main story has **12 missions**, in the exact order and with titles/outcomes in MAIN_QUEST_SCRIPT.md:
  01 A Beacon Goes Dark
  02 The Broken Watch
  03 Names in the Dust
  04 Where Roots Remember
  05 The Blackglass Record
  06 A Future Unwritten
  07 Beneath the Resonance
  08 The Drowned Testament
  09 Six Marks, One Light
  10 The Road to Eclipse
  11 The Last Keeper
  12 A Living Dawn
- Main final boss: **Duskbound Sovereign**. Preserve the story's actual reveal and finale in the canonical story documents; do not add a different final boss or change the ending.
- Main story completion is not required to explore the world, attempt optional content, or find the two secret super-bosses.
- There are **18 regional side-quest chains** and **six companion personal quest arcs**, as specified in SIDE_QUESTS_AND_NPCS.md.
- Side quests are optional and do not block the main ending. No hero becomes permanently missable because a side quest was skipped.
- There are **six regional dungeons**, specified in DUNGEON_DESIGN.md. Each has a main route, optional branch, checkpoint, shortcut, puzzle/trial, mini-boss and guaranteed first-clear reward as documented.
- The book-form narrative is STORYBOOK_NARRATIVE.md. Cinematic scripts/plans are OPENING_CINEMATIC.md and CINEMATIC_PRODUCTION_PLAN.md.
- These are design documents until implemented in Godot. Never claim all 12 missions, all side quests, dungeons, or cinematics are already playable unless verified.

## 6. Boss and enemy rules

- Six regional main bosses: Oath-Eater, Verdant Matriarch, Hollow Castellan, Pale Avalanche, Buried Choir, Veil-Tide Sovereign.
- Main story final boss: Duskbound Sovereign.
- Exactly **two optional secret super-bosses** are defined in SECRET_BOSS_DISCOVERY.md. Keep their canonical names, discovery clues, locations and rewards from that file; do not rename them or invent extra super-bosses.
- Secret bosses can be discovered/attempted without completing the main story. Their challenge is intentionally very high; they are optional and not required to finish the campaign.
- Enemy families: Wanderers, Hunters, Wardens, Channelers, Disruptors and Elite variants.
- Encounter target: usually 2–4 enemies; elite encounter: one elite plus no more than two supporting enemies. Keep phone-screen readability.
- Use the detailed enemy counts, regional rosters and boss mechanics in ENEMIES_AND_BOSSES.md. Do not invent or report a total enemy count unless that document explicitly confirms it.
- Bosses are tied to the story and their region's lore; do not turn them into unrelated random monsters.

## 7. Economy — exactly three currencies

There are **three currencies only**:
1. **Soluk Akçe** — common currency. Earned from battles, exploration caches, side quests, selling unwanted gear and story rewards. Used for ordinary shop gear, basic consumables, camp services and ordinary upgrades. Never required to unlock a main hero except Dain's explicitly documented 8,000 price after his introduction mission.
2. **Yankı Kristali** — rare upgrade material. Earned from elite encounters, dungeon chests, major quests, optional bosses and first-time region discoveries. Used for named/rare equipment upgrades, relic improvement and advanced accessory crafting.
3. **Kadim Mühür** — special milestone token. Earned from major story milestones, region finales and selected character quests. Used for additional relic slots, special training trials and selected late-game camp upgrades.

Rules:
- No fourth currency unless the user explicitly approves.
- XP and Yetenek Puanı are progression, not currencies.
- No paid-only heroes, loot boxes, energy timers, pay-to-win stats, paid XP or paid skill points.
- No random paid purchases. Show upgrade costs before spending.
- Earnable progression; keep rewards fair and visible.

## 8. Shared progression, XP, skills and builds

- Initial level cap: **60**.
- One **shared Hero Level** for the entire roster. No separate character levels. Every recruited/future hero automatically matches the shared level.
- XP is earned from combat, quests, exploration milestones and boss victories. XP is never spent or bought.
- The active trio's XP advances the shared level. Do not add individual hero XP grind or reserve-hero XP penalties.
- Every level gives modest core-stat growth (exact curve awaits implementation/balance).
- Levels **2, 4, 6 ... 60** grant one shared Skill Point: **30 total by level 60**.
- Milestones at levels 10, 20, 30, 40, 50, 60 grant the documented mastery reward/build modifier choice.
- Major character quests may grant a limited number of extra Skill Points as documented.
- Every hero has three distinct skill branches: **Core**, **Technique**, **Synergy**.
- Each hero has **three saved build/loadout presets**. Loadouts save skills, equipment and relics. Change outside battle at camp/preparation points; never during battle.
- Respec: first respec free; later respec costs a modest Soluk Akçe fee; late-game camp upgrade can make it free.
- Hero-specific Ustalık is earned by using that hero, including support/defensive actions. It unlocks alternate modifiers, passive choices and cosmetic titles, not overwhelming raw stats.
- Do not add a separate build currency or change the shared-level rule.

## 9. Equipment and relics

Each hero has exactly **four ordinary equipment slots**:
1. Weapon
2. Armor
3. Accessory I
4. Accessory II

Full-game content targets (not claims of completed implementation):
- **36 unique weapons**
- **24 armor pieces**
- **48 accessories**
- **18 relics** in a separate shared relic system
- Planned item-design total: 126 including relics. These are design targets; do not report as imported/implemented content.

Equipment rarity has exactly five tiers:
- Common
- Uncommon
- Rare
- Epic
- Legendary

Legendary gear is intentionally difficult to obtain and tied to documented optional super-bosses, hidden quests or endgame trials. Main story completion does not require Legendary gear. Do not make Legendary items common random drops.
Relics are separate from the four ordinary slots, not a fifth ordinary equipment slot. Relic capacity is earned through story milestones; Kadim Mühür supports selected relic/camp progression unlocks.
Use PROGRESSION_AND_EQUIPMENT.md and EQUIPMENT_REWARDS.md for precise item details, rarity distribution, compatibility, rewards and upgrade rules. Never invent an extra slot, weapon count, armor count, accessory count, rarity tier or equipment family.

## 10. Combat design

- Turn-based tactical combat; exactly three active heroes.
- Readable enemy intent cues.
- Guard/defense, counters, skills, target selection, status effects and support.
- Six hero elements and enemy elemental weaknesses are part of the current prototype direction; use the actual code/design definitions rather than inventing a new element chart.
- Break/Stagger gauge and Ultimate charge/abilities.
- Enemy roles include Hunter, Channeler and Warden; Disruptors are also a planned family.
- Ally shields, dynamic target selection, interruptible charged area spells and boss phases are documented/current prototype mechanics.
- Oath-Eater has a two-phase combat prototype.
- Keep battle UI readable and touch-friendly. Do not increase on-screen enemy count beyond the mobile encounter rules.
- Inspect scenes/scripts before changing mechanics. The current combat prototype is not proof that the whole combat system is complete or balanced.

## 11. Art, asset sources and licensing

- Use the exact candidate asset URLs and license notes in ASSET_SOURCES.md first.
- Also consult CHARACTER_ASSET_PLAN.md, ENVIRONMENT_ASSET_PLAN.md and UI_ASSET_PLAN.md before proposing any new source.
- In every new chat, inspect the repository's source list and the relevant publisher pages; do not skip the existing shortlist or substitute unrelated sources. Search externally only to fill a specific gap or replace a candidate that fails a documented quality/compatibility check.
- Record every newly researched source, exact URL, license caveat, intended role and candidate/import status in ASSET_SOURCES.md so the next chat can continue from the repository.
- Candidate sources are not integrated assets. Never claim an asset is imported until the files exist in the repository and have been inspected.
- At download/import time verify the exact pack's license, formats, rig, textures, attribution and mobile suitability. Keep license files/attribution with the project.
- Prefer ready-made, high-quality assets, glTF/GLB where available, optimized textures, reusable modular environments and original project-specific visual direction.
- Godot official documentation: https://docs.godotengine.org/en/stable/
- Asset libraries already listed include Quaternius, Poly Haven and ambientCG; their exact candidate status and license caveats live in ASSET_SOURCES.md. Do not assume all assets from a publisher share one license.
- Treat every new source as **PROPOSAL — NOT APPROVED** until the user approves the asset-import scope. Do not download/import assets before approval.
- Do not download or use copyrighted game assets, ripped models, proprietary character likenesses, or unlicensed audio.

## 12. Mobile quality requirements

Every feature must be planned for Android phones:
- Touch-first controls and interactions; provide equivalent functionality for any keyboard test controls.
- Large readable buttons, text, prompts and combat indicators.
- Responsive layouts for supported phone aspect ratios.
- Efficient meshes, materials, texture sizes, animation counts, lights, shadows and VFX.
- Region streaming/loading boundaries and reliable state persistence.
- Adjustable quality settings where practical.
- No forced precision platforming, long unskippable traversal or random loss of player control.
- Subtitles are sufficient to understand all story/puzzle clues; voice acting is optional later.
- Camera obstruction controls in narrow spaces; reduced camera shake/effects options.
- Test on actual Android devices at more than one performance tier before claiming mobile readiness.
- Do not assume a PC editor preview or CI pass proves phone performance.

## 13. Current implementation status — distinguish facts from design

README.md is the latest project status summary. At the last documented checkpoint:
- Early Godot 4 project foundation exists.
- Basic main menu, 3D player/controller and mobile-control foundation exist.
- Six-hero skill-tree screen exists as a prototype.
- Equipment UI/prototype has four gear slots and basic inventory/equip/upgrade flow.
- Local JSON save/load foundation stores party, shared progression, currencies, skill nodes, inventory, equipment and reward claims.
- Turn-based combat prototype exists with six hero kits, three active slots, enemy turns, skills, guard, win/loss/retry, elemental weaknesses, break/stagger, Ultimate abilities, enemy roles, shields, target selection, charged spell interrupt and Oath-Eater two-phase encounter.
- Shared XP, shared level up to 60, Skill Points at even levels and starter skill bonuses are in prototype.
- Ash Pass / campaign-world slice exists with basic environment dressing, checkpoint, saved region/scene/position/quest flags, party entry, a first NPC interaction, Ancient Inscription objective, gated encounter trigger and return route after victory.
- The Ash Pass encounter temporarily reuses the Oath-Eater combat prototype. It is not yet a bespoke regional enemy encounter.
- The complete game is **not** finished or fully playable. Full quests, robust world-state restoration, finished art, complete regions/dungeons, all assets, complete cinematics and Android device validation remain outstanding.
- A CI workflow exists. Only report its current status after checking the latest run. CI success is not equivalent to Godot runtime validation or Android device testing.

Before every new implementation task, inspect the current repository state and relevant scripts/scenes. Do not rely on this status forever; update it only after verifying current code and tests.

## 14. Required new-chat workflow

At the beginning of every new chat:
1. Open this file: MASTER_PROJECT_RULES.md.
2. Open README.md.
3. Open the design document(s) relevant to the user's request.
4. Inspect the existing Godot scenes/scripts before editing.
5. Tell the user briefly what is already implemented, what is only designed, and what the next safe step is.
6. Continue from the actual repository state. Do not restart the project, re-create existing systems, or replace established decisions.
7. For any proposed design change, present it as a proposal and wait for explicit approval.
8. After editing, report exact files changed and the actual commit/check result. Never invent test success.
9. Update README.md or the relevant status document when verified implementation status changes.
10. Keep all important decisions and source links in GitHub so a new chat can recover the project without relying on chat memory.

## 15. Canonical document index

- README.md — current project status, platform, implementation and remaining work.
- NEXT_CHAT_HANDOFF.md — concise current checkpoint, last verified CI result, prototype flow and required continuation workflow for new chats.
- PROJECT_PROGRESS.md — authoritative progress tracker separating designed, coded prototype, integrated assets, CI-verified, device-verified, remaining work, and strict next-task order. Update only from verified repository/test evidence.
- CHARACTER_ROSTER.md — six heroes, identity, design and party rules.
- WORLD_MAP_AND_REGIONS.md — world structure, hub, six regions and routes.
- MAIN_STORY_AND_LORE.md — connected lore and main-story foundation.
- STORYBOOK_NARRATIVE.md — book-form story from beginning to ending.
- MAIN_QUEST_SCRIPT.md — exact 12-mission campaign script.
- SIDE_QUESTS_AND_NPCS.md — 18 regional side-quest chains, six companion arcs, NPCs.
- DUNGEON_DESIGN.md — six dungeon designs and implementation requirements.
- ENEMIES_AND_BOSSES.md — enemy families, regional rosters, bosses and encounter rules.
- SECRET_BOSS_DISCOVERY.md — exactly two optional secret super-bosses and discovery/reward rules.
- ECONOMY_DESIGN.md — three currencies, earning/spending and recruitment.
- PROGRESSION_AND_EQUIPMENT.md — shared level, XP, Skill Points, mastery, builds, slots and rarity.
- EQUIPMENT_REWARDS.md — planned equipment/reward distribution.
- EQUIPMENT_AND_LOOT.md — starter equipment/loot prototype and remaining work.
- OPENING_CINEMATIC.md — opening cinematic script.
- CINEMATIC_PRODUCTION_PLAN.md — later cinematic and companion-scene plan.
- ASSET_SOURCES.md — candidate asset links, license notes and import status.
- CHARACTER_ASSET_PLAN.md — character model/rig/animation plan.
- ENVIRONMENT_ASSET_PLAN.md — region/environment art plan.
- UI_ASSET_PLAN.md — UI asset plan.

## Final instruction

**Do not make Eternal Dusk into a different game.** The user's approved decisions above and the linked canonical design documents are the specification. Preserve them, implement carefully for Android, verify before claiming completion, and ask before changing anything important.

## New-chat continuity lock

Every new assistant must follow the **Continuity lock** section in `NEXT_CHAT_HANDOFF.md`. The user explicitly requires continuation of this exact Eternal Dusk project without design drift. Do not invent or alter canon, do not restart/reboot the project, keep Android phone and touch-first constraints, inspect repository code before edits, and report only verified work. Repository documents are authoritative over chat summaries.

## Development activity log

Read and append to [DEVELOPMENT_LOG.md](DEVELOPMENT_LOG.md) at the end of every work session. It records files inspected/changed, commit SHA, checks run, remaining issues and the next task. Never repeat a feature without checking this log and the current code first.


## 15. Mandatory work-session logging and approval gate — user requirement (2026-12-08)

These rules apply to every assistant and every continuation chat. They are mandatory, not optional suggestions.

### Before any work
1. **Check GitHub first.** Read the current default-branch versions of `MASTER_PROJECT_RULES.md`, `README.md`, `NEXT_CHAT_HANDOFF.md`, `PROJECT_PROGRESS.md`, and the latest relevant entries in `DEVELOPMENT_LOG.md`. Check the latest commit and latest GitHub Actions run. Inspect the actual relevant scenes/scripts before proposing code changes.
2. **Report the repository checkpoint to the user.** Briefly state the latest verified commit/CI result, what is implemented, what is only planned, what remains, and the exact next task.
3. **Ask before changing anything.** The user must explicitly approve the proposed work before any repository edit, code change, asset import, or design implementation. A general “continue” is not approval for a consequential design change; explain the intended scope and ask. Do not make changes while waiting.
4. If the user has already explicitly approved a narrowly defined task in the current conversation, stay strictly within that scope. Do not treat that approval as permission for unrelated changes.

### At the end of every approved work session
5. **Always record the work in GitHub.** Update `DEVELOPMENT_LOG.md` with date, purpose, files inspected, files changed, exact changes, commit SHA(s), tests/checks run and their actual outcomes, what was not tested, known issues, and the next exact task. If no code was changed, record that clearly.
6. Update `PROJECT_PROGRESS.md` whenever implementation status, test status, blockers, or next steps change. Update `README.md` when the user-facing project status or major verified checkpoint changes. Update `NEXT_CHAT_HANDOFF.md` every session so the next chat starts at the exact last verified point.
7. Update this master rules file only when a lasting project rule or user instruction changes. Do not create unnecessary duplicate entries.
8. Verify each GitHub write by fetching the file again and checking the resulting commit. Never say a file was saved or updated if the tool result or follow-up fetch does not prove it.
9. After documentation/code commits, check the latest Actions run for the new commit when a workflow is triggered. Report pending, failed, or successful accurately. CI success is not an Android device test.
10. **Never leave the next chat guessing.** The handoff must explicitly list: last verified commit; latest CI run/status; exact last completed task; files inspected/changed; work completed; work not completed; unresolved issues; user approvals still required; next task; and the first action the next assistant must take.
11. Keep statuses separate: proposed, user-approved, documented, coded, asset imported, automated test passed, Android-exported, and tested on a real device. Never promote one status into another without evidence.
12. If GitHub access or a write fails, say so plainly and do not claim the checkpoint is saved. Provide the last verified commit and a concise unsaved note for the user.

### New-chat opening requirement
Every new chat must begin by checking the live repository, not by trusting a chat summary. The assistant must read this file and the latest handoff/progress/log, verify the current commit and CI, then tell the user where the project actually stands before continuing. The repository checkpoint is the continuity mechanism for this project.


### Zero-budget asset policy (mandatory)
- Eternal Dusk assets must cost **$0**. Never recommend or import paid assets, paid tiers, Patreon-only files, subscriptions, trial-only resources, or paid plugins.
- For mixed free/paid packs, use only the exact free tier and clearly record its contents and limits. Quaternius Universal Animation Library's free Standard archive is permitted for testing; its paid Pro/Source archives are excluded. Do not imply the entire 120+ collection is free.
- Verify the exact archive license and intended game-use permissions; preserve license/readme/attribution. Free download does not automatically mean unrestricted use.
- Verify each font's own license and Turkish glyphs; verify each music track's individual price and license. Catalogue-wide assumptions are forbidden.
- Quality is mandatory too: reject assets that fail art direction, Godot 4 compatibility, or Android performance. If no suitable high-quality free asset exists, document the gap or build an original lightweight solution; never switch to paid assets.
- All downloads/imports still require explicit user approval.


### Visual quality rejection policy (mandatory)
- The user explicitly rejects cheap-looking, low-quality or generic graphics. Target: coherent, cinematic, atmospheric, semi-stylized original dark fantasy; Expedition 33 is broad presentation inspiration only.
- Free/CC0 status is necessary but never sufficient. Reject low-poly/toy-like, generic, inconsistent, poorly textured, badly animated or cheap-looking assets in the actual game.
- Prototype/blockout packs must not become final art by default. Quaternius stylized packs are technical/greybox/background candidates only unless a representative in-game sample passes the quality gate. Kenney generic particle/UI packs are not approved final visual assets.
- Inspect actual files and render a representative sample in Godot at phone resolution. Check style coherence, material quality, silhouette, rig/animation, repetition/seams, readability, Android performance and exact $0 license.
- If no genuinely high-quality free source passes, leave the category open or create original lightweight assets. Never lower quality or switch to paid assets.
- No asset download/import without explicit user approval. Candidate/researched/reference is never the same as selected, integrated, CI-verified or device-verified.
