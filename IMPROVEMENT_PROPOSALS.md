# Eternal Dusk — Improvement Proposals

> These are suggestions, not approved game-design changes. Nothing in this file authorizes implementation. Ask the user before changing gameplay, canon, visuals, or controls.

## Proposal P-001 — Mobile combat layout (2026-12-08)

**Status:** PROPOSED — NOT APPROVED  
**Priority:** High; inspect before expanding combat content.

**Evidence from current source:**
- `project.godot` uses a 1280×720 viewport.
- `scripts/combat.gd` builds the battle screen as one vertical `VBoxContainer` inside a full-screen `MarginContainer`.
- The same vertical stack contains title/round, enemy status and intent, target buttons, party status, turn/skill description, action buttons and the battle log.
- No `ScrollContainer` is created in this combat UI builder.
- Several controls have a 48 px minimum height; labels can wrap, and the party/intent summaries are multi-line.

**Risk:** On shorter phone viewports or when text wraps, the complete stack may exceed the visible height. The source inspection identifies a layout risk, not a confirmed device-specific clipping bug; no screenshot or phone test of the combat screen has confirmed the exact failure.

**Suggested approach if approved:**
1. Test the existing screen on representative short and tall phone aspect ratios in Godot.
2. Keep the three active heroes, target selection and existing action semantics unchanged.
3. Consider a scrollable information area with the primary action controls kept easy to reach.
4. Preserve readable text and comfortable touch targets; verify by running the combat scene on the user's Android phone.

**Acceptance checks:** No clipped essential information; every action and target remains reachable by touch; no keyboard dependency; existing combat smoke/regression checks still pass; real-device result reported separately from CI.

## Proposal P-002 — Staged visual-quality pass

**Status:** PROPOSED — NOT APPROVED  
**Priority:** High, after first-slice flow and mobile usability are stable.

Use the existing `CHARACTER_ROSTER.md`, `ENVIRONMENT_ASSET_PLAN.md`, `UI_ASSET_PLAN.md` and `ASSET_SOURCES.md` as the source of truth. Integrate original, correctly licensed assets in small batches, beginning with one representative environment/character/UI slice. Check style consistency, Android memory/performance and licensing before expanding. Do not copy protected Expedition 33 content and do not label reference assets as integrated until they are actually imported and tested.

## Proposal P-003 — Repeatable Android validation checklist

**Status:** PROPOSED — NOT APPROVED  
**Priority:** High, before claiming a playable phone build.

Create a short device checklist covering startup, party selection, touch movement, interactions, journal, encounter entry, combat actions, victory/defeat return, save/continue, screen scaling and performance. Record each result as not tested / passed / failed, with device and build details. CI success must remain separate from device verification.

## Decision rule

The assistant may identify risks and recommend next steps, but must label every new idea **PROPOSED — NOT APPROVED**. Do not implement or add it to canonical game design until the user explicitly approves it.

## Proposal P-004 — Interface readability and accessibility pass

**Status:** PROPOSED — NOT APPROVED  
**Priority:** Medium; perform after the first-slice mobile layout is verified.

Review text contrast, font scaling, safe-area spacing, touch-target spacing and clarity of combat intent/selection feedback across phone sizes. Preserve the current controls and gameplay meaning. Do not reduce or hide information simply to make the screen fit; validate every change on an actual Android phone.
