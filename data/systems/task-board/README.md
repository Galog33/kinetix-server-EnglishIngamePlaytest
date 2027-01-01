# Task Board

 Everything the Task Board asks for, gives and charges. Change the number, save and open the server again. Wrong value appears on the console with the file name and what is wrong, and the server does not open until fixed.

| File | Contents |
|---|---|
| `task-board.toml` | The rules: odds, prices, talisman, tasks of the week and the four difficulties |
| `deliveries.toml` |  What the deliveries of the week may ask for |
| `shop.toml` |  What Task Points Buy |

 Count the monsters, save progress and give the prizes is with the server, so nothing is given twice.

## What you usually change

- ** Shut it down:** `enabled = false` em `task-board.toml`.
- **More or less monsters:** `kills` (hunting) and `weekly_kills` (week) each `[[difficulty]]`, sempre `[mínimo, máximo]`.
- ** Sell something new:**  copy one `[[offer]]` em `shop.toml`. Serves item, object for the house, mount, clothing or addon.
- **Pedir outro item, ou outra quantidade:** em `deliveries.toml` Put his number in the right number group, the expensive items stay in the groups of few units.

The customer has four difficulties, no more and no less. The wheel's promotion points and the three elite offers are always in the store.

## In your scripts

```lua
player:points("task") -- ou "bounty", "elite", "soulseals"
player:give_points("bounty", 10)
if player:take_points("soulseals", 5) then ... end -- tira tudo ou nada
player:expand_tasks() -- more tasks per week
```
