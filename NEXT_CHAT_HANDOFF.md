# Eternal Dusk — Current Session Handoff

> Read this file only after reading `MASTER_PROJECT_RULES.md` and `README.md`. The master rules and canonical design documents always take priority. This file is a practical checkpoint, not permission to redesign the game.

## Repository and platform

- Repository: https://github.com/merik0/eternal-dusk
- Project: Eternal Dusk
- Engine: Godot 4
- Target: Android phone, mobile-first, GL Compatibility baseline.
- Use touch controls and phone-sized UI. Do not introduce PC-only keyboard requirements (for example, an E-key interaction).
- Never add or alter canon without the user's explicit approval.

## Fixed decisions — do not change

- Exactly six playable heroes: Kael Veyr, Lyra Venn, Soren Ashfall, Eira Solenne, Dain Orvek, Nym Aurel.
- Exactly three active heroes in a battle, selected from the six.
- Hub: The Last Hearth.
- Six canonical regions: Oathlands, Verdant Reach, Gloamspire, Palecrag, The Underdeep, Veil-Tide Coast.
- Twelve main missions, in the exact order in `MAIN_QUEST_SCRIPT.md`.
- Six regional main bosses and the Duskbound Sovereign final boss; exactly two optional secret super-bosses as defined in the canonical documents.
- Exactly three currencies: Soluk Akçe, Yankı Kristali, Kadim Mühür.
- One shared roster level, level cap 60.
- Do not invent extra heroes, regions, currencies, bosses, slots, progression systems, or story events.

## Approved visual direction (user-confirmed 2026-12-08)

The user chose reference image 1 and requested an **Expedition 33-like** visual feel. This means high-level inspiration only: cinematic atmospheric semi-stylized 3D dark fantasy, expressive original characters, detailed materials, dramatic lighting, environmental depth and polished readable combat presentation. Do not copy Expedition 33's characters, creatures, costumes, environments, story, dialogue, UI, assets, animations or distinctive designs. Preserve Eternal Dusk's original world and art plans. This is an approved visual target, not an implemented asset or finished graphics claim. Optimize for Android and mobile readability.

## Mandatory progress tracking

Before changing code or assets, read [PROJECT_PROGRESS.md](PROJECT_PROGRESS.md). It is the current task ledger: what is designed, what code prototypes exist, what assets are only candidates, what remains, and the strict next-task order. Do not repeat completed prototype work unless the tracker or a reproduced test shows a defect. Update the tracker only after verifying actual repository changes and tests.

## Current implementation checkpoint

The README is the status source of truth. At the last verified repository inspection:

- A Godot 4 project foundation, main menu, player/controller and mobile-control foundation exist.
- Party selection, six-hero skill-tree prototype, starter equipment UI, shared progression/save foundation and turn-based combat prototype exist.
- The campaign-world prototype is currently a small Ash Pass / Kül Geçidi slice with a checkpoint, touch interaction with the Waystone Keeper, Ancient Inscription objective, quest journal, a gated encounter and a return route.
- The Ash Pass encounter currently reuses the Oath-Eater combat prototype. Do not describe it as a bespoke Ash Pass boss fight.
- The current Ash Pass slice is not a seventh canonical region and does not replace Oathlands. Consult `WORLD_MAP_AND_REGIONS.md` and `MAIN_QUEST_SCRIPT.md` before making claims about its exact placement in the full region/story structure.
- Art and UI still contain placeholders. Do not claim final-quality graphics or complete content.
- The full RPG is not complete and is not yet verified on a real Android phone.

## Last verified automated check

