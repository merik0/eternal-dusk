# Eternal Dusk

An original dark-fantasy 3D RPG project built with Godot 4, designed mobile-first.

## New-chat mandatory instruction

**Before doing any work, every AI assistant must read [MASTER_PROJECT_RULES.md](MASTER_PROJECT_RULES.md), then this README, then [NEXT_CHAT_HANDOFF.md](NEXT_CHAT_HANDOFF.md), and the relevant canonical design documents.** It contains the non-negotiable rules against changing the user's design, the mobile-first requirement, canonical gameplay decisions, new-chat workflow, and links to all design documents. If a chat summary conflicts with the repository, the repository is authoritative. Never invent features or claim unverified implementation/testing. The handoff file records the latest verified checkpoint and next safe steps; it does not override the master rules or canonical design.

## Current project status

**Early prototype and pre-production.** The repository contains a small Godot project foundation, a basic main menu, a basic 3D player/controller and mobile-control scene, plus extensive design documents. The full RPG is not yet playable as a complete game.

## Latest verified automated checkpoint

- Last checked commit: `4507eaeeb627936d48dfdf05b636bf5802327c88`.
- GitHub Actions run `48115466492` completed successfully on 2026-12-08. All 12 workflow steps passed: resource import, main-menu run, mobile touch-routing regression, Waystone Keeper quest progression, one-time battle rewards, new-campaign validation, checkpoint quest-flag restoration, campaign checkpoint validation/save roundtrip, and prototype-screen smoke tests.
- This is headless automated CI only. It does not verify Android export, real-phone controls/performance, or the full gameplay flow on a device. No Android APK or full phone gameplay test is claimed.
- Recheck the latest run after every new code commit; this checkpoint is not a permanent status guarantee.

## Engine and target

- Godot 4
- 3D
- Android / mobile-first target
- GL Compatibility renderer as the initial baseline
- Turn-based combat design with three active heroes selected from a roster of six

## Canonical gameplay rules

These are fixed project decisions and must be preserved across future chats and implementation work:

- The playable roster contains **six heroes**.
- The active battle party contains **exactly three heroes** at a time.
- The player chooses three from the six available/recruited heroes; the other roster members are not active combatants in that encounter.
- Some heroes begin locked and are recruited through the campaign or other planned unlock conditions; the full roster is not automatically available at the start.
- Do not change the three-active-hero rule or the six-hero roster without explicit approval.

## Source and asset continuity

- Keep all researched asset sources, exact pack URLs, license notes, import status and attribution requirements in `ASSET_SOURCES.md`.
- Keep story, systems and progression decisions in their corresponding design documents listed below.
- When continuing work in a new chat, read this README and the relevant design/source documents before changing project decisions.
- A source listed as a candidate is not an integrated asset. Only mark it integrated after its files and license are present in the repository and verified.
- In every new chat, read `ASSET_SOURCES.md` and the relevant character/environment/UI asset plans before searching elsewhere. Use the existing shortlist first, check the actual publisher pages and exact licenses, and add researched sources/gaps back to GitHub. New sources are proposals only; do not import/download without explicit user approval.
- Current shortlist gaps and additions are recorded in `ASSET_SOURCES.md`: the existing Quaternius animation library remains a candidate; supplementary particle textures, interface audio, short music cues and font discovery sources have been added. Background music and final-quality 3D VFX/character art still need proper selection.

## Approved visual direction (2026-12-08)

The user approved reference image 1 and asked for an Expedition 33-like visual feel. This is a high-level mood/presentation reference only: cinematic atmospheric semi-stylized 3D dark fantasy, expressive original characters, detailed materials, dramatic lighting, environmental depth and readable polished combat presentation. Do not copy Expedition 33 characters, creatures, costumes, settings, story, dialogue, UI, assets, animations or distinctive designs. Preserve Eternal Dusk's original art direction and optimize for Android. This is a design target only; it does not mean finished art/assets are already implemented.

## Implemented project foundation

These files exist in the repository as starter implementation:
- `project.godot` — Godot project configuration
- `scenes/main.tscn` — startup scene
- `scenes/player.tscn` and `scripts/player_controller.gd` — basic 3D player/controller foundation
- `scenes/mobile_controls.tscn` and `scripts/mobile_controls.gd` — mobile control foundation
- `scenes/main_menu.tscn` and `scripts/main_menu.gd` — main menu, settings, and skill-tree navigation foundation
- `scenes/skill_tree.tscn` and `scripts/skill_tree.gd` — interactive six-hero skill-tree screen with three branches per hero
- `scenes/equipment.tscn` and `scripts/equipment.gd` — starter inventory, four gear slots, equip/unequip and upgrade UI
- `scripts/game_session.gd` — local JSON save/load for party, hero progression, skill nodes, currencies, inventory, equipped gear and upgrade ranks
- `scenes/combat.tscn` and `scripts/combat.gd` — first turn-based combat prototype with six hero kits, three active party slots, enemy turns, skills, guard and win/loss/retry flow; expanded with six hero elements, enemy elemental weaknesses, a break/stagger gauge, ultimate charge and six distinct ultimate abilities; now includes Hunter/Channeler/Warden enemy roles, a charging interruptible area spell, ally shields, dynamic target selection and the two-phase Oath-Eater boss encounter
- `assets/ui/eternal_dusk_emblem.svg` and `assets/ui/main_menu_backdrop.svg` — initial UI graphics
- `.github/workflows/godot-check.yml` — automated project-check workflow configuration

