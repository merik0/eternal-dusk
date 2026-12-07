# Eternal Dusk — Character Progression, Skills & Equipment

## Progression baseline
- Initial level cap: **60** for the first complete release.
- XP is earned from combat, quests, exploration milestones, and boss victories; it is never spent.
- The account has **one shared Hero Level** for the entire roster. All six heroes always use this same level; individual hero levels do not exist.
- XP earned by the active trio advances the shared Hero Level. Every unlocked and future-recruited hero automatically matches it.
- There is no reserve-hero XP penalty and no need to grind newly recruited heroes separately.
- Story chapters and region difficulty are tuned around expected level ranges, but side quests are not mandatory level gates.
- Level cap and XP curve are initial design targets and must be tuned after playable combat tests.

## Level milestone rewards
- Every level: modest core-stat growth (exact stat curve remains to be implemented).
- Levels **2, 4, 6 ... 60**: one shared Skill Point (30 total by level 60).
- Levels **10, 20, 30, 40, 50, 60**: a small mastery milestone reward or new build modifier choice.
- Major character quests can grant one additional Skill Point, with a limited number of such rewards so skill trees remain balanced.
- No stat points are bought with real money or ordinary currency.

## Skill tree structure
Each hero has three themed branches. The current code prototype has six nodes per hero and a shared Skill Point pool, but its node themes/effects still need redesign to match these intended identities:

- **Core branch:** improves the hero's signature role and unlocks reliable foundational abilities.
- **Technique branch:** adds tactical options, status effects, timing bonuses, and alternate skill effects.
- **Synergy branch:** improves teamwork, combo setup, support interactions, and reactions with other heroes.

Skill nodes use Skill Points, have visible prerequisites, and show exact effects before purchase. A basic active skill set is available early; deeper nodes unlock through level milestones and story progress. Each hero's tree is unique in effects and presentation, not just renamed copies.

## Build presets
- Each hero has **3 saved loadouts**.
- Loadouts store selected skills, equipment, and relics.
- Players can change loadouts freely at camp and designated preparation points, never during a battle.
- Build respec is available at the camp trainer for a modest Soluk Akçe fee; the first respec is free.
- No separate build currency exists.

## Equipment slots
Each hero has four equipment slots:
1. **Weapon** — primary combat identity and weapon-specific effects.
2. **Armor** — defensive stats and protective effects.
3. **Accessory I** — a passive bonus or utility effect.
4. **Accessory II** — a second accessory slot for build variety.

### Planned equipment content volume
These are content targets for the full game, not claims that the items already exist:
- **36 unique weapons** across the roster, including signature weapons and alternative builds.
- **24 armor pieces** with different defensive and tactical effects.
- **48 accessories** so two accessory slots can support many combinations.
- **18 relics** in the separate relic system.

### Equipment families
Weapon families will be character-compatible rather than forcing every hero to use every weapon:
- One-handed blades and paired blades.
- Heavy weapons.
- Polearms and spears.
- Arcane focuses and spell tools.
- Ranged / precision weapons.
- Special or hybrid weapons unique to certain heroes.

Armor families:
- Light armor.
- Medium / travel armor.
- Heavy armor.
- Arcane robes and reinforced robes.

Accessory families:
- Rings.
- Amulets and pendants.
- Charms and talismans.
- Belts and utility trinkets.
- Defensive seals.
- Tactical / skill-enhancing ornaments.

The planned totals count unique item designs, not color variants. Some items may be usable by several heroes; signature items remain hero-specific.

Relics are a separate shared progression system, not a fifth ordinary equipment slot. The player earns relic capacity through story milestones and spends Kadim Mühür on selected camp/relic progression unlocks.

## Equipment rarity
- **Common:** simple early-game equipment; dependable baseline stats.
- **Uncommon:** one modest special property.
- **Rare:** stronger stats and one meaningful build effect.
- **Epic:** distinctive effects that can change a skill interaction or team strategy.
- **Legendary:** unique named equipment with a signature effect and a known acquisition source.

Rarity must not be a substitute for interesting design. A lower-rarity item with a useful synergy can remain viable. No random loot boxes; important named gear has a fixed source such as a quest, chest, dungeon reward, or boss.

## Upgrade rules
- Ordinary upgrades: Soluk Akçe plus common materials.
- Advanced named gear and relic upgrades: Yankı Kristali plus appropriate materials.
- Kadim Mühür is reserved for major relic/camp progression milestones, not routine gear repairs.
- Upgrade previews show the exact stat/effect change and full cost before confirmation.
- Avoid endless upgrade tiers; each item has a small, clearly visible number of upgrade ranks.

## Six distinct hero tree identities
- **Kael Veyr:** Oath / Guard / Counter — protection, guard timing, controlled retaliation.
- **Lyra Venn:** Archive / Resonance / Renewal — recovery, buffs, resource support, spell interactions.
- **Soren Ashfall:** Pursuit / Feint / Rupture — speed, evasion, marks, precision strikes.
- **Eira Solenne:** Frost / Stillness / Fracture — control, slow effects, turn manipulation, brittle-state setups.
- **Dain Orvek:** Breaker / Resolve / Tremor — stagger pressure, heavy impact, risk-reward attacks.
- **Nym Aurel:** Veil / Echo / Misdirection — decoys, debuffs, turn-order tricks, tactical setup.

## Balance and accessibility rules
- Every hero remains useful in multiple party combinations; no single required trio.
- Bosses should reward different strategies, not demand one specific hero.
- Skill descriptions use clear values and explain status duration/chance.
- Players can inspect enemy traits and their own build before committing to a fight.
- Reserve heroes receive catch-up XP and can be trained through camp activities.
- No paid XP boosts, paid skill points, or premium-only gear.

## Implementation alignment — 7 Dec 2026
- Prototype code now uses one shared roster level capped at 60 and one shared Skill Point pool.
- Prototype awards one Skill Point at even levels, matching the 2–60 milestone schedule.
- The prototype skill trees currently have six nodes per hero; their themes/effects are a first pass and do not yet implement all Core/Technique/Synergy mechanics described above.
- Prototype equipment UI currently supports 12 test items, four slots, equip/unequip, purchase and rank 0–5 upgrades. The full planned catalogue remains unimplemented.
- Prototype save data includes shared progression, currency, skill unlocks, inventory, equipped items, upgrade ranks and claimed fixed rewards.
- These systems have not yet been validated in the Godot runtime. The design values remain subject to playtesting.