- Commit: `4507eaeeb627936d48dfdf05b636bf5802327c88`
- Commit URL: https://github.com/merik0/eternal-dusk/commit/4507eaeeb627936d48dfdf05b636bf5802327c88
- GitHub Actions run: `48115466492` — **completed / success**.
- All 12 workflow steps passed, including the Waystone Keeper quest progression, mobile touch-routing, one-time reward, new-campaign validation, checkpoint flag restoration, checkpoint save roundtrip and prototype-screen smoke tests.
- This is an automated headless CI check only. It does **not** prove Android export, phone performance, touch usability on a real device, the entire first-slice flow, or full-game readiness.
- No verified Android APK or complete real-device gameplay test is recorded. The user has separately confirmed that the project main menu opened in Godot Android Editor; this is not a complete device gameplay test. Recheck the latest commit and workflow before reporting status in a future chat.

## Example of the current prototype flow

This is a description of the limited existing prototype, not a promise that the complete game is finished:

1. Start from the main menu.
2. Select the three available starting heroes — Kael, Lyra and Soren — for the active party.
3. Enter the current Ash Pass campaign-world prototype.
4. Move using the on-screen mobile controls.
5. Approach the Waystone Keeper and tap the on-screen **KONUŞ** button.
6. Follow the quest journal objective to find and inspect the Ancient Inscription.
7. Return to the Keeper, continue the objective and reach the gated encounter.
8. Play the turn-based combat prototype using the three selected heroes, target selection, basic attacks, skills and guard.
9. On victory, inspect the prototype reward summary and return route.

Some steps are prototype-level and may still need runtime verification. Do not present this as the finished Oathlands campaign.

## Required workflow for the next assistant

1. Read `MASTER_PROJECT_RULES.md` first, then `README.md`, this file, and the relevant canonical design documents.
2. Inspect the current GitHub versions of the actual scenes and scripts before editing. Do not rely on old chat summaries or assume previous code is unchanged.
3. Tell the user what is coded, what is only designed, and what is not tested.
4. Continue the existing project; do not recreate it or replace existing systems.
5. Keep all gameplay controls mobile-first and touch-accessible.
6. Make small, focused changes. Do not silently change game design.
7. Run or inspect the relevant Godot CI checks after code changes. Report the exact commit and actual result.
8. Update `README.md` and this handoff only when verified status changes.
9. Never claim background work, a finished APK, Android testing, or completed gameplay unless the corresponding artifact/test actually exists.
10. If the user says “Devam et”, continue the next safe implementation step from the repository rather than asking them to repeat already documented decisions.

## Suggested next safe development focus

Continue hardening the existing first campaign slice and its mobile usability before expanding the world:
- Inspect the party-entry, checkpoint, quest, inscription, encounter and victory-return scripts together.
- Verify the actual scene transitions and save/load behavior from code and automated checks.
- Fix only confirmed defects without changing canon.
- Then prepare and verify an Android export path; actual phone testing must be reported separately from CI.

## Continuity lock — mandatory for every new chat (2026-12-08)

The user explicitly requires the next assistant to continue **this exact project** and not drift outside the established design. Treat the rules below as binding:

- Do not create a different game, alternate version, reboot, redesign, or unrelated prototype. Continue the existing Eternal Dusk repository and its current Godot project.
- The canonical source of truth is this repository. Read `MASTER_PROJECT_RULES.md`, `README.md`, `NEXT_CHAT_HANDOFF.md`, then the relevant design documents and actual scripts/scenes before making changes.
- Do not add, remove, rename, replace, or reinterpret any hero, region, boss, currency, quest, story event, combat rule, equipment slot, progression rule, or planned content count without the user's explicit approval.
- Preserve the six named heroes and exactly three active battle heroes; The Last Hearth; the six named regions; 12 main missions; the named bosses and exactly two optional secret super-bosses; exactly three currencies; shared roster level cap 60; four ordinary equipment slots plus the separate relic system. Consult the canonical documents for full details.
- The approved visual target is cinematic, atmospheric, semi-stylized high-quality original dark fantasy, using the first reference image and Expedition 33 only as broad presentation inspiration. Never copy its protected designs, characters, environments, story, UI, assets or animations.
- Keep all implementation mobile-first for Android and touch input. The user has only an Android phone, not a PC. Never require PC-only steps or keyboard-only gameplay controls. Explain phone-based Godot limitations honestly.
- Keep candidate asset links and license notes in `ASSET_SOURCES.md`. Candidate does not mean downloaded, imported, tested or approved for final use. Do not claim otherwise.
- Never claim background work between chats, completed APK/export, successful testing, or implementation unless the repository/artifact/workflow proves it. Clearly separate design, code, imported assets, CI checks and real-device tests.
- When the user says “Devam et”, do not ask them to repeat settled decisions. Inspect the current repository and continue the next safe, verifiable implementation task. Ask only if an actual consequential design decision is missing.
- If a proposed improvement would change canon, label it **PROPOSAL — NOT APPROVED** and wait for the user's explicit approval.
- After changes, commit them to GitHub, report the exact commit and files changed, and update this handoff only with verified facts.

