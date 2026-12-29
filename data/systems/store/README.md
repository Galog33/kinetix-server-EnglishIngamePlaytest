# Store

 Every file is a page of the store, and `store.toml`  says their order. Change the price, save and open the server again. Wrong value appears on the console with the file and product.

 Charge the coins, deliver, save the history and send gifts is with the server, always in a single operation: no one pays without receiving.

## A product

```toml
[[product]]
name = "Minotaur Backpack"
description = "Your own words. It may be left out."
picture = "Minotaur_Backpack.png"
price = 200
item = 10327
```

 Every product delivers one of these things: `item`, `unique` (one per character), `charged` (with loads), `kit` (object to the house), `cask`, `outfit`, `addon`, `mount`, `blessing`, `premium` (days), `hireling_job`, `hireling_dress`, `service`, `bundle` (several products together) or `script`.

| Campo | What it does |
|---|---|
| `count` | How many come |
| `amounts` | More than one quantity, each with `count` e `price` |
| `sale` |  Promotion: `{ price = 150, until = "2026-12-31" }`, ou `monthly_until = 7` for days 1 to 7 of every month |
| `new` | Etiqueta de novidade: `true`  or the last day, `"2026-12-31"` |
| `limited` | Time-limited label |
| `featured` | Shows on the front page |
| `closed` | Shows the product without selling, with the reason written here |
| `group` | Add products under a name |

To take out a product, delete his block. New page: create the file and write his name on `pages`, no `store.toml`.

## A product with your rule

Escreva `script = "lucky-box"` on the product and, on `data/scripts/`:

```lua
on.purchase({
	name = "lucky-box",
	refuses = function(player)
		if player:level() < 50 then return "You need level 50." end
	end,
	run = function(player, count)
		player:give(3043, 10 * count)
	end,
})
```

`refuses`  wheel before charge. `run`  return a text or give error, the coins return: check out everything that may fail before giving something.
