# Monsters

Each `.lua` file in this directory defines a monster as a table. Its spawn location is in the map `-monster.xml` file. There, `or="Mahatheb 2.5%, Bonebeast 45%"` sometimes spawns other creatures in its place. Changes take effect when the server restarts.

```lua
monster("Rato de Teste", {
	health = 60, experience = 20, speed = 90,
	outfit = { look = 21 },
	corpse = 5964,

	says = { "Meep!" },

	loot = {
		{ "gold coin", chance = 40, count = 4 },
		{ "cheese", chance = 12.5 },
	},

	resists = { fire = -10, earth = 20 },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "fire", damage = { 5, 12 }, chance = 20, range = 5, missile = "fire" },
	},

	armor = 3, defense = 5,
})
```

 What you don't write gets like most monsters. `health` is mandatory. A write error leaves the file out, and the server says the file, the line and what is wrong. Time is in seconds and chances, in percentage.

## The monster.

| Option | What it does |  Without her |
|---|---|---|
| `health`, `born_with` | Life, and how much it is born, if it is born wounded |  born with all |
| `experience`, `speed` |  Experience that gives and speed | 0 e 110 |
| `outfit` | `look` (roupa) ou `item`, e `head`, `body`, `legs`, `feet`, `addons`, `mount` | |
| `name`, `variant`, `description` | Shown name, label and text when looking, if other | the start name |
| `race` | Sangue: `blood`, `undead`, `venom`, `fire`, `energy`, `ink`, `chocolate`, `candy` | `blood` |
| `corpse`, `light` |  Body number; light: `{ level = 3, color = 137 }` |  none |
| `mana` | Mana to invoke or convince, with `summonable` e `convinceable` | |
| `says`, `shouts`, `speaks` | You talk, you scream, and how long you've been like, `{ every = 5, chance = 10 }` | as in the example |
| `armor`, `defense`, `mitigation` | Defesas | 0 |
| `resists` |  Damage less per element. Negative number is more damage; 100 is immune | 0 |
| `reflects`, `absorbs` |  Percentage that returns or cures it by element |  Nothing |
| `immune` |  Conditions that don't take: `{ "paralysis", "invisibility" }` |  none |

## How he fights

| Option | What it does |  Without her |
|---|---|---|
| `distance` | How many steps from the target | 1 |
| `flees_below` | Runs with less life than that | nunca |
| `retarget` | Troca de alvo: `{ every = 4, chance = 10 }`, ou `false` | as in the example |
| `prefers` | Who's choosing: `{ nearest = 70, weakest = 10, most_harmful = 10, random = 10 }` | as in the example |
| `steady` | Chance of standing still while attacking | 90 |
| `critical` | Chance of critical blow | a comum |
| `avoids` | Don't step on the field of `fire`, `energy` ou `poison` | pisa |
| `side`, `fights` | Side to which it belongs, and against which sides it fights |  only against players |
| `summons` | `{ most = 2, { "Rat", every = 2, chance = 20, most = 1 } }` |  Nothing |

De `true` ou `false`: `attackable`, `hostile`, `pushes_items`, `pushes_creatures`, `prey` e `forgeable` (already connected); `summonable`, `convinceable`, `illusionable`, `pushable`, `hides_health`, `shy` (only attacks from a distance if you can), `reward_boss` e `familiar` (desligadas).

## Attacks and defenses

`attacks` It's what you do against others, and `defenses` Each line is one thing:

| Linha |  What is it? |
|---|---|
| `{ "melee", damage = { 0, 200 } }` |  Body-to-body blow. Also with `skill` e `attack` |
| `{ element = "ice", damage = { 50, 100 } }` |  Damage of an element |
| `{ heals = { 20, 40 } }` | Cure |
| `{ slows = { by = 0.6, lasts = 5 } }` | Deixa lento. `hastens` acelera |
| `{ over_time = { condition = "poison", total = 100, every = 4 } }` |  Poison, fire and others, slowly |
| `{ becomes = { monster = "Rat", lasts = 5 } }` |  Transform. `item`, becomes an item |
| `{ invisible = 10 }`, `{ drunk = 5 }`, `{ frightens = 3 }` | For those seconds |
| `{ leaves = "fire field" }` |  Leave a field on the ground |
| `{ "death wave", damage = { 100, 200 } }` | A magic of [scripts/spells/monsters](../scripts/spells/monsters/README.md) |

Em qualquer linha: `every` (2 seconds if missing) and `chance` (always if you're missing) `range` with `missile` to a far-off target; `radius` to a circle, around it or the target (`aim = "target"`); `length` e `spread` for a wave ahead. `effect`  That's what you see.

## Loot

`{ "gold coin", chance = 40, count = 4 }`: the name of the item, the chance and even how many fall. `count = { 2, 4 }`  When two items have the same name, use the number: `{ 3031, chance = 40 }`. `unique = true`, in bosses, it's just for the one who fought the most.

## Bestiary and bosses

```lua
	bestiary = {
		number = 21, class = "mammal", kills = { 25, 250, 500 }, points = 5, stars = 1,
		occurrence = "common", places = "Quase todo esgoto.",
	},
	boss = { number = 100, rank = "archfoe" },
```

`number`  That's the number the client knows. `rank` Yeah. `bane`, `archfoe` ou `nemesis`.

## When table is not enough

`on_think`, `on_spawn`, `on_remove`, `on_say` e `on_attacked`  They get a job. `on_think`  rotates every second in every awake monster: avoid, because it costs server time.

 Canary Monster Files (`Game.createMonsterType`) also work.