**Next assistant opening instruction:** Read the three project continuity files and continue the existing Eternal Dusk project exactly within these boundaries. Do not improvise beyond them.

## Development activity log

Read and append to [DEVELOPMENT_LOG.md](DEVELOPMENT_LOG.md) at the end of every work session. It records files inspected/changed, commit SHA, checks run, remaining issues and the next task. Never repeat a feature without checking this log and the current code first.

## Latest save/load hardening (2026-12-08)

The loader now merges missing quest flags from a validated campaign checkpoint into `story_flags`, without overriding explicit top-level values (including `false`). Regression test: `tests/checkpoint_quest_flag_migration.gd`; CI run `48072154891` includes it and was still in progress at last check. See `DEVELOPMENT_LOG.md` and `PROJECT_PROGRESS.md` for commits and verification status. This is not an Android device test.

**Checkpoint quest-flag migration verified:** GitHub Actions run `48072154891` completed successfully on workflow commit `c76e53bb2c7576c58677c71d12292935da003c39`. The legacy checkpoint-flag restoration regression and all existing automated tests passed. This is headless CI only, not a phone test or APK export.

## Campaign checkpoint round-trip test (2026-12-08)

Added `tests/campaign_checkpoint_roundtrip.gd` to verify valid checkpoint persistence, defensive copying of quest flags, rejection of invalid checkpoint updates without overwriting the current checkpoint, and save/load round-trip. Added to `.github/workflows/godot-check.yml`. Test commit `c8dd5b061e54eed28fa67162e2f8f2d14847f8ff`; workflow commit `7cb45aaf824e84c4dfe8807c378c1f18c9b324a7`. CI run `48073951133` was in progress at last check; do not treat as passed until complete. No game code/assets/device build changed.
**Checkpoint round-trip CI verified:** Run `48073951133` completed successfully on workflow commit `7cb45aaf824e84c4dfe8807c378c1f18c9b324a7`. The new test for checkpoint save/load, defensive copying and invalid-update protection passed, along with all existing regression and smoke tests. This is headless CI only; no Android phone test or APK export.

## Latest continuation checkpoint (2026-12-08)

- Latest checked CI: run `48074566222`, commit `5ed1a52b816980ae7f13ef176ea748d1ffd01d83`, completed successfully. Headless CI only.
- Source audit traced Ash Pass encounter start/resume, combat victory/reward/completion/return, defeat/retry, and checkpoint save/restore. No additional reproducible defect confirmed; no gameplay code changed in this audit.
- Existing interaction is touch-based (on-screen KONUŞ / İNCELE buttons); do not add keyboard-only controls.
- Known limitation remains: Ash Pass encounter reuses Oath-Eater combat prototype; placeholder visuals remain; Android export and real-device validation are not complete.
- Next safe task: audit mobile HUD/combat layout at phone aspect ratios without inventing or changing orientation; fix only demonstrated clipping/overlap/touch-target defects.


## Mandatory session checkpoint — 2026-12-08

**Last verified repository checkpoint before this documentation update:** commit `f2ef25931354014179b61aab10b85c6311da596c`. Latest Actions run checked: `48079759022`, completed with `success` on that commit. This is headless CI, not an Android build/device test.

