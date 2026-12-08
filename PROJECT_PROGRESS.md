# Eternal Dusk — Master Progress & Remaining Work

> Last reviewed: 2026-12-08  
> Purpose: prevent duplicate work and design drift across chats.  
> Authority: this tracker supplements, and never overrides, MASTER_PROJECT_RULES.md and canonical design documents.  
> Status labels are strict: **DESIGNED** = written in design docs; **CODED PROTOTYPE** = implementation exists but is not production-complete; **INTEGRATED** = actual asset/code is present and verified; **CI-VERIFIED** = automated checks passed; **DEVICE-VERIFIED** = tested on a real Android phone. Never treat these as interchangeable.

## 1. Project truth at a glance

- The project is an early Godot 4 / Android-first 3D RPG prototype and pre-production repository.
- It is **not** a complete playable RPG.
- Existing foundation includes a basic main menu, 3D player/controller foundation, mobile-control foundation, party/skill-tree/equipment screens, local save-data foundation, turn-based combat prototype, and a small Ash Pass campaign-world slice.
- The current campaign slice is a prototype area. It is not a seventh canonical region and does not replace Oathlands. Its exact story placement must be reconciled against MAIN_QUEST_SCRIPT.md before expanding it.
- The Ash Pass encounter currently reuses the Oath-Eater combat prototype; it is not a bespoke Ash Pass boss.
- Visual direction is approved, but final character/environment/UI art assets are not yet integrated.
- No real Android device test or verified distributable APK is recorded.
- Latest verified automated check: run 48115466492 on commit 4507eaeeb627936d48dfdf05b636bf5802327c88 completed successfully. All 12 workflow steps passed, including Waystone Keeper quest progression, mobile touch routing, reward idempotency, campaign validation and checkpoint save/restore tests. This remains headless CI, not full end-to-end device verification; Android export/APK and real-phone gameplay are still unverified.

## 2. What is already documented (DESIGNED, not necessarily implemented)

- [x] Six original heroes and their identities/roles: Kael Veyr, Lyra Venn, Soren Ashfall, Eira Solenne, Dain Orvek, Nym Aurel — see CHARACTER_ROSTER.md.
- [x] Exactly three active heroes chosen from the six — see MASTER_PROJECT_RULES.md and CHARACTER_ROSTER.md.
- [x] The Last Hearth hub and six canonical regions — see WORLD_MAP_AND_REGIONS.md.
- [x] Twelve main missions in fixed order — see MAIN_QUEST_SCRIPT.md.
- [x] Main story/lore and opening cinematic — see MAIN_STORY_AND_LORE.md, STORYBOOK_NARRATIVE.md, OPENING_CINEMATIC.md.
- [x] Six regional bosses and Duskbound Sovereign; two optional secret super-bosses — see ENEMIES_AND_BOSSES.md and SECRET_BOSS_DISCOVERY.md.
- [x] Economy, three currencies, shared progression, skill and equipment rules — see ECONOMY_DESIGN.md and PROGRESSION_AND_EQUIPMENT.md.
- [x] Regional dungeons, side-quest chains, NPCs and companion arcs — see DUNGEON_DESIGN.md and SIDE_QUESTS_AND_NPCS.md.
- [x] Cinematic and companion scene plans — see CINEMATIC_PRODUCTION_PLAN.md.
- [x] Visual target: original cinematic, atmospheric, semi-stylized dark fantasy with high-quality 3D presentation; first reference image and Expedition 33 are broad inspiration only. See MASTER_PROJECT_RULES.md.
- [x] Candidate asset source lists and license notes — see ASSET_SOURCES.md, CHARACTER_ASSET_PLAN.md, ENVIRONMENT_ASSET_PLAN.md, UI_ASSET_PLAN.md.

**Important:** A design document being complete does not mean the feature is coded or playable.

## 3. What exists in code (CODED PROTOTYPE; verify before extending)

According to the current README and handoff, the repository contains:

