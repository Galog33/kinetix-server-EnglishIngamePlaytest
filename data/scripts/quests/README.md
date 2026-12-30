# Quests

 Each quest has a file, with its places, rules and texts. To change one, just open the file. To remove it, delete it. Boss fights stay in `../fights`.

## How far the player has come

The progress is a number with name, which starts at 0:

```lua
player:quest("U8_1.TowerDefenceQuest.Questline")
player:set_quest("U8_1.TowerDefenceQuest.Questline", 3)
```

The names are defined in `data/systems/quests/numbers.toml`, and the quest log text in `data/systems/quests/log`, one file per quest ([guide](../../systems/quests/README.md)). `player:forget_quest(name)` clears the value as if the quest had never started, closing its quest doors again.

## Parts ready

Ficam em `data/lib/quests`.

|  Ask. |  What for? |
|---|---|
| `quests/places` |  Put, take and change an item on the map: walls, rocks, bridges, levers. `places.gate` is the lever that opens a gate for a while, and `places.turn_for`  exchange an item for a few seconds |
| `quests/findings` |  What you find once: chest, bone, shelf. Either it fits everything in the backpack, or nothing changes. Simple chests do not need script: they stay in `data/systems/quest-chests` |
| `quests/passages` | A place that leads to another, with condition and refusal |
| `quests/hunts` | A death that advances the question of who hurt the monster, with the group or without |
| `quests/errands` |  What a NPC  asks to bring: he offers, waits and receives, all or nothing |
| `quests/storyline` | The line of a long quest: where I pass the player is, and what each NPC It says and changes in it. `quests/farmine` e `data/npcs/zlak.lua` |
| `quests/bigfoots` |  Tasks that are done once a day: a NPC  Give, wait and pay, and the player rises from rank. The numbers of each stay on a table |
| `quests/oramond` |  What each vote of Oramond asks and what the brothers of the sewers answer. Each task counts alone, and what remains is for the next vote |
| `quests/roshamuul` | How much is worth each done in Lower Roshamuul and the books of Sandomo |
| `quests/grimvale` | Progress in the three Grimvale missions and full moon days |
| `quests/fairy_treasure` | Each player’s discoveries for the fairy treasure map, counted once each |
| `quests/hunting_tasks`, `quests/hunting_talk` | Killing in the Name of... hunting tasks: what each asks and pays on a table, and what the NPCs respond to every step |
| `quests/deeplings` | A change of the world in three phases: everyone gathers points, and the next begins the next day |
| `quests/svargrond_arena` | The three difficulties of the arena: price, fighters and prize of each |
| `quests/make_believe` |  What Make Believe fights have in common |
| `quests/interrogation` | The questions that the Inquisition guards answer in order |
| `quests/drefia` | In what step of the Drefia Grave Digger the player is; serves as a model for question of many steps |
| `quests/taints` | Brands that the bosses leave on who beats them, and that change the areas of the quest. Soul War and Rotten Blood use |
| `tools/quests` | A tool used in something of the quest: shovel, pick, knife, hammer, crowbar, spoon, fire bug... |
| `quests.use_on` | From `tools/quests`: a quest-only item used on a location, mark, or kind of object. Multiple quests may use the same item. With `carried = true`, it also works on items in the backpack. |
| `doorway` | Doors: `doorway.restrict` only allows eligible players through. |

## Examples

A lever that opens and closes a wall:

```lua
local places = include("quests/places")
local WALL, wall = 1270, world.position(32566, 32119, 7)

on.use({
	position = world.position(32573, 32121, 7),
	run = function(use)
		if use.item:type() == places.LEVER then
			places.take(WALL, wall)
			use.item:become(places.PULLED)
		else
			places.put(WALL, wall)
			use.item:become(places.LEVER)
		end
	end,
})
```

A portal for those who have already done a part:

```lua
include("quests/passages").open({
	position = world.position(100, 100, 7),
	to = world.position(120, 100, 8),
	may = function(player)
		return player:quest("MyQuest") >= 2, "Not yet."
	end,
})
```

A chest that gives once to those who are on the mission:

```lua
include("quests/findings").add({
	position = world.position(32514, 32248, 8),
	quest = "MyQuest", from = 1, to = 2,
	gives = { { 3219, 1 } },
	found = "You have found a posthorn.",
	empty = "The dead human is empty.",
})
```

A crowbar that fixes something:

```lua
include("tools/quests").want("crowbar", {
	position = world.position(32013, 31562, 4),
	run = function(use)
		if use.player:quest("MyQuest") ~= 1 then
			return false
		end
		use.player:set_quest("MyQuest", 2)
	end,
})
```

A monster that counts:

```lua
include("quests/hunts").advance({ monster = "Nomad", quest = "MyQuest", from = 3, to = 4, party = true })
```

## Cuidados

- Take it off first, hand it over later, and you only got it out: `item:remove(1)`  Answer if you've got it.
-  What changes on the map returns to normal when the server reopens. What the script remembers in variables as well.
- `return false`  means "not with me": another question, or the common use of the item, responds in place.
- Prefer the position to the mark number (`action_id`). The same number may be elsewhere on the map.
