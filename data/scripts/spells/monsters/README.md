# Spells of monsters

Each spell that a monster casts is one table. To change one, change it here and
restart the server. A mistake leaves the file out, and the server tells the
file, the line and what is wrong.

```lua
local areas = include("areas") -- once, at the top of the file

monster_spell("big death wave", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7),
	element = "death", effect = "death area",
})
```

The file of the monster, in `data/monsters`, says by this name when it is cast
and how much it hurts:

```lua
{ "big death wave", every = 2, chance = 15, damage = { 300, 500 } },
```

Capital letters do not matter in the name, and no two spells share one. Two
monsters may cast the same spell, each with a damage of its own.

| File | What is in it |
|---|---|
| `waves.lua` | What goes ahead of the monster |
| `around.lua` | What happens around it, or around the target |
| `targets.lua`, `chains.lua` | One target, or several, one after another |
| `lasting.lua` | What keeps hurting: curses, fire, bleeding |
| `slowing.lua`, `weakening.lua`, `holding.lua` | What slows, lowers skills, roots or frightens |
| `healing.lua`, `allies.lua` | What heals the monster or others, and what is meant for some creatures only |
| `summoning.lua` | What calls other monsters |
| `bosses.lua` | What bosses do that needs rules of its own |

## Who it reaches

| What | Meaning |
|---|---|
| `aim` | `self` (if left out), `ahead` or `target`: where the area is |
| `area` | The tiles it reaches, drawn or taken from `lib/areas.lua`. `areas.wave(1, 3, 5)` is a wave with this many tiles in each row, and `areas.diamond(4)` reaches 4 tiles |
| `chain` | Jumps from one to the next: `{ targets = 3, reach = 4, effect = "white chain" }`. In place of an `area` |
| `effect`, `missile` | What is seen: a name or the number the client gives it |
| `trail` | An effect on each step to the target. It is not cast if there is no way there |

Monsters do not hurt each other, whatever the area, unless their files put them
on sides that fight. For all else there is `hurts`.

## What it does

At least one of these. Where two numbers are asked, one is drawn between them;
one number alone is always the same.

| What | Meaning |
|---|---|
| `element` | What it hurts with: `physical`, `fire`, `earth`, `energy`, `ice`, `holy`, `death`, `drown`, `life drain` or `mana drain` |
| `damage` | `{ 100, 200 }`, for a spell that hurts the same whoever casts it. If left out, the file of the monster says how much |
| `over_time` | Keeps hurting: `{ condition = "fire", every = 3, times = 25, each = 45 }`. For a curse that grows: `{ condition = "curse", every = 4, first = { 1, 2 }, grows = 1.2, times = 31 }` |
| `cures` | Ends a condition, such as `paralysis` |
| `slows` | `{ by = { 0.4, 0.6 }, lasts = 8 }`: how much of its speed the target loses, as a part of 1, and for how many seconds |
| `weakens` | `{ skills = { "melee", "distance", "shielding", "magic" }, to = { 50, 80 }, lasts = 6 }` leaves the skills at so many percent. `by = 10` takes 10 points instead. For each vocation its own: `skills = { knight = { "melee" }, druid = { "magic" } }` |
| `roots`, `frightens`, `powerless` | Seconds during which the player cannot move, runs away, or cannot attack and cast |
| `hexes` | `lesser`, `intense` or `greater`. `worse` makes the one the target has worse |
| `hurts`, `heals` | By name, in lower case: `heals = { ["glooth fairy"] = { 100, 300 } }`. `player` and `monster` stand for all others |
| `summons` | Calls monsters: see below |

## When and how

| What | Meaning |
|---|---|
| `says`, `shouts` | A text over its head, or one heard from afar. Two texts: as it begins and as it strikes, after the `delay` |
| `delay` | Seconds between casting and striking. Nothing happens if it dies before |
| `wait` | Seconds until the same monster can do it again |
| `either` | A list of tables, each with what is different: one is drawn each time |
| `also` | A list of other blows that come together with it |
| `vanishes` | `true` if the monster is gone afterwards |

## Calling others

```lua
monster_spell("hirintror summon", { summons = { monster = "Ice Golem", most = 2 } })
```

| `summons` has | Meaning |
|---|---|
| `monster` | A name, or a list from which each one is drawn |
| `most` | How many it has at once |
| `count` | How many come each time. If left out, as many as are missing |
| `near` | They come up to this many tiles away |
| `within` | Or somewhere in a place of the map: `{ from, to }`, two corners |
| `free` | `true` if they do not obey it, and stay when it dies |
| `saying` | What each one says as it comes |

A list of such tables calls different ones at once.

## Spells with their own rules

What the options do not say is written in `cast`, which runs when the monster
casts it:

```lua
monster_spell("last breath", {
	cast = function(cast)
		if cast.caster:health() > 5000 or not cast:ready(30) then
			return false
		end
		cast.caster:roar("Not yet!")
		after(3000, function()
			if cast.caster:exists() then
				cast.caster:recover(8000)
			end
		end)
	end,
})
```

| `cast` has | Meaning |
|---|---|
| `caster`, `target`, `at` | Who casts, at whom, if anyone, and on which tile |
| `cast:ready(seconds)` | `false` if this monster did it less than so many seconds ago |
| `cast:strike({ at, area })` | Does what the rest of the table says, now or later. `at` and `area` may be left out |

With `cast`, the rest of the table only happens in `strike`. Return `false` if
nothing was done. Later, in `after`, the monster may be dead: ask `exists()`.

`reached(caster, other)` runs for each creature that an `area` or a `chain`
reaches.

What may be asked of creatures there is in
`crates/kinetix-lua/src/lua/bridge/monster_spells.lua`, at the end, and in
`abilities.lua` beside it. `bosses.lua` has the best examples.