- [x] Godot project configuration and startup scene.
- [x] Basic main menu and settings/navigation foundation.
- [x] Basic 3D player/controller foundation.
- [x] Mobile touch-control foundation.
- [x] Six-hero skill-tree screen prototype (three branches per hero).
- [x] Starter equipment/inventory UI with four ordinary gear slots; relics remain a separate canonical system.
- [x] Local JSON save/load foundation for party, shared progression, skill nodes, currencies, inventory, equipped gear and upgrade ranks.
- [x] Turn-based combat prototype with six hero kits and three active party slots.
- [x] Combat prototype additions documented in README: hero elements/weaknesses, break/stagger, ultimate charge/abilities, enemy roles, interruptible charging area spell, ally shields, target selection, two-phase Oath-Eater encounter, victory/defeat summary and prototype rewards.
- [x] Shared roster XP/level foundation up to the designed cap, Skill Points and skill-tree stat/ability bonuses.
- [x] First campaign-world slice: Ash Pass environment dressing, checkpoint, saved scene/position/quest flags, Continue route requiring valid saved scene, selected party entry, touch interactions with Waystone Keeper and Ancient Inscription, objective/journal, gated encounter, victory route/return.
- [x] Prototype reward summary using existing reward-claim functions.

These are not declared production complete. The README explicitly says there is not yet a complete quest loop, robust world-state restoration, finished art, or verified mobile gameplay. Review actual scenes/scripts before assuming every listed path works.

## 4. Asset sourcing and integration status

**Current source status: RESEARCHED CANDIDATES — NOT DOWNLOADED/IMPORTED.**

Candidate sources recorded in ASSET_SOURCES.md and related plans include:
- Quaternius Universal Base Characters.
- Quaternius Modular Character Outfits: Fantasy.
- Quaternius Universal Animation Library.
- Quaternius Stylized Nature MegaKit.
- Quaternius Medieval Village MegaKit.
- Quaternius Fantasy Props MegaKit.
- Poly Haven (selected environment models/HDRIs/textures).
- ambientCG (PBR materials/textures).
- loafbrr Castle Wall Kit.
- loafbrr Mines and Cave Modular Set.
- Kenney Modular Cave Kit.
- Cenji Low Poly Winter Nature Pack — license still needs inspection; do not integrate until verified.
- Amompharetus Classic Dark Fantasy RPG UI Kit.
- Supplementary UI candidates: Cursed Essentials icons, Kenney Fantasy UI Borders, Fantasy RPG UI Kit free sample, AnnoMotion Dark Fantasy FREE UI & HUD Kit.

Rules:
- A URL in the source list does not mean the asset was downloaded.
- Do not say any pack is integrated until its actual files exist in the repository, its included license is saved, and Godot import/compatibility is checked.
- Quaternius packs are stylized/low-poly candidates and may not meet the approved final visual target without selection, material work, rigging/animation checks and art direction.
- Poly Haven/ambientCG are support sources, not a complete character/animation/world solution.
- Do not purchase or use paid assets without asking the user first.
- Never bulk-import a pack before a small representative sample passes format, skeleton, material, scale, collision and Android performance checks.

## 5. Not done / not verified yet

### Critical first playable slice
- [ ] Re-inspect and run the latest Godot project; the last known CI result is old.
- [ ] Verify party selection → Ash Pass entry → checkpoint → journal/objective → inscription → Keeper interaction → encounter → victory → return as one continuous flow.
- [ ] Fix any confirmed broken scene paths, state transitions, save/load or retry behavior.
- [ ] Verify robust world-state restoration after app close/relaunch and after battle.
- [ ] Complete the first canonical Oathlands slice according to MAIN_QUEST_SCRIPT.md; do not expand Ash Pass as a new canonical region.
- [ ] Ensure defeat/retry and victory rewards cannot duplicate one-time claims.
- [ ] Verify all visible buttons have real actions and all interactions are touch-accessible.

