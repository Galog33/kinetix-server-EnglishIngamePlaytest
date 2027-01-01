# Kinetix Scripts

 Each file `.lua` from this folder is read alone when the server opens. To remove something, delete the file; to create, do another. Folder names are only for you to find yourself.

| Directory | Contents |
|---|---|
| `spells/` | Magic and runes: [ guide](spells/README.md) |
| `items/`, `objects/` | Use items and map objects: [ guide](items/README.md) |
| `floors/` |  Floors: water, traps, plates, snow, oven, and the passages of [`data/systems/passages`](../systems/passages/README.md) |
| `weapons/` | Ammunition and throwing weapons with special effect |
| `players/` |  What happens when someone enters, exits or rises level: initial items, blessings, rest, training out of the game, family |
| `fights/` |  Boss rooms with lever, Tibiadrome and fights in stages: [ guide](fights/README.md) |
| `monsters/` |  What happens when certain monsters die, and what they leave beyond the loot |
| `quests/` | The missions, one file for each ([ how to write](quests/README.md)) |
| `world/` | The server (daily saving, player record) and the places on the map that are not mission: levers, elevators, wagons, altars, Dawnport |
| `doors/` | Portas |
| `commands/`, `staff/` | Player and team commands |

## Comandos

```lua
on.say({
	words = "!cheer",
	about = "Lights fireworks on a player.", -- shown by "!commands"
	takes = {
		{ "player", "player" },
		{ "times", "number", least = 1, most = 5, otherwise = 1 },
	},
	run = function(player, given)
		for _ = 1, given.times do
			world.effect(given.player:position(), "holy")
		end
		player:message("You cheered for " .. given.player:name() .. ".")
	end,
})
```

Escreva em `takes`  what the command receives, in order and separated by commas. The server reads, confers and explains to the player what is wrong: `run` It just starts with everything right.

|  Type |  What's enough? |
|---|---|
| `text` |  What was written; `longest` At the end of the list, you can have commas. |
| `number` | Entire number between `least` e `most` |
| `choice` | One of the options of `of = { "on", "off" }` |
| `player` | Player in the game |
| `character` |  Character that may be out: `character` (number), `name` e `vocation` |
| `creature` | Player, monster or NPC |
| `item`, `monster` | Item number by name or number; monster name |
| `position` | `100, 200, 7` |

`optional = true`  allows you to leave it out, `otherwise`  says the value when missing (`"oneself"` It's who said it) and `below = true`  refuses someone from the same position or above. `takes`, what came after the word is in `given.text`.

For the team, put `access`: `tutor`, `senior tutor`, `gamemaster`, `community manager` ou `god`. For others the command does not exist, and each use is noted in the bank, in the table `staff_deeds`.

## Pisos

```lua
on.step_in({
	type = { 1000, 1002 }, -- numbers of your items
	run = function(step)
		if step.creature:is_player() then
			step.item:become(step.item:type() + 1)
		end
	end,
})
```

`step` traz `creature`, `item`, `position` e `from`. `on.step_out` It's the same for people who go out. `type` You can go. `action_id`, `unique_id` ou `position`.

|  Event | When |  What's enough? |
|---|---|---|
| `on.laid` | A player places something on top of the item | `player`, `moved`, `item`, `position` |
| `on.lifted` | A player lifts the item from the ground | `player`, `moved`, `position` |
| `on.sunk` | A player throws something where it is lost, such as into water. Takes only the callback | `player`, `type`, `count`, `position` |
| `on.worn`, `on.taken_off` | The item is dressed or taken off | `player`, `item`, `slot` |

## Players, monsters and server

```lua
on.advance(function(event)
	if event.skill == "level" and event.to >= 100 then
		event.player:message("Welcome to the big ones!")
	end
end)

on.death({
	monster = "Rat",
	run = function(event)
		world.monster("Cave Rat", event.position)
	end,
})

on.born({
	monster = "Rotworm",
	run = function(monster)
		monster:when("hurt", function(event)
			if event.element == "fire" then
				return 2 -- twice the damage
			end
		end)
	end,
})

on.daily(20, 30, function()
	world.announce("The arena is open!")
end)
```

|  Event | When |
|---|---|
| `on.login`, `on.logout` | A player enters or leaves |
| `on.advance` | High level or skill: `player`, `skill`, `from`, `to` |
| `on.death` | A monster by that name dies: `creature`, `corpse`, `killer`, `worst`, `position` |
| `on.born` | A monster with that name appears. The function receives the monster |
| `on.kept(nome, ...)` | It changes something saved with `player:set_data(nome, valor)` |
| `on.every(segundos, ...)` | De tempos em tempos |
| `on.come_back` |  Closes the death window without dying, as in certain missions |
| `on.choose_vocation` | The player confirms a vocation in the window that `player:show_lesson(2)` abre: `player`, `vocation`. Client can send at any time: script checks who can |
| `on.packet(número, ...)` |  There's a package that the official client doesn't have, just for those who changed the client. |
| `on.daily(hour, minute, ...)` | Every day. The hour can be replaced by the name of a setting from `settings.toml` |

So a monster can leave something else without messing with his file:

```lua
on.startup(function()
	world.add_loot({ monster = "Dragon", item = "platinum coin", chance = 1 }) -- in percent
end)
```

No `monster`, goes for everyone. `count = { 1, 10 }`  Draw the amount.

## Values in archive

 What moves can always stay in `systems/`in a simple file, and the script reads it:

```lua
local rules = system("my-event/rules") -- systems/my-event/rules.toml
```

## Armas

The two of the example are already in `weapons/ammunition.lua`. Attack, reach and who can use stay in `items/items.xml` Here's just what escapes the common, and no script runs with each shot:

```lua
local areas = include("areas")

weapon(3449, { area = areas.square1, effect = "fire area", black_skull = false })
weapon(3448, { over_time = { condition = "poison", every = 4, hits = { 3, 3, 2, 2, 1 } } })
```

`area` You also hit the people around the target and you never miss. `over_time` It's the damage that comes gradually. `black_skull = false`Black skulls don't wear them.
