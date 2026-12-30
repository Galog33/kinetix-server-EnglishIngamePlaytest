# Spells and runes

Each spell and each rune is one table. To change one, change its numbers and
restart the server. A mistake leaves the file out, and the server tells the
file, the line and what is wrong.

```lua
spell("Energy Strike", {
	id = 88, words = "exori vis", group = "attack",
	vocations = { "druid", "sorcerer" }, level = 12, mana = 20,
	cooldown = 2,
	aim = "target or ahead", range = 3,
	element = "energy", effect = "energy area", missile = "energy",
	damage = { magic = { 1.403, 2.203 }, plus = { 8, 13 } },
})
```

| File | What is in it |
|---|---|
| `attack/` | Spells that hurt, by vocation. `shared.lua` has those of more than one |
| `healing.lua` | Spells that heal and cure |
| `support.lua` | Light, haste, magic shield, invisibility, levitate, rope, challenges |
| `stances.lua` | Stances and virtues: what stays on until it is changed |
| `creatures.lua` | Summons, familiars, avatars and the illusion of a creature |
| `party.lua` | Spells for the whole party |
| `finding.lua` | Spells that tell where someone is |
| `house.lua` | Spells for who lives in a house |
| `making.lua` | Spells that make items: runes, arrows, a wand |
| `runes.lua` | Runes, as they are used |
| `monsters/` | What monsters cast, with a guide of its own |

## What it asks for

| What | Meaning |
|---|---|
| `id` | Number of the spell in the client. No two spells share one. `false` for one the client does not list |
| `words` | What the player says |
| `group` | `attack`, `healing` or `support`. Casting one spell makes the others of the group wait |
| `vocations` | Who may cast it. `druid` means Elder Druid too; `elder druid` leaves out those not promoted; `{ "none" }` is for who has no vocation yet |
| `level`, `mana`, `premium` | `premium` is `false` if left out |
| `soul` | Soul points it takes. None if left out |
| `weapon` | `true` if it needs a weapon in hand |
| `learned` | `true` if the player has to be taught it first |
| `cooldown` | Seconds until the same spell can be cast again |
| `group_cooldown` | Seconds the group waits. If left out: 2 for attack and support, 1 for healing |
| `second_group`, `second_cooldown` | Another group that waits, such as `focus` |
| `text` | `true` if more may be said after the words, such as a name |
| `harmony` | Of monks: `gathers` one harmony, or `spends` them all for more damage |

## Who it reaches

| What | Meaning |
|---|---|
| `aim` | `self`, `target`, `ahead` or `target or ahead`. `named` is the player whose name is said; `spot` is where the crosshair of the client points. With `ahead`, the player may send it towards the cursor or the target instead; not with `only ahead` |
| `range` | How far the target may be |
| `area` | The tiles it reaches, drawn as in `lib/areas.lua`. Without it, only the target |
| `wider` | The `area` for who made it larger in the Wheel of Destiny |
| `chain` | Jumps from one to the next: `{ targets = 3, reach = 4, effect = "white chain" }`. In place of an `area` |
| `only_enemies` | `true` if it leaves alone the caster and whoever cannot be attacked there |
| `also_heals` | Names of creatures that an `area` that heals reaches too |
| `effect`, `missile` | What is seen: a name or the number the client gives it. The missile `weapon` looks like the weapon in hand |

## What it does

At least one of these:

| What | Meaning |
|---|---|
| `damage` | Hurts. Needs an `element`: `physical`, `fire`, `earth`, `energy`, `ice`, `holy`, `death`, `drown`, `life drain` or `mana drain`. Armor counts against `physical` |
| `heal` | Heals |
| `cures` | Ends a condition, such as `paralysis` or `poison` |
| `over_time` | Keeps hurting: `{ condition = "fire", every = 3, times = 25, each = 45 }`. For hits that are not alike: `hits = { 45, 40, 35 }` in place of `times` and `each`. With `fewest`, each cast draws from that many hits up to `times` |
| `haste` | `{ times = 1.3, plus = 24, lasts = 31 }`: how much faster, and for how long |
| `slows` | `{ times = 0.4, lasts = 10 }`: how slow it leaves the target |
| `leaves` | A `fire field`, `energy field`, `poison field`, `magic wall` or `wild growth` on each tile. `lasts` says for how long: `30`, or `{ 16, 24 }` for a time drawn between both |
| `cast`, `reached` | A function, for rules of its own: see below |
| `light` | `{ level = 8, color = 215, lasts = 695 }`, in seconds |
| `regeneration` | `{ health = 20, every = 3, lasts = 60 }`: this much health every 3 seconds for a minute |