### Characters, animation and visuals
- [ ] Obtain the selected candidate packs and preserve their license files.
- [ ] Import one representative humanoid sample; verify rig, skeleton, materials, scale and animation playback.
- [ ] Establish the reusable character scene/pipeline.
- [ ] Create/import the six distinct canonical heroes and verify each in exploration and combat cameras.
- [ ] Replace placeholder player/party visuals only after the sample pipeline is proven.
- [ ] Select/import appropriate enemy and boss models; Oath-Eater first.
- [ ] Import and validate walk/run/idle/attack/hit/guard/skill/ultimate animations as appropriate.
- [ ] Build first-region environment blockout with selected assets, lighting, fog and landmarks.
- [ ] Add combat VFX and readable telegraphs without harming Android performance.
- [ ] Integrate the chosen UI pack only after license and Godot compatibility checks; wire every control to real functions.
- [ ] Add audio/music/SFX from licensed sources and verify mobile memory/volume behavior.

### Android readiness
- [ ] Confirm Android export templates and export preset.
- [ ] Configure Android SDK/JDK requirements in a supported workflow.
- [ ] Produce a signed/debug APK as appropriate; record exact artifact.
- [ ] Install and launch on the user's actual Android phone.
- [ ] Test touch input, UI scaling, safe areas, orientation as already decided by project (do not invent orientation), frame rate, memory, loading, save/resume, audio and thermal behavior.
- [ ] Fix phone-specific issues and repeat tests.
- [ ] Only then mark DEVICE-VERIFIED.

### Larger game (after first slice is stable)
- [ ] Implement the full canonical Oathlands missions and boss progression.
- [ ] Build remaining regions, routes, dungeons, side quests and NPCs in the documented order.
- [ ] Implement recruitment and companion arcs for all six heroes.
- [ ] Complete progression/equipment/economy/relic/crafting systems as specified.
- [ ] Implement all six regional bosses, final boss and two secret super-bosses.
- [ ] Implement story cinematics and ending.
- [ ] Full balance, accessibility, localization, save migration, performance and regression testing.

## 6. Strict next-task order (avoid duplicate work)

The next assistant must NOT restart the menu, rewrite the combat prototype, re-create the quest journal, or re-add the mobile controls unless a concrete bug is first demonstrated.

Proceed in this order:
1. Read MASTER_PROJECT_RULES.md, README.md, this file, NEXT_CHAT_HANDOFF.md, then the relevant canonical docs.
2. Inspect current repository tree and latest commit; fetch actual scenes/scripts referenced below.
3. Re-run current CI on the latest code commit and inspect failures. Do not cite an old run as current.
4. Trace the existing first-slice flow across the current party-selection, game-session/save, campaign-world/checkpoint, journal/objective, mobile-controls, combat and main-menu scripts/scenes.
5. Produce a verified bug list with file/function references. Do not edit until a real defect is identified.
6. Fix the highest-priority confirmed defect with a small change; add/adjust a regression check where practical.
7. Re-run CI; record exact commit and run result here and in README.
8. Only after the slice is stable, proceed to Android export setup and an actual phone test.

## 7. Definition of done for the first phone test

The first test build is ready only when all are true:
- [ ] A reproducible Godot project state exists at a named commit.
- [ ] Latest CI passes on that commit.
- [ ] Android export succeeds and produces an actual APK artifact.
- [ ] APK installs and opens on the target phone.
- [ ] The player can complete the first slice using touch controls only.
- [ ] Party selection, combat victory/defeat, rewards and save/resume work without blocking defects.
- [ ] No new canonical content has been invented to fill gaps.
- [ ] Known limitations are documented and shown to the user.

## 8. How to update this tracker

- Update checkboxes only after inspecting actual files or test results.
- Record commit SHA and workflow run ID for CI.
- Record APK artifact path/release URL and device model/Android version only after confirmed.
- Keep planned/design tasks unchecked until implemented.
- Never mark “done” based solely on an assistant saying it was done in chat.

## Development activity log

