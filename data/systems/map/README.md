# Map marks

Objects the server places on the map when it starts, without a map editor. Edit the configuration, save and restart. Coordinates are `[east, south, floor]`, as in the map editor.

| File | Contents |
|---|---|
| `doors.toml` | Level, key and quest doors |
| `marks.toml` | Numbers used by scripts to identify levers, objects and tiles |
| `texts.toml` | Signs and books |
| `items.toml` | Items placed on the ground |

- **Level doors:** in `[levels]`, specify the level and locations: `50 = [[32100, 32200, 7]]`.
- **Quest doors:** in `[quests]`, use the name from `../quests/numbers.toml`: `"Minhas.AnelPerdido.Passo" = [[32100, 32200, 7]]`. Opens for players who have started that quest stage.
- **Locations outside the map** are ignored. If a location exists but the door or item is missing, the console reports it.
- The same numbers can also be placed directly in a map editor, with the same result.
- When using another map, the four files may be emptied.