### Exact last completed work
- Re-fetched the canonical project rules, README, handoff, progress, development log, and improvement proposals from the default branch.
- Re-inspected `scripts/combat.gd` and `scenes/combat.tscn`.
- Confirmed the combat UI is assembled in a vertical `VBoxContainer` with enemy information/intent, target selection, party status, turn/result labels, action buttons and battle log.
- This is a **potential short-phone-viewport overflow risk only**. No phone screenshot or runtime test has confirmed clipping.
- No gameplay code, scene, art, asset or design was changed in this audit.
- The checked CI run passed automated headless checks (resource import, main-menu run, reward idempotency, new-campaign validation, checkpoint quest-flag migration, checkpoint round-trip and prototype-screen smoke tests).

### Current state and remaining work
- Existing main-menu launch was previously reported successful in Godot Android Editor 4.8.rc1. That verifies only the main menu.
- Ash Pass encounter still reuses the Oath-Eater combat prototype; it is not a bespoke Ash Pass encounter.
- Placeholder visuals remain. Original/licensed character, enemy and environment assets are not yet integrated.
- Android export/APK and full real-device gameplay validation remain incomplete.
- Next technical focus: verify combat HUD at phone aspect ratios and check touch-target/readability behavior. Do not redesign the HUD or alter orientation/controls until a concrete issue is demonstrated and the user approves the proposed fix.

### User's mandatory workflow instruction
The user explicitly requires:
1. Check the live GitHub repository before starting each continuation chat.
2. Read the master rules, README, handoff, progress tracker and latest development log; inspect relevant code/scenes.
3. Tell the user what is done, what remains, the last verified checkpoint and the next exact task.
4. **Ask the user for permission before making repository/game changes.** Wait for explicit approval; do not interpret a vague “continue” as blanket permission for unrelated changes.
5. Record every work session in GitHub. Append a truthful entry to `DEVELOPMENT_LOG.md`; update `PROJECT_PROGRESS.md`, `README.md` and this handoff when needed so the next chat knows the exact state.
6. Record files inspected/changed, exact work performed, commit SHA, CI run/result, what was not tested, remaining issues, approvals needed and next task.
7. Re-fetch updated files and verify GitHub writes before claiming they were saved.
8. Never claim APK/device testing, asset integration or completed gameplay without evidence.

**First action in the next chat:** re-fetch the current versions of these continuity files and check latest commit/Actions; do not rely on this checkpoint if newer commits exist.


## Latest session checkpoint — 2026-12-08 — Waystone Keeper touch fix

**Latest code/test/workflow commits:** 15421c9903cf761fe45d4500961bcac28efdc6cd, 7c44e667ba6994b03f8bee3d4ceb06e3682ce52f, 7df36e1b820e6e6a1591fb64aa54726f6a223927 (workflow commit is current last write at checkpoint time).

**User's real-device finding:** KONUŞ appears near the Waystone Keeper, but tapping it did not open dialogue. The user explicitly approved investigating/fixing this interaction.

**Root cause confirmed in source:** scenes/mobile_controls.tscn sets the full-screen MobileControls Control's mouse filter to IGNORE, but scripts/mobile_controls.gd::_ready() overwrote it to STOP. This full-screen Control could consume GUI touches intended for the KONUŞ / İNCELE buttons. This is consistent with the device report; post-fix Android verification is still pending.

**Changes:** scripts/mobile_controls.gd now sets IGNORE; tests/mobile_controls_touch_routing.gd verifies IGNORE plus the joystick API and initial neutral state; .github/workflows/godot-check.yml runs the new test.

**CI:** Not yet checked for workflow commit 7df36e1b820e6e6a1591fb64aa54726f6a223927. Do not claim the new test passed until the run is inspected.

**Not done:** No Android retest, APK export, asset integration, story redesign, or other gameplay change.

