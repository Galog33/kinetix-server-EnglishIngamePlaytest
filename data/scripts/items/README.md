# Use items and map objects

 Each file takes care of a subject, and almost all are lists: to change a number or add an item, just touch on its line.

|  What you want to change | File |
|---|---|
|  What comes out of bags, boxes and packages | `surprises.lua` |
| Grand Boss Bag Awards | `../../lib/reward_bags.lua` |
| Pratos especiais e cupcakes | `gourmet.lua` |
|  Tibiadrome ready | `concoctions.lua` |
| Items that give mounting, clothing or family | `mounts.lua`, `outfits.lua`, `familiars.lua` |
| Fantasias e brinquedos | `costumes.lua`, `toys.lua` |
|  Clean rust and mud, ticket, piggy bank and clay | `cleaning.lua`, `luck.lua` |
| Coins and converters | `coins.lua` |
|  Lamps, tables and ornaments that change when using | `../objects/switching.lua` |
| Carpets, balloons, windows and beds | `../objects/furnishing.lua`, `windows.lua`, `beds.lua` |
| Liquids: what each one does when drinking and where spilling matters | `liquids.lua` |
|  Mass, oven, mill and what comes out of them | `cooking.lua` |
| Vasos de flores e sementes de gelo | `../../lib/items/flower_pots.lua`, `ice_flower_seeds.lua` |
| Items that tame mounts, with the chance of each | `taming.lua` |
| Small deeds: crates, forbidden fruit, hippopotamuses and tree holes | `small_deeds.lua` |
| Scraps used to assemble the Illuminated Warrior outfit | `radiant_attire.lua` |
|  Furniture and rocket kits | `furniture_kits.lua`, `fireworks.lua` |
| Instrumentos musicais | `../../lib/items/instruments.lua` |
| Parchment of the temple and stone of the adventurer | `homeward.lua` |
| Altar, pergaminhos e etcher de imbuement | `imbuing.lua` |
|  Fishing and what you take from bodies | `../../lib/tools/fishing.lua`, `obsidian_knife.lua`, `blessed_stake.lua` |
| Cage, aquarium, fairy houses and Thais exhibition | `../objects/living.lua`, `thais_exhibition.lua` |
| Potion barrels and training weapons | `../objects/casks.lua`, `training.lua` |
|  Objects that open a game window | `../objects/services.lua` |

## Add a bag

Em `surprises.lua`, one line per bag:

```lua
[8853] = { effect = "gift", draws = {
	{ chance = 249 },              -- nada
	{ 651, chance = 136 },         -- um item
	{ 6569, { 1, 10 }, chance = 5 } -- de 1 a 10 deste
} },
```

- `draws`  draw a line, `gives`  Gives them all and `picks`  gives some different, as many `count` disser.
- `chance` is the weight of the line near the others: 10 comes out twice as much 5. No `chance`, vale 1.

## Cobrar e entregar

An item that turns to another, or is paid with another, uses one function. Either everything happens, or nothing happens: no one loses what he paid or gets twice.

```lua
local items = include("items")

on.use({
	type = 1234,
	run = function(use)
		if items.trade(use.player, { item = use.item, gives = { { 3043, 1 } } }) then
			use.player:message("Pronto!")
		end
	end,
})
```

| Option |  What is it? |
|---|---|
| `item`, `count` | The item used and how many units of it |
| `items` |  Several items, one unit of each |
| `carried` |  Types and quantities that the player has with him, like `{ { 285, 10 } }` |
| `gives` |  What he gets, same way |
| `overflow` | Where items that do not fit go: `"feet"` (floor) or `"store inbox"` |
| `bound` | With `true`, all new items go to the store inbox, bound to the player like store purchases. |

`items.trade`  already warns the player when it is not possible. To give another warning, use `player:exchange`, who gets the same options and returns the motive.

## Other useful functions

|  Function | What it does |
|---|---|
| `player:start_wait("name", seconds)`, `player:wait_left("name")` | Cooldown stored on the character. With `{ food = item }` or `{ potion = item }` as the final argument, the Bonus Analyser displays it |
| `item:wear_out(n)` |  Spends loads and returns how many left; in the last, the item disappears |
| `player:give_mount("nome")`, `player:give_outfit("nome", 1)` | ♪ By the name that's on ♪ `data/items` |
| `player:strengthen({ slot = 5, lasts = 3600, plus = { melee = 10 } })` |  Bonus for a time; two from the same house (`slot`) do not add up |
| `player:concoct({ item = 36723, lasts = 3600, plus = { melee = 10 } })` | The same, but appears in Cyclopedia as prepared and only runs with the player in the game |
| `player:hand(2874, 1, 14)` |  Gives an item already full: the third number is the liquid |
| `player:achieve("nome")`, `player:count_toward("nome", 100)` | Conquer on time, or once more than she asks |

An item that goes back alone to the state of before, like a doll that moves, has time in `data/items/items.xml`: `duration` e `decayto`.