The combat prototype is an early playable-system implementation using placeholder UI and values; it is not yet visually finished or runtime-verified. The current slice also awards shared XP, Soluk Akçe and Yankı Kristali after the Oath-Eater encounter, uses one shared roster level up to 60, grants one shared Skill Point at even levels and applies skill-tree bonuses. Each hero now has a six-node, three-branch skill tree; unlocked bonuses affect combat stats and active skill damage/healing. Local JSON saving stores party selection, shared level and Skill Points, currencies, unlocked skills, inventory, equipment and one-time reward claims. The first campaign-world slice now includes the Ash Pass scene, a basic environment dressing pass, a checkpoint trigger, saved region/scene/position/quest-flag data, and a Continue route that requires a valid saved scene. The selected three-hero party now enters Ash Pass after confirmation. Ash Pass now includes touch-first on-screen interactions for the Waystone Keeper and Ancient Inscription, a saved objective to discover the Ancient Inscription, a quest journal, a gated first encounter trigger, and a victory route back to the region. No keyboard key is required for these interactions. The encounter temporarily reuses the existing Oath-Eater combat prototype rather than a bespoke regional enemy fight. The combat prototype now also displays a dedicated victory/defeat summary with the XP, currencies and fixed equipment rewards returned by the existing reward-claim functions. These are prototype foundations: there is not yet a complete quest loop, robust world-state restoration, finished art, or verified mobile gameplay. The existence of these starter files does not by itself prove that the project runs correctly on a device. Runtime and Android export testing are still required.

## Design and pre-production documents

- `MAIN_STORY_AND_LORE.md` — connected world lore and main-story foundation
- `STORYBOOK_NARRATIVE.md` — beginning-to-ending story told in book form
- `MAIN_QUEST_SCRIPT.md` — 12 main missions with objectives, dialogue, boss progression, rewards and implementation requirements
- `SIDE_QUESTS_AND_NPCS.md` — 18 regional side-quest chains, hub and regional NPCs, six companion quest arcs, fixed rewards and quest-system requirements
- `DUNGEON_DESIGN.md` — six detailed regional dungeons with room flows, puzzles, mini-bosses, fixed rewards, optional challenges and Godot implementation checklist
- `OPENING_CINEMATIC.md` — opening cinematic script, dialogue, shot plan and gameplay handoff
- `CINEMATIC_PRODUCTION_PLAN.md` — six-mark reunion, final journey, Sovereign reveal, final phase transition, ending, post-credits scene and six companion cinematic scripts with Godot implementation checklist
- `CHARACTER_ROSTER.md` — six playable hero concepts and party rules
- `WORLD_MAP_AND_REGIONS.md` — six-region world and route design
- `ENEMIES_AND_BOSSES.md` — enemy, elite and boss design targets
- `SECRET_BOSS_DISCOVERY.md` — optional super-boss discovery and reward rules
- `ECONOMY_DESIGN.md` — currencies and economy
- `PROGRESSION_AND_EQUIPMENT.md` — levels, skills and equipment systems
- `EQUIPMENT_REWARDS.md` — planned equipment and reward distribution
- `EQUIPMENT_AND_LOOT.md` — implemented starter equipment/loot prototype and remaining work
- `ASSET_SOURCES.md`, `CHARACTER_ASSET_PLAN.md`, `ENVIRONMENT_ASSET_PLAN.md`, `UI_ASSET_PLAN.md` — asset sourcing and production plans

Design documents describe intended content. They are not equivalent to implemented game systems, finished 3D assets, recorded cinematics, or tested gameplay.

## Major work still required

1. Complete and verify the Godot startup project on an actual compatible runtime.
2. Expand the Ash Pass prototype into a playable region, then build the hub and remaining five regions, traversal, interactions and robust world save/load.
3. Create or integrate original/licensed character, enemy, environment, animation, VFX and audio assets.
4. Expand and validate the first turn-based combat prototype: target selection, full enemy intent, status effects, animations, bosses, rewards and balance.
5. Implement the six-hero roster, recruitment, shared progression, equipment, relics, currencies and merchants. The first skill-tree, shared progression/save, starter equipment and one-time fixed battle reward slices exist, but need Godot validation, broader campaign save data and full quest/dungeon/boss loot integration.
6. Implement main quests, side quests, NPCs, dungeons, companion scenes and boss encounters.
7. Turn the opening and ending scripts into real-time in-engine cinematics with camera work, animation, subtitles and sound.
8. Add mobile UI, accessibility options, performance optimization and device testing.
9. Test the full game, fix bugs, prepare Android builds, store assets, privacy disclosures and Play Store release materials.