Read and append to [DEVELOPMENT_LOG.md](DEVELOPMENT_LOG.md) at the end of every work session. It records files inspected/changed, commit SHA, checks run, remaining issues and the next task. Never repeat a feature without checking this log and the current code first.

## Latest user-confirmed device/editor test (2026-12-08)

The user reports that pressing Run in Godot Android Editor 4.8.rc1 successfully launched the existing main menu and it looked good. This verifies **main-menu launch only**. It does not verify campaign-world gameplay, touch joystick movement, party selection, combat, save/resume, Android export or APK installation. Keep the full first-phone-test checklist unchecked until those are tested.

## Small main-menu consistency fix (2026-12-08)

The Continue button's stale “HİKÂYE KAYDI YAKINDA” placeholder caption was changed to “DEVAM ET” in `scenes/main_menu.tscn` (commit `5275f46c2c0d89b73e4a944b718ad111a7574bdf`). Existing Continue logic was not rewritten. Scene text was re-fetched and verified; CI for this code commit is not yet confirmed, and the new caption has not yet been retested on the user's phone. See `DEVELOPMENT_LOG.md`.
**CI result:** GitHub Actions run `48061290425` completed successfully on code commit `5275f46c2c0d89b73e4a944b718ad111a7574bdf`. Resource import, main-menu run and all prototype-screen smoke tests passed. This is automated headless CI, not a real-device retest of the changed label or full gameplay.

## Battle reward persistence hardening (2026-12-08)

The one-time battle reward claim was made safer: the claim marker is now added before the existing reward function saves, so reward amounts and the claim marker persist together. Added `tests/reward_claim_idempotency.gd` for first claim, duplicate claim, and duplicate-after-reload checks, and added it to `.github/workflows/godot-check.yml`. Commits: code `487d36aae7c65ae50857a0faa61ea461f5396ad2`; test `ba4e035b82e83c839a94af27212459168b365bcf`; workflow `9967b16a899377b7f3144add73995bd04a00baa6`. CI run `48062275478` was still in progress at last check; regression is NOT yet marked passed. No art/APK/device changes.
**Final CI verification:** Run `48062275478` completed with `success` on workflow commit `9967b16a899377b7f3144add73995bd04a00baa6`. The new one-time reward persistence regression test passed, as did resource import, main-menu run and all existing prototype-screen smoke tests. This is headless CI only; no new Android device test or APK export was performed.

## New-campaign validation safety fix (2026-12-08)

Starting a new campaign now validates exactly three unique unlocked heroes before clearing the old checkpoint/story flags. Invalid selections preserve the current saved progress; a valid trio resets the campaign state and saves once. Added `tests/new_campaign_validation.gd` and wired it into CI. Commits: session `d99c4a0c48a52972abfac70debb06c3d35477047`, party UI `23582c027722e56901f1b51e775ef7868a6dade0`, test `c0cf49f9c669711225501a2ce5df8694be646ef8`, CI `ebbeee68949ddb59fca9aa617bf73911e5f85d70`. CI run `48070880341` was still in progress at last check; new regression remains unverified until it finishes. No APK/device test.
**Final CI verification:** Run `48070880341` completed successfully on workflow commit `ebbeee68949ddb59fca9aa617bf73911e5f85d70`. Both the battle-reward idempotency test and the new-campaign validation/progress-preservation test passed, along with resource import, main-menu run and all prototype-screen smoke tests. This is headless CI; no new Android device test or APK export was performed.

## Checkpoint quest-flag restoration fix (2026-12-08)

Loading a valid campaign checkpoint now restores quest flags that are missing from the top-level story dictionary, while preserving explicit top-level values (including `false`). Added `tests/checkpoint_quest_flag_migration.gd` and wired it into CI. Commits: code `8683e1a90458bc3f6ddbaa0366f93ab8fec3a4f9`; test `b640dccc563ccd38b157eef54cced1b969ecbf2b`; workflow `c76e53bb2c7576c58677c71d12292935da003c39`. CI run `48072154891` was in progress at last check; the new regression is not yet marked passed. No device test or APK export.