### How much

`damage` and `heal` say the least and the most. Use the parts you need:

| Part | Multiplied by |
|---|---|
| `magic = { 1.4, 2.2 }` | The magic level |
| `skill = { 0.5, 1.5 }` | The fighting skill of the weapon |
| `distance = { 0.5, 1.5 }` | Distance fighting, whatever is in hand |
| `attack = { 0.5, 1.5 }` | The attack of the weapon |
| `skill_attack = { 0.02, 0.04 }` | The skill times the attack |
| `plus = { 8, 13 }` | Nothing: it is only added |
| `power = 40` | The base power of who fights with the skill and the weapon in hand |
| `magic_power = 90` | The base power of who fights with magic |
| `spread = 0.3` | How far a base power goes from its average: 30% more or less. 10% if left out |
| `at_least = { 5, 10 }` | Nothing: it is never less than this |
| `times = 1.28` | Multiplies everything |

What the level of the player gives is always added.

They also take a function, for any other formula. It receives the `level`, the
magic level (`magic`), the `skill` and `attack` of the weapon, what the level
gives (`base`) and the `player`, and returns the least and the most:

```lua
damage = function(caster)
	local magic = math.min(caster.magic, 20)
	return caster.base + magic, caster.base + magic * 2
end,
```

What the element, the Wheel of Destiny, critical hits and protections change
comes after this, for every spell alike.

## Spells that make items

```lua
spell("Sudden Death Rune", {
	id = 21, words = "adori gran mort", vocations = { "sorcerer" },
	level = 45, mana = 985, soul = 5, cooldown = 2,
	makes = { item = 3155, count = 3, from = 3147 },
})
```

`makes` has the `item`, how many (`count`) and, if it is made out of another
item, which one (`from`): one of it is taken. Without `from` it is made out of
nothing. What the player cannot carry lies at its feet.

They do nothing else, so `group`, `aim` and `effect` may be left out: they are
`support`, `self` and `red magic`.

## Runes

A rune is written with `rune` and has the same options, but for these:

```lua
rune("Fire Bomb Rune", {
	id = 17, item = 3192, group = "attack",
	level = 27, magic_level = 5,
	cooldown = 2,
	aim = "tile", area = areas.square1,
	element = "fire", effect = "burning", missile = "fire", leaves = "fire field",
})
```

| What | Meaning |
|---|---|
| `item` | The number of the rune in `items.xml` |
| `magic_level` | The magic level it asks for |
| `vocations` | Everyone, if left out |
| `aim` | `target` or `tile` |
| `needs_free_tile` | `true` if nobody may stand there, nor anything that blocks |
| `needs_open_tile` | `true` if it cannot be used on a blocked tile. If left out, only a rune with an `area` can |

The name has to be that of the spell that makes the rune.

## Spells with their own rules

What the options do not say is written in `cast`, which runs when the spell is
cast, after the level, the mana and the waits were checked:

```lua
cast = function(cast)
	if not cast.player:climb_rope() then
		return cast:refuse("Sorry, not possible.")
	end
end,
```

| `cast` has | Meaning |
|---|---|
| `player`, `target`, `at`, `item` | Who casts, at whom, on which tile and, for a rune, on which item |
| `text` | What was said after the words |
| `upgrades`, `stage` | How far the player took the spell in the Wheel of Destiny |
| `cast:refuse(text)` | Tells the player why not. Return it: nothing is spent |
| `cast:strike({ at, area, times, targets })` | Does the `damage` or `heal` of the table now. All of it may be left out. `times = 0.5` is half |

What the function returns decides the rest:

- `false`, or what `refuse` gives: it was not cast, and nothing is spent.
- `true`: the function did everything, or left it for later with `after`.
- nothing: the rest of the table happens too, unless `strike` was called.

`reached(player, other, wheel)` runs for each creature that an `area` or a
`chain` reaches.

What may be done to players and creatures there is in
`crates/kinetix-lua/src/lua/bridge/abilities.lua`, with a line on each. The
spells of this folder are the best examples.