## Development approach

Work in small, verifiable stages. Keep design plans clearly separated from implemented features. Do not call a feature complete until it exists in the project and has been tested.

## User-confirmed Android editor test (2026-12-08)

The user successfully pressed Run in Godot Android Editor 4.8.rc1 and reported that the existing main menu launched and looked good. This is a main-menu-only test, not a complete gameplay, touch-control, save/resume, export or APK verification. See `DEVELOPMENT_LOG.md` for the inspected flow and next task.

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

## Latest verified CI and first-slice audit (2026-12-08)

Latest checked GitHub Actions run: `48074566222` on commit `5ed1a52b816980ae7f13ef176ea748d1ffd01d83` — completed successfully. A source-level audit traced the current Ash Pass encounter start, combat resume, victory/reward completion, return-to-region, defeat/retry and checkpoint save/restore paths. No additional reproducible defect was confirmed, so no gameplay code was changed in that audit. CI is headless only; no Android export or real-phone gameplay test is claimed. See `DEVELOPMENT_LOG.md` and `NEXT_CHAT_HANDOFF.md` for details.


## User-requested improvement proposals (2026-12-08)

Non-approved suggestions are tracked in [IMPROVEMENT_PROPOSALS.md](IMPROVEMENT_PROPOSALS.md). The current combat HUD source audit found a potential short-phone-viewport layout risk: its information, party status, action buttons and battle log are arranged in one vertical stack. This is not yet a confirmed device bug. No gameplay code or assets changed; the next step is phone-aspect testing before any HUD redesign.


## Latest repository and CI recheck (2026-12-08)

- Latest `main` commit checked: `f84a71d58d4dfe628c65c14f770a85cae861ce90` (`docs: add readability proposal`).
- Latest GitHub Actions run checked: `48077839494`, completed successfully on that commit. Resource import, main-menu run, battle reward idempotency, new-campaign validation, checkpoint quest-flag migration, checkpoint round-trip and prototype-screen smoke tests all passed.
- Combat HUD source audit: `scripts/combat.gd` builds enemy status/intent, target buttons, party status, turn description, result summary, five 48px action buttons and battle log in one vertical `VBoxContainer`. This confirms a short-viewport layout risk, not actual clipping on a phone. No layout or gameplay code changed; test the combat screen at phone aspect ratios before deciding on a redesign.
- CI is headless only. No Android APK export or full real-device gameplay test is claimed.


## Latest verified continuation checkpoint (2026-12-08)

- Repository checkpoint before this documentation update: `f2ef25931354014179b61aab10b85c6311da596c`.
- Latest checked GitHub Actions run: `48079759022`, completed successfully on that commit. This is headless CI only.
- Latest source audit: the combat HUD is a vertical stack of enemy information/intent, target selection, party status, turn/result labels, action buttons and battle log. Short phone viewport overflow is a potential risk, not a confirmed device bug.
- No gameplay code, art or assets changed in that audit.
- Next step: inspect the combat scene at the user's actual phone aspect ratio in Godot Android Editor. Do not redesign the HUD unless a concrete issue is demonstrated and the user approves the proposed change.
- Android export, APK creation/installation and full real-device gameplay testing remain outstanding.

**Continuity rule:** Every new chat must check the live GitHub repository and latest CI before continuing. The assistant must ask permission before making project changes. At the end of every approved work session, it must record inspected/changed files, exact work, commit SHA, checks/results, untested areas, remaining issues and next task in `DEVELOPMENT_LOG.md`, and refresh `PROJECT_PROGRESS.md` and `NEXT_CHAT_HANDOFF.md` (plus this README when the verified project checkpoint changes). It must fetch the files again to verify every claimed write. See `MASTER_PROJECT_RULES.md` for the binding workflow.


## Latest verified project work — 2026-12-08 — Touch routing fix pending verification

The user reported that KONUŞ appears beside the Waystone Keeper but tapping it does not open dialogue. Source inspection found the full-screen MobileControls Control was configured IGNORE in its scene but overwritten to STOP in _ready(), potentially consuming GUI button touches. Narrow fix committed in scripts/mobile_controls.gd (STOP → IGNORE), with regression test tests/mobile_controls_touch_routing.gd and CI wiring in .github/workflows/godot-check.yml.

Commits: code 15421c9903cf761fe45d4500961bcac28efdc6cd; test 7c44e667ba6994b03f8bee3d4ceb06e3682ce52f; workflow 7df36e1b820e6e6a1591fb64aa54726f6a223927. CI for the workflow commit has not yet been checked; no Android retest/APK is claimed. Next: inspect Actions, then provide the updated project for the user's phone retest.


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
