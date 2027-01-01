# Boss rooms and fights by stages

 Each file is a quest or a fight. It contains the rooms with lever and, in some, the phases of the struggle.

| File |  What is it? |
|---|---|
| `tibiadrome.lua` | The Tibiadrome arena, wave by wave. Points, levels and awards: `../../lib/tibiadrome.lua` |
| `the_monster.lua`, `timira.lua`, `magma_bubble.lua` | Lever room and phase struggle |
| `mimar_haffar.lua`, `maior_domus.lua`, `elite_fanatics.lua`, `phosphorus.lua` | Make Believe's fights. `../../lib/quests/make_believe.lua` |
| `brain_head.lua`, `claustrophobic_inferno.lua` |  Fight in stages, without lever |
| `heart_of_destruction.lua`, `world_devourer.lua`, `cults_of_tibia.lua`, `grave_danger.lua`, `king_zelos.lua`, `scarlett_etzel.lua`, `feaster_of_souls.lua`, `primal_ordeal.lua`, `elemental_spheres.lua`, `order_of_the_lion.lua`, `dream_courts.lua`, `forgotten_knowledge.lua`, `secret_library.lua`, `ferumbras_ascension.lua`, `inquisition.lua`, `elemental_overlords.lua`, `pythius.lua` |  Rooms in which something happens while fighting. The beginning of each file tells what it is |
| `azzilon_altars.lua` | The Azzilon altars: ten offerings summon one of the greater Inferniarchs |
| `kusuma.lua` | The asura of Marapur, fought alone |
| `percht_queen.lua` | A frozen boss, who only gets hurt after being heated. |
| `hunting_tasks.lua` | 35 covis in which you enter alone, through a portal, in a list only |
| `svargrond_arena.lua` | Ten graves in a row, one person in each, no boss room. |
| The others | Lever room only |

## Create a room with lever

```lua
local at = world.position

world.boss_room({
	boss = "Rat King", at = at(1010, 1007, 7),
	lever = at(1030, 1007, 7),
	places = world.between(at(1031, 1007, 7), at(1035, 1007, 7)),
	arrives = at(1010, 1012, 7),
	area = { 1000, 1000, 1020, 1015, 7 }, exit = at(1025, 1007, 7), -- west, north, east, south, floor
	level = 100,
	monsters = {
		{ "Rat", at = { at(1008, 1007, 7), at(1012, 1007, 7) } },
		{ "Cave Rat", at = at(1010, 1003, 7), after = 15 }, -- 15 seconds later
	},
})
```

The server checks the level and waits for each one, says who stops the fight, doesn't let in the occupied room, gives the time, warns when the boss falls and takes everyone out at the end.

| Option | What it does | Default |
|---|---|---|
| `boss` |  Name of the boss, or a function that says so, to change with the day | it or `name` |
| `name` |  Name of the room when there's no boss. | |
| `at` |  Where he's born | a script brings you with `room:bring` |
| `lever`, `action_id` ou `unique_id` | The lever |  one of them, or `alone` |
| `key`, `lock` |  Instead of the lever: the key, the item number, and the lock place. | |
| `alone` |  Instead of the lever and the places: whoever steps there comes in alone | |
| `places` |  Where the group is |  mandatory, less with `alone` |
| `arrives` |  Where they all come from, or a place for each other. `scatters = true`The place is drawn. |  mandatory |
| `area`, `areas` ou `region` | A sala |  one of them is mandatory |
| `exit` |  Where you go |  mandatory |
| `portal` | Place of the room that leads to the exit |  none |
| `monsters` | Who comes with the boss: a list, or a function that returns it | No one |
| `level`, `least` |  Minimum level and minimum number of players |  any level, 1 player |
| `may` |  Function that receives the player and returns if he can go and, if not, the reason |  Everyone can. |
| `team_may` | The same, with the list of who goes | qualquer grupo |
| `wait` |  Seconds until I can fight again; `0` It's without waiting. | 20 hours |
| `time` |  Seconds to Win | 20 minutes |
| `time_after` |  Seconds to leave after victory; `0`  Keeps the time of the fight | 60 |
| `ends_with` |  Name of who ends the fight, when it is not the boss himself, or a list of names, for boss who falls in more than one way | the boss |
| `difficulty` | `true`  open the difficulty window | no window |
| `closed` | `true` fecha a sala |  open |
| `copies` |  If the room can have instances, when her area is painted on the map. `true`  says his duties also serve in a copy; `false` impede |  only rooms without their own functions |
| `alone` |  Instead of the lever, the place of a portal through which only one person enters | no portal |
| `door` |  Instead of the lever, a passage that opens for a while: `{ at = lugar, shut = item que a fecha, seconds = 8 }`- No, no, no, no. `shut`, the passage is already there and only works while open. Your script calls `room:open()` | no pass |
| `began(room, fight, team)`, `fell(room, players)`, `ended(room, won)` |  Their functions: at first, when the boss falls and at the end | |

