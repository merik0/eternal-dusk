# Eternal Dusk — Equipment & Loot Prototype

## Current implementation status

This is the first small code prototype of the equipment loop, not the full equipment collection described in the design documents.

Implemented in Godot project files:
- Inventory list with twelve starter/test items.
- Six character-compatible starter weapons.
- One shared starter armor and two starter accessories.
- Four equipment slots per hero: weapon, armor, accessory I, accessory II.
- Compatibility checks prevent equipping another hero's signature weapon.
- Equipping does not consume the item; the same owned gear can be moved between heroes. A physical item cannot be equipped in two slots at once.
- Unequip action.
- Equipment attack and defense bonuses are applied to the current combat prototype.
- Item upgrade ranks from 0 to 5, with previewable costs in the UI label.
- Purchases use Soluk Akçe and Yankı Kristali.
- Inventory, equipped slots, upgrade ranks, currency balances and one-time reward claims are included in local JSON save data.
- The Oath-Eater test encounter grants a one-time fixed Keskinlik Yüzüğü reward; it is recorded so a retry cannot grant it again.

## Starter/test item catalogue

| Item | Type | Rarity | Bonus |
|---|---|---|---|
| Yemin Kılıcı | Weapon | Common | +4 attack |
| Arşiv Odağı | Weapon | Common | +3 attack |
| Alacakaranlık İkizleri | Weapon | Common | +5 attack |
| Kırağı Mızrağı | Weapon | Common | +4 attack |
| Demir Ezici | Weapon | Common | +6 attack |
| Peçe Bıçağı | Weapon | Common | +4 attack |
| Gezgin Zırhı | Armor | Common | +5 defense |
| Yemin Yüzüğü | Accessory | Common | +2 attack |
| Siper Tılsımı | Accessory | Common | +3 defense |
| Keskinlik Yüzüğü | Accessory | Uncommon | +4 attack |
| Derin Muhafız | Accessory | Uncommon | +6 defense |
| Yankı Kolyesi | Accessory | Rare | +5 attack, +5 defense |

The first six weapons are starter prototypes assigned to their matching hero. The remaining three Common pieces are granted as starter inventory. The three shop/test items are catalogue entries, not automatically granted.

## Upgrade rule in this prototype

- Maximum upgrade rank: 5 for every item.
- Kor cost: 250 + 250 × current rank.
- From rank 2 onward, each upgrade also costs one Yankı Kristali.
- Each rank adds +1 to each positive stat on the item.
- This is an initial prototype rule and will be balanced after runtime tests.

## Important remaining work

- Replace this small test catalogue with the planned full collection: 36 weapons, 24 armor pieces, 48 accessories and 18 relics.
- Align the six-node prototype trees with the Core / Technique / Synergy branch design and each hero's distinct identity.
- Add equipment icons, rarity frames, compare screen, filters, sorting and mobile touch polish.
- Add fixed reward tables for quests, dungeons, bosses and exploration chests.
- Implement actual loot pickup and reward presentation in the world.
- Add character-specific build presets and camp-only equipment changes.
- Verify save migration and all item operations in Godot runtime.
- Implement the planned three saved build presets per hero and camp-only loadout changes.
- Reconcile progression implementation with the design baseline: shared roster level 1–60 and milestone skill points. Current prototype still has per-hero level 1–50; do not treat this mismatch as resolved yet.

## Related files

- `scripts/game_session.gd`
- `scripts/equipment.gd`
- `scenes/equipment.tscn`
- `scripts/combat.gd`
- `PROGRESSION_AND_EQUIPMENT.md`
- `EQUIPMENT_REWARDS.md`