**Checkpoint quest-flag migration verified:** GitHub Actions run `48072154891` completed successfully on workflow commit `c76e53bb2c7576c58677c71d12292935da003c39`. The legacy checkpoint-flag restoration regression and all existing automated tests passed. This is headless CI only, not a phone test or APK export.

## Campaign checkpoint round-trip test (2026-12-08)

Added `tests/campaign_checkpoint_roundtrip.gd` to verify valid checkpoint persistence, defensive copying of quest flags, rejection of invalid checkpoint updates without overwriting the current checkpoint, and save/load round-trip. Added to `.github/workflows/godot-check.yml`. Test commit `c8dd5b061e54eed28fa67162e2f8f2d14847f8ff`; workflow commit `7cb45aaf824e84c4dfe8807c378c1f18c9b324a7`. CI run `48073951133` was in progress at last check; do not treat as passed until complete. No game code/assets/device build changed.
**Checkpoint round-trip CI verified:** Run `48073951133` completed successfully on workflow commit `7cb45aaf824e84c4dfe8807c378c1f18c9b324a7`. The new test for checkpoint save/load, defensive copying and invalid-update protection passed, along with all existing regression and smoke tests. This is headless CI only; no Android phone test or APK export.

## First-slice transition audit (2026-12-08)

Inspected the current Ash Pass encounter trigger, Keeper/Inscription touch interactions, combat victory/reward/return and defeat/retry paths, checkpoint restore/save and latest CI. No new reproducible defect was confirmed; no gameplay code changed. Latest checked CI: run `48074566222`, commit `5ed1a52b816980ae7f13ef176ea748d1ffd01d83`, success. Headless CI only. Next: targeted phone-aspect-ratio layout/touch HUD audit, preserving the already approved orientation and touch controls.


## Latest repository and CI recheck (2026-12-08)

- Latest `main` commit inspected: `f84a71d58d4dfe628c65c14f770a85cae861ce90`.
- Latest Actions run: `48077839494`, `success`. It passed resource import, main-menu run, reward idempotency, new-campaign validation, checkpoint quest-flag migration, checkpoint round-trip and prototype-screen smoke tests.
- The combat HUD source audit confirms a potential short-viewport overflow risk: the current single vertical stack includes enemy status/intent, target selection, party status, turn text, action controls and battle log. This is a source-level risk only; no device screenshot/test confirms clipping.
- No gameplay code or assets changed during this audit. No Android export, APK or full device test was performed. Keep the mobile HUD proposal unapproved until phone-aspect testing demonstrates the exact issue.


## Mandatory continuation checkpoint — 2026-12-08

### Last verified state before this documentation update
- Repository commit: `f2ef25931354014179b61aab10b85c6311da596c`.
- Latest checked GitHub Actions run: `48079759022`, conclusion `success`, on the same commit.
- This is headless CI. It does not prove Android export, APK installation, or complete phone gameplay.

### Last completed task
A source-level combat HUD audit inspected `scripts/combat.gd` and `scenes/combat.tscn`. The current combat screen builds its information and controls in one vertical `VBoxContainer`. Short phone viewports may cause overflow, but clipping has not been demonstrated on a real device. No gameplay/UI code or assets were changed.

### Current outstanding work
- [ ] Run the combat scene in Godot Android Editor and inspect the actual phone layout.
- [ ] If a specific clipping, overlap, readability or touch-target defect is confirmed, describe the minimal fix and obtain user approval before editing.
- [ ] Integrate original/licensed visual assets in controlled, approved batches.
- [ ] Complete Android export and produce a real APK.
- [ ] Install and test the APK on the user's phone.
- [ ] Validate the first playable slice end-to-end with touch controls, combat, rewards and save/resume.

