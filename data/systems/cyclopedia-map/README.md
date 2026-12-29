# Map of Cyclopedia

The areas that each character discovers, the points of interest and donations. Change, save and open the server again. Wrong value appears on the console with the file name and the reason, and the server does not open until fixed.

| File | Contents |
|---|---|
| `map.toml` | The rules: points per area, speed of those who explored, donations, invasion notices |
| `areas.toml` | The areas, the parts of each one and the conquest of those who discover everything |
| `points.toml` |  Where points of interest may appear |
| `passages.toml` | Inputs that the map shows after the area is almost all discovered |
| `ground.txt` |  Which part belongs to each piece of the map. It is not for editing by hand |

 Saving progress, charging donations and speeding up monsters is with the server.

## What you usually change

- **Easier or harder:** `points_to_find` e `find_range`.
- **Speed bonus:** `[speed]`.
- **Price for monsters to return faster:** `price` em `[respawn]`. It is from all server together: download on a small server.
- **One point in a bad place:**  Delete his position in `points.toml`.
- ** Area without Echo Raids:** `echoes = false` in the part, in `areas.toml`.

## If you use another map

The design of the areas and their numbers are from the client and do not change. Areas where your map is different may run out of points: delete the line from the part in `points.toml`, e ela deixa de contar.

## In your scripts

```lua
player:areas_discovered() -- discovered and total area counts
world.map_part(position) -- name and number of the map part containing a location
world.show_raid("Minha invasão", { at = position, running = true }) -- no mapa
world.show_raid("Minha invasão") -- tira
```
