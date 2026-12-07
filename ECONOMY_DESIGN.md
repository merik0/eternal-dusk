# Eternal Dusk — Economy & Progression Design

## Design goals
- A fair, earnable-only progression economy. No paid-only heroes, loot boxes, energy timers, or pay-to-win stats.
- Keep currencies distinct: ordinary shopping, crafting, and rare relic rewards must not compete for the same resource.
- Character levels and skill/build points are progression rewards, not shop currencies.
- All six heroes are obtainable through play. Three are available early; the other three join through story chapters or character quests.

## The three currencies

### 1. Soluk Akçe (common currency)
**Earn from:** battles, exploration caches, side quests, selling unwanted gear, and story rewards.
**Spend on:** shop equipment, basic consumables, camp services, and ordinary upgrades.
**Availability:** frequent; the main everyday currency.
**Rule:** never required to unlock a main hero.

### 2. Yankı Kristali (rare upgrade material)
**Earn from:** elite encounters, dungeon chests, major quests, optional bosses, and first-time region discoveries.
**Spend on:** upgrading named/rare equipment, improving relics, and crafting advanced accessories.
**Availability:** limited but renewable through exploration and optional encounters.
**Rule:** no random paid purchase; the player can see the upgrade cost before committing.

### 3. Kadim Mühür (special progression token)
**Earn from:** major story milestones, region story finales, and selected character quests.
**Spend on:** unlocking additional relic slots, opening special training trials, and selected late-game camp upgrades.
**Availability:** rare, milestone-based.
**Rule:** never sell heroes for this currency; it supports meaningful story progression.

## Character progression (not currencies)

### Experience (XP) and levels
- Heroes gain XP from battles and quests; reserve heroes receive a reduced share so the player is not punished for changing the team.
- Level-ups increase core stats and grant a **Yetenek Puanı** at defined milestones.
- XP is not spendable and cannot be bought.

### Yetenek Puanı
- Earned from level milestones and selected story trials.
- Spent in each hero's skill tree to unlock or improve active skills, passives, and team synergies.
- Respec is available at camp for a modest Soluk Akçe fee early on; late-game camp upgrade can make it free.

### Ustalık (hero-specific mastery)
- Each hero gains mastery XP when used in battle, including support actions and defensive play.
- Mastery ranks unlock alternate skill modifiers, passive choices, and cosmetic titles—not raw stats that make unused heroes obsolete.
- Mastery progress is separate per hero, encouraging varied team compositions.

### Build loadouts
- Each hero can save three build presets: e.g. damage, control, and support.
- Changing presets is free outside battle at camp or preparation points.
- Gear, skill choices, and relics define builds; there is no separate paid "build currency".

## Six-hero unlock plan

| Hero | Availability | Unlock condition |
|---|---|---|
| Kael Veyr | Starting hero | Available from the opening |
| Lyra Venn | Starting hero | Available from the opening |
| Soren Ashfall | Starting hero | Available from the opening |
| Eira Solenne | Main-story recruit | Joins after the second major region's main quest |
| Dain Orvek | In-game currency + story encounter | Meet him and complete his introduction mission; then recruit him for **8,000 Soluk Akçe** at camp |
| Nym Aurel | Story + exploration recruit | Find the hidden archive and complete Nym's companion quest in a later region |

All six heroes can be recruited in one normal playthrough. Optional recruit quests remain available after the main story, so no hero is permanently missable. Soluk Akçe is earned through normal gameplay; no hero is locked behind real-money payment. The 8,000 price is an initial balancing target and will be tuned after playtesting.

## Rewards and economy pacing
- Common battles: modest Soluk Akçe and XP.
- Elite battles: increased XP plus a chance for a small crafting-material reward.
- Side quests: meaningful Soluk Akçe, XP, and sometimes Yankı Kristali.
- Dungeon completion: guaranteed upgrade materials or a relic reward.
- Major story milestones: Kadim Mühür, a new recruit, or a major camp feature.
- Optional bosses: high-value crafting rewards and unique equipment, never mandatory character unlock currency.

## Shop and camp services
- General merchant: consumables and basic equipment for Soluk Akçe.
- Smith: equipment upgrades using Soluk Akçe plus materials.
- Relic artisan: advanced relic upgrades using Yankı Kristali.
- Camp trainer: skill respec and training trials.
- Camp quartermaster: manage the three active battle slots and save three presets per hero.

## Anti-grind and fairness rules
- Main story progression must not require repetitive farming.
- Side content should make progression smoother, not mandatory.
- Avoid random gear boxes; important gear has known sources.
- Reserve heroes gain reduced XP and can be caught up through quests/training.
- Currency rewards and upgrade prices must be tuned through playtesting; values are intentionally not hard-coded in this design document.
- No real-money currency is planned for the core game.

## Current implementation status
This document defines the intended design. It is not yet implemented in gameplay code. Economy values, reward tables, shops, recruit flags, XP curves, skill trees, and save integration must be implemented and tested in later stages.
