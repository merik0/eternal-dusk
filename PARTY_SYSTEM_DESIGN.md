# Eternal Dusk — Party System

## Roster and battle rule
- The full playable roster contains six heroes.
- The player selects three heroes for the active battle party.
- The other three remain available at camp and can be swapped into the active team.
- Battle formations use three active slots; there are no extra hidden combat slots.

## Camp party management
- Show all six heroes with portrait, level, role, and current equipment summary.
- Show three clearly marked active-party slots.
- Tapping a roster hero selects them; tapping an occupied slot can remove or replace that hero.
- Confirm only when exactly three different heroes are selected.
- Save the chosen lineup and restore it when loading the save.
- Story-required temporary restrictions must be clearly explained and must not silently erase the player's saved lineup.

## Variety and balance
- Each hero has a distinct tactical role, but no role is mandatory.
- Build multiple viable combinations rather than a single best trio.
- Party synergy should reward creative combinations without making individual heroes weak outside a specific pairing.
- Encounter design should vary enemy defenses, turn pressure, and battlefield conditions so different combinations can shine.

## Six hero identities
1. **Kael Veyr — The Oathbound:** defense, guarding, controlled counterattacks.
2. **Lyra Venn — The Star Archivist:** recovery, buffs, resource support.
3. **Soren Ashfall — The Dusk Wanderer:** agility, flexible damage, disruption.
4. **Eira Solenne — The Frostbound Seer:** control, slowing, enemy-turn manipulation.
5. **Dain Orvek — The Ironwild:** stagger pressure, heavy impact, risk/reward.
6. **Nym Aurel — The Veilkeeper:** marks, decoys, combo setup.

## First implementation milestones
- [ ] Store six hero definitions as data, not duplicated UI code.
- [ ] Implement selection state with a strict three-unique-heroes rule.
- [ ] Build the six-card / three-slot party screen.
- [ ] Connect confirmation to the battle setup.
- [ ] Persist the chosen lineup in save data.
- [ ] Add camp swapping and validate it on a phone-sized layout.
