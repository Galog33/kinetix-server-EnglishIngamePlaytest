# Equipment acquisition audit (15.40)

## Implemented acquisition and reward handling

- Malunga and the Dread Guardian now offer Bursa Obscura for 55 tentacle pieces. The player explicitly confirms the exchange. Payment and delivery are atomic, with store-inbox delivery if the reward does not fit. The existing ingredient shop and boss-entry prices remain available. [CipSoft, August 6, 2024](https://www.tibia.com/news/?id=7987&subtopic=newsarchive) and [September 10, 2024](https://www.tibia.com/news/?id=8061&subtopic=newsarchive).
- Gerimor grants the vocation-specific Cults of Tibia crown and mystery box together after the final boss. A full inventory or insufficient capacity leaves the reward claim pending. The monk's Sensing Crown (50313) transforms to and from the magical tree (50314) using the existing house furnishing rules. The two IDs were checked against the locally installed 15.40 appearances, including the matching tree flags. [Cults of Tibia](https://www.tibiawiki.com.br/wiki/Cults_of_Tibia_Quest), [Sensing Crown](https://www.tibiawiki.com.br/wiki/Sensing_Crown).
- Adlerauge's loot now includes Stag Shield Refinement Plans (52781, 30 oz). The 5% rate is a provisional community estimate and may need adjustment. [Item data](https://tibia.gg/en/wiki/stag-shield-refinement-plans), [reported loot rate](https://otservers.online/wiki/others/stag-shield-refinement-plans), [independent confirmation of the drop](https://www.tibiaqa.com/38372/how-to-forge-the-refined-stag-shield).
- Cledwyn's recharge uses the same atomic payment and delivery transaction for every supported item, including the newer Flamingo and Swan amulets. Existing two- and five-silver-token prices are preserved.

## Remaining map and quest prerequisites

The installed `otservbr.otbm` and its spawn XML files are older than the item appearance catalog. Declaring a creature or adding an item to `items.xml` does not place the corresponding boss or quest on the map. The original Newhaven coordinate region contains older spawns such as Misguided Thieves; the Muglex goblins in the spawn file occur on Dawnport. The confirmed Isle of Ada coordinates for Adlerauge and the Guard Post have no tile in the installed map. Malunga and Gerimor are present in the NPC spawn file, while the Dread Guardian is managed by the existing Devovorga's Essence mini-world-change script.

| Item family | Remaining work |
| --- | --- |
| Bursa Obscura | Implement the Rise of Devovorga world event and source of tentacle pieces (Spawn of Devovorga and event rewards). The exchange is functional with tentacle pieces already held. [Item source](https://tibiadb.wiki/item/tentacle-piece) |
| Crypt weapons | Draconia boss encounters, quest progression and five distinct rune rewards, then the Dragon Ancestor Spirit's exchange. The appearances identify the runes as 52657–52661. Existing Ice Horror has its rune loot defined, but no verified quest spawn. [Quest reference](https://tibia.gg/en/wiki/the-roost-of-the-graveborn) |
| Refined Stag Shield | Isle of Ada access, Court Warlock/Adlerauge encounters and the forge; the forge requires the base shield, plans and access via Key 7772. Exact forge tile and map prerequisites must be verified before wiring the transformation, to avoid permitting refinement at unrelated anvils. [Refined Stag Shield](https://tibia.gg/en/wiki/refined-stag-shield) |
| Rat equipment, quivers, bags and backpack | Rattica map and quest entry, per-player hex progression, boss reward chests, reward distribution with Greed Marks, and the Greed Monger. Sources describe different reward counts/rates, so these still need reconciliation before implementation. [Quest reference](https://tibia.gg/en/wiki/i-smell-a-rat) |
| Guardian Ring | Newhaven's Protect the Village mission (20 combined Muglex Clan Footmen and Assassins, reward 800 XP and ring); the existing Dawnport spawns are unrelated to this mission. [Newhaven quest](https://tibia.gg/en/wiki/newhaven), [Gustavo](https://tibus.cc/npcs/gustavo-the-guard) |
| Gullet rings | Red Gullet map/access and Boson's Scheme mission/currency exchange; a ring's regional effect is implemented separately. |
| Adventurer Backpack | Targuna/Aragonia's A Long Lost Treasure quest, including the map and treasure chest. [Targuna quest](https://www.tibiawiki.com.br/wiki/Targuna_Quest) |
| Sailor's Backpack | Great Expedition event and its points/rewards. |
| Charred Mask and other recent boss drops | Existing monster loot definitions need their encounters and quest access on the corresponding new map areas. |

No substitute rewards or guessed quest completion flags are introduced. New zones require a compatible, authorized map and spawn data. Missing event logic can be implemented separately against available map content.

## Verification

The Lua integration tests cover the confirmed and cancelled Bursa exchange at both NPCs, insufficient funds, exact payment, duplicate confirmation, the Stag plan's loot registration, house-only tree transformation in both directions, Cledwyn's five-token recharge, and the Gerimor claim with insufficient room followed by a successful claim. They use the locally installed 15.40 item data and isolated game instances.

The full Rust workspace passed **965 tests**, with 0 failures and 510 ignored integration tests. Four targeted content tests passed explicitly.