**Next action:** Check the Actions run for the workflow commit. If successful, ask the user to download the updated repository ZIP and repeat the KONUŞ tap test on the phone. Then verify the dialogue panel, KAPAT, and the existing inscription quest sequence. If CI fails, address only the actual failure.


## Android verification update — 2026-12-08

**User-reported device test:** After importing/running the updated project on their Android phone, the user confirmed that the Waystone Keeper dialogue now opens when tapping KONUŞ. This verifies the previously blocked interaction button is now working in the user's reported test.

**Verified scope:** KONUŞ button activation and dialogue opening. Do not overstate this as full quest completion or full region validation; those remain untested.

**Next test sequence:** (1) close the dialogue and reopen it; (2) verify dialogue text/progression; (3) use the İNCELE interaction on the white inscription; (4) return to the Keeper and verify the quest objective/turn-in updates; (5) check save/reload persistence. Preserve the current working touch-input fix and avoid unrelated redesign while testing.


## 2026-12-08 — Waystone Keeper quest progression regression coverage

**User approval:** User approved continuing the Ash Pass / Kül Geçidi first-slice completion work, prioritizing region quest progression before further combat or visual expansion.

**Live repository audit:** Rechecked master rules, README, handoff, progress tracker, region/side-quest design references, development log, campaign world, Waystone Keeper, Ancient Inscription, encounter gate, GameSession, campaign scene and CI workflow. Existing implementation shows the Keeper turn-in is intended to set `ash_pass_waystone_task_complete` when the player returns after `ash_pass_ancient_inscription_found`; this flag gates the dark-area encounter. The user reported the journal's final 'show inscription' step remained incomplete before entering the dark area. Their later report that combat automatically opened after walking into the dark area is consistent with the task-complete flag being true, but the journal/screenshot state should still be verified on-device; do not claim the whole region is complete.

**Change:** Added `tests/waystone_keeper_quest_progression.gd` to exercise the Keeper's first conversation, inscription-found turn-in, completion dialogue and repeat interaction. Added this regression test to `.github/workflows/godot-check.yml`.

**Commits:** test `efc87425e8e3880270d584faaf704576c6367bb9`; CI workflow `4114a76a9f9f5f4cdb9d08311ce9ef674f664bca`.

**CI status at checkpoint:** Test commit run `48100039180` was in progress; workflow commit run `48100064497` was queued. Do not report the new test as passed until the workflow run completes successfully. Previous checked run `48094992406` passed on commit `958a503a8b96ee065c9670feebf8796df1448beb`.

**Not done:** No new quests/story/NPCs or assets added; no gameplay logic changed; no Android build or phone retest performed; no claim of full Ash Pass completion. Existing Ash Pass encounter still uses the Oath-Eater combat prototype and placeholder environment/UI art remains.

**Next:** Check run `48100064497`. If successful, give the user a short phone test path: open updated project, verify journal shows all three first quest steps checked, enter dark area, finish encounter, and check victory return/checkpoint. If it fails, inspect the failing step and fix only the confirmed issue. Continue adding region content only after the quest/encounter loop is verified; follow canonical design documents and do not invent canon.


## CI correction — Waystone Keeper test setup (2026-12-08)

The first run of the new Keeper regression test exposed a test-harness issue, not a game-script defect: the standalone SceneTree test referenced the project autoload name `GameSession`, which is not available as a compile-time identifier in this script context. The test now explicitly instantiates `scripts/game_session.gd` and uses that session instance for its assertions and state changes. Correction commit: `d2f2483e2c8f372dcaac83b8daa86fc48ac064af`.

Latest workflow run for the correction: `48100510819`, queued at the time of this note. Do not mark the regression or full CI as passing until this run completes. The earlier run `48100039180` passed on the initial test commit, but it did not include the workflow step; workflow run `48100151110` failed at the test compile step described above. No gameplay code was modified. Next action: inspect run `48100510819`; if it passes, continue with user verification of the Keeper journal and encounter/victory return. If it fails, inspect the exact new log before editing further.


