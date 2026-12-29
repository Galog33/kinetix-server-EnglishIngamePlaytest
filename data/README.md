# Game content

Everything the server uses is stored in this directory. `config.toml` specifies its location and the map name.

| Directory | Contents |
|---|---|
| `scripts/`, `lib/` | Scripts written for Kinetix. These take precedence over other scripts. Getting started: [scripts/README.md](scripts/README.md). Spells: [scripts/spells/README.md](scripts/spells/README.md). Items or objects: [scripts/items/README.md](scripts/items/README.md). Boss rooms or multi-phase fights: [scripts/fights/README.md](scripts/fights/README.md). |
| `systems/` | Rules, prices and rewards for each system: store, Task Board, Cyclopedia map, daily reward, events, quests and quest log, doors and map marks, Soulpit, achievements and boss difficulty: [guide](systems/README.md) |
| `monsters/`, `npcs/`, `raids/` | Monsters, NPCs and raids. See how to write [monsters/README.md](monsters/README.md), [npcs/README.md](npcs/README.md) and [raids/README.md](raids/README.md). |
| `items/` | Rules for items, outfits, mounts, familiars and imbuements. Food is defined in `foods.toml`, potion effects in `potions.toml`, and rope and shovel locations in `digging.toml` |
| `world/` | The map and its spawns. |
| `settings.toml` | Settings used by scripts |

## Files you provide

These files are not included in the repository:

| File | Source |
|---|---|
| `items/appearances.dat` | The `assets` directory of your 15.40 client, originally named `appearances-….dat`. |
| `items/proficiencies.json` | The same directory, originally named `proficiencies-….json`. Without it, weapon proficiency is unavailable. |
| `world/<name>.otbm` | Your chosen map. The game content was created for [otservbr.otbm](https://github.com/opentibiabr/canary/releases/download/v3.6.1/otservbr.otbm), approximately 185 MB and too large for GitHub. |

The map may be accompanied by files with the same base name ending in `-monster.xml` (monster spawns), `-npc.xml` and `-house.xml`. For `world.otbm`, for example, the monster file is `world-monster.xml`.

Small maps used for quests and events are already included in the `world/` directories. The maps in `world/custom/` are additional areas and are only loaded when specified in the configuration:

```toml
map = ["otservbr.otbm", "custom/otservbr-custom.otbm", "custom/make-believe.otbm"]
```

## Credits

`monsters`, `npcs`, `items` and `world` come from [Canary](https://github.com/opentibiabr/canary), by OpenTibiaBR and its contributors, under GPL-2.0. They were copied from a modified version on December 25, 2026. Changes made here:

- The directories have been reorganized and scripts have been updated to reference their new locations.
- Content the server handles internally or does not use has been removed.
- Bugs identified in this copy are corrected here.
- Raids (`raids/`) have been rewritten for Kinetix.
- Monsters and NPCs have been rewritten as tables using a shared base.
- Doors are handled by `scripts/doors`; the old implementations have been removed.
- Stairs, food, potions, ropes and shovels are handled by the server; their old scripts have been removed.
- Usable items and map objects are handled by `scripts/items` and `scripts/objects`; the old implementations have been removed.
- Tiles, weapons with special effects, player routines and server routines are handled by `scripts/`; their old implementations have been removed.
- Player and staff commands are handled by `scripts/commands` and `scripts/staff`; old commands have been removed except those still awaiting their relevant systems.
- Preparations, Charms, Tibiadrome and multi-phase fights are handled by `scripts/`; their old implementations have been removed.
- The Store, Task Board, Cyclopedia map, daily rewards and calendars are implemented by the server, with values in `systems/`; the old scripts have been removed.
- the old library has been removed entirely: the quest log, NPC conversations, bank, blessings and boss difficulty are handled by the server;
- quests and world events are implemented in `scripts/`; the quest log, quest numbers and map marks are in `systems/`. The `global` folder no longer exists.
