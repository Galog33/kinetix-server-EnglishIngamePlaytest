# Ferumbras' Ascension

`habitats.otbm`: the eight rooms of the passage of Zamulosh, before anyone pulls a lever. They are used by `data/scripts/quests/ferumbras_ascension.lua`.

Each lever gives the room the appearance of the room across the hall. The script places a piece of the map in another location:

```lua
world.lay_map("world/quest/ferumbras_ascendant/habitats.otbm", {
	area = { 33634, 32658, 33648, 32673 }, -- which part of the file: west, north, east, south
	by = { -23, 0 }, -- how many steps east and south
})
```

Without the second argument, `world.lay_map` places the entire file at its original location.