## Asset source continuity — user-requested rule (2026-12-08)

The user explicitly asked that asset-source decisions and links be saved in GitHub so a new chat does not lose them.

- **First action for any art/asset task:** read `ASSET_SOURCES.md`, `CHARACTER_ASSET_PLAN.md`, `ENVIRONMENT_ASSET_PLAN.md` and `UI_ASSET_PLAN.md`. Use the exact existing shortlist and publisher links before looking for alternatives.
- Do not say the source list is complete. It is a good starter shortlist, but not production-complete.
- Existing Quaternius Universal Animation Library is already listed as a candidate. Test it with a representative character before adding another animation source; no pack is approved/imported yet.
- Additional researched candidates now recorded in `ASSET_SOURCES.md`: Kenney Particle Pack (supplementary 2D particle textures), Kenney Interface Sounds, Kenney Music Jingles (short cues only), and Google Fonts as a discovery source for SIL OFL 1.1 fonts.
- OpenGameArt is recorded only as a track-discovery source; verify each individual track's license. A complete background score and final-quality 3D VFX/character assets remain open gaps.
- These are candidates/proposals, not approved imports. Do not download/import anything without the user's explicit approval. Verify each exact archive, license, format, Godot compatibility, Turkish font glyphs, and Android performance; retain license files and update the source table.
- Never claim a candidate is downloaded, integrated or tested until repository evidence supports that status.

**Latest CI warning to preserve:** Actions run `48100732342` on commit `d5c179cdd8b1910914897bfd238f6530e41a84ef` failed in `Test Waystone Keeper inscription quest progression`. The log reports a GDScript parse error: identifier `session` is not declared at lines 23, 24, 30 and 35 of `tests/waystone_keeper_quest_progression.gd`. Mobile touch-routing test, resource import and main-menu run passed; later workflow steps were skipped. This regression test is **not passing** and needs a focused source inspection/fix before relying on it. Do not make asset work the next task ahead of the approved first-slice regression check.


## User's zero-budget requirement (2026-12-08)
The user clarified that all asset recommendations must be **free and good quality**; project asset budget is $0. Read the "Zero-budget quality policy" section in `ASSET_SOURCES.md` and the mandatory rule in `MASTER_PROJECT_RULES.md` before further asset research.
- Kenney Particle Pack, Interface Sounds, Music Jingles, Impact Sounds and UI Pack are free CC0 candidates on their official pages; each has a limited role. Jingles are not a full soundtrack; particle textures are not a complete 3D VFX system.
- Quaternius Universal Animation Library: test only the free Standard archive. Paid Pro/Source archives are prohibited; do not imply all 120+ animations are free.
- Google Fonts is a catalogue: verify each chosen font's exact license and Turkish glyph coverage. OpenGameArt is discovery only; verify each individual track is $0 and licensed for intended game use.
- Never propose paid upgrades, Patreon-only content, subscriptions or paid plugins. If no quality free candidate fits, document the gap or consider an original lightweight implementation.
- Do not download/import until the user explicitly approves.


## Strict visual quality cleanup — 2026-12-08

The user requires all assets to cost $0 and explicitly rejects cheap/low-quality graphics. No third-party candidates have been downloaded or imported, so there was nothing in-game to delete. The source list has been reconciled: Quaternius low-poly/stylized packs are technical/greybox/background candidates only; Kenney Particle Pack and generic Kenney UI are not approved final art; Kenney jingles/interface sounds are temporary audition-only candidates; Cenji low-poly winter pack is excluded pending license/quality proof. Poly Haven/ambientCG are supporting PBR/HDRI sources only. Amompharetus is the primary UI candidate to inspect and AnnoMotion secondary; neither is approved. Read the authoritative cleanup section in ASSET_SOURCES.md and the three asset plans before art work. Show a Godot phone-resolution sample and get explicit user approval before any import. If no free candidate meets the visual bar, leave the gap open or create original lightweight art; never use paid assets or lower quality.