| In the living room | What it does |
|---|---|
| `room:bring("Rat", lugar)` | ♪ Brings a monster who disappears with the fight ♪ |
| `room:later(segundos, função)` | Do something later, only if the same fight continues |
| `room:every(segundos, função)` |  Repeat something while the fight lasts |
| `room:leaves_in(segundos)` |  Start the time for everyone to leave. |
| `room:clear()` | Get the monsters out of the room. |
| `room:finish(venceu)` |  Gives the fight to finish, in time to get out |
| `room:empty()` |  Finish now and take them all off. |
| `room:here(lugar)` | The same place, in the room where you fight. In one instance the room is at another point on the map: use everywhere written in the functions of a room with `copies = true` |
| `room.region` | The region of the room, as in "Regions", below |

A boss, a monster or a wrong written place appears on the console as soon as the server opens.

## Create a fight in stages

```lua
local fights = include("fights")

local fight
fight = fights.new({
	region = world.region({ areas = { { 1000, 1000, 1020, 1015, 7 } } }), -- west, north, east, south, floor
	stages = {
		{ clears = true, says = "The ground shakes!", lasts = 5 },
		{ monsters = { { "Rat", amount = 5 } }, lasts = 30 },
		{
			waits = true,
			monsters = {
				{ "Rat King", at = { world.position(1010, 1007, 7) }, when = { death = function() fight:advance() end } },
			},
		},
	},
})
```

`fight:start()`  Starts. In a room with lever, use the same region in both `began = function() fight:start() end`.

 Each step does what it says and passes to the next: on time, after `lasts`  seconds or, with `waits`, only when you call `fight:advance()` After the last one, the fight is over. If there are no players left in the room, she ends up alone and the monsters disappear.

| In the step | What it does |
|---|---|
| `clears = true` | Get the monsters out of the room. |
| `says` |  Tell everyone you're in it. |
| `monsters` | Traz monstros: `amount` in selected places, or `at` with the seats |
| `run` | A function of yours, which receives the fight |

| In the fight | What it does |
|---|---|
| `every = { { 4, função } }` | It spins every four seconds, only as long as the fight lasts. |
| `warning` |  Warning seconds on the ground before each monster; normal is 3 |
| `fight:spawn(...)`, `fight:count("nome")`, `fight:later(segundos, função)` |  Bring more monsters, count the ones left, do something later |

## What happens to a creature

```lua
monster:when("hurt", function(event)
	return 0.5 -- half the damage
end)
```

| When |  What's enough? |  What to return |
|---|---|---|
| `hurt` | `creature`, `by`, `damage`, `melee`, `element` | How many times the damage: 0 is none. Nothing: equal |
| `healed` | `creature`, `by`, `amount` | How many times does the cure |
| `dying` | `creature`, `by` | `false` to not die |
| `death` | `creature`, `corpse`, `killer`, `worst` | |
| `heard` | `creature`, `by`, `text` | |
| `strikes` | `creature`, `target` | |
| `steps` | `creature`, `from`, `to` | |
| `challenged` | `creature`, `by` | `false` to not care about the challenge |

 Each creature has one function per event: the second takes the place of the first.

| In the creature | What it does |
|---|---|
| `monster:become("Rat King", true)` | He turns into another monster; with `true` With the life he had |
| `monster:credit(jogador, dano)` |  Counts as damage to him at the time of the prize |
| `player:put_hex("lesser", segundos)` | A plague: `lesser`, `intense` ou `greater` |
| `player:set_blight({ name = "nome", harm = 15, experience = 10, again = 10 })` |  What a place does to it, in %: too much damage, too much experience and chance of a second loop. Without anything, it ends |
| `player:hazard_level()` | The Hazard Level that applies to the group |

 Parts ready, with `local bosses = include("bosses")`:

|  Ask. | What it does |
|---|---|
| `bosses.marks` | Do something with all the life lost |
| `bosses.turn(monstro, "Nome")` |  Change shape and return the undone function |
| `bosses.reflect` |  Returns to anyone who hits part of the damage |
| `bosses.share_life({ um, outro }, quando_cair)` | A life only for everyone, who beats on an account of everyone. |
| `bosses.swap(região, trocas)` | Swap monsters for others |
| `bosses.sealed({ ... })` | A room with a gate inside, `gate`, which leads to `beyond`  After the victory |
| `bosses.lives(monstro)` |  If he's still alive |
| `bosses.circle(lugar, 3)`, `bosses.square(lugar, 3)`, `bosses.ring(lugar, 3)` | The places around: circle, square or only the edge |
| `bosses.strike(lugares, "fire area", { element = "fire", from = 100, to = 200 })` | Shows the effect and hurts who is there. With a function in place of the table, it receives each player |

 Each one's options are at the beginning of `data/lib/bosses.lua`.

To touch what the bosses leave each:

```lua
on.spoils({
	monster = "Rat King",
	odds = function(player, name) return { [3043] = 2 } end, -- double the chance of this item
	run = function(player, name, items) end, -- afterwards, with the items the player found
})
```

`times = function(name)` multiplies the chance of everything.

## Regions

`world.region` can also be used independently: `region:players()`, `region:monsters("name")`, `region:message("text")`, `region:places(3)`, `region:contains(place)`, `region:on_enter(callback)` and `region:on_leave(callback)`. `region:change_births(callback)` changes which creatures spawn during a world event: the callback receives the lowercase map monster name and how many of that monster have already spawned. Return another name, `false` to skip the spawn, or nothing to keep it unchanged. With `keeps_monsters = true`, monsters cannot leave the region; with `bars_servants = true`, player summons cannot enter.