### Permanent work-session rule
Before each session, check the live GitHub repository, current commit, latest Actions run, this tracker, `README.md`, `MASTER_PROJECT_RULES.md`, `NEXT_CHAT_HANDOFF.md` and `DEVELOPMENT_LOG.md`. Ask for permission before repository/game changes. At the end of every approved session, record inspected/changed files, exact work, commit(s), test results, untested areas, remaining work and the exact next task in `DEVELOPMENT_LOG.md`; refresh this tracker and handoff, and update README when the verified project checkpoint changes. Verify all writes by fetching the files again. Never report unverified work as complete.


## 2026-12-08 — Mobile interaction button input routing

- [x] Diagnosed source-level touch routing conflict: full-screen MobileControls root changed from scene IGNORE to script STOP at runtime.
- [x] Narrow fix committed: MobileControls root now keeps GUI mouse/touch routing transparent (IGNORE); joystick continues using its existing raw touch input path.
- [x] Added tests/mobile_controls_touch_routing.gd and wired it into CI.
- [ ] Verify CI run for workflow commit 7df36e1b820e6e6a1591fb64aa54726f6a223927.
- [ ] User retests KONUŞ and İNCELE on Android using the updated project.
- [ ] If the button works, verify dialogue text, close/reopen, quest flag progression, and inscription-to-keeper turn-in.

Commits: code 15421c9903cf761fe45d4500961bcac28efdc6cd; regression test 7c44e667ba6994b03f8bee3d4ceb06e3682ce52f; CI workflow 7df36e1b820e6e6a1591fb64aa54726f6a223927. No device retest or APK export yet.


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


## Asset source review update — 2026-12-08

- [x] Re-read the repository's actual `ASSET_SOURCES.md` and the character, environment and UI plans before adding sources.
- [x] Confirmed the list is a useful starter shortlist, not a production-complete library.
- [x] Recorded supplementary candidates: Kenney Particle Pack (2D particle textures only), Kenney Interface Sounds, Kenney Music Jingles (short event cues only), and Google Fonts as a discovery source restricted to individually verified SIL OFL 1.1 font families.
- [x] Confirmed Quaternius Universal Animation Library was already in the source list; it remains a candidate and should be sample-tested before researching another animation pack.
- [ ] Select and verify a complete looping background-music source.
- [ ] Select final-quality 3D VFX sources or build original Godot effects after the first region's core loop is stable.
- [ ] Select final character art/animation only after representative rig, materials, style and Android performance checks.
- [ ] Download/import any candidate (requires explicit user approval first).
- [ ] Preserve exact license files/attribution and update integration status after verification.

All newly listed sources remain **RESEARCHED CANDIDATES / DISCOVERY REFERENCES — NOT DOWNLOADED OR IMPORTED**. No game code, scenes, assets or canon changed in this source review.


## 2026-12-08 — Strict visual-quality asset cleanup

- [x] Checked the live source list and character/environment/UI plans.
- [x] Confirmed no third-party candidate assets were imported; no in-game junk assets needed deletion.
- [x] Demoted Quaternius low-poly/stylized character, outfit and environment packs to technical/greybox/background use only unless an actual sample passes the visual bar.
- [x] Marked Kenney Particle Pack and generic UI packs as not approved for final VFX/UI identity; jingles and interface sounds are audition-only placeholders.
- [x] Excluded Cenji low-poly winter pack pending license and quality proof.
- [x] Kept Poly Haven/ambientCG as supporting PBR/HDRI sources only; Amompharetus primary and AnnoMotion secondary UI candidates remain unapproved.
- [ ] Find genuinely high-quality $0 character/hero art and animation.
- [ ] Build and review a representative Kül Geçidi environment sample.
- [ ] Review UI candidates at phone resolution.
- [ ] Select complete background music and polished 3D VFX only after quality review.
- [ ] Obtain explicit user approval before any download/import.

Documentation only: no gameplay code, scenes, assets or canon changed. CI is not green on the recent documentation commits; see the latest Actions run and DEVELOPMENT_LOG.md. The existing Waystone Keeper regression-test failure remains a separate blocker.
