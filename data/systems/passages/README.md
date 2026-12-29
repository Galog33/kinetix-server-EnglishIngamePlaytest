# Passagens

The places on the map that lead elsewhere: portals, waterfalls, wells, steps, citizenship statues. `passages.toml`, each line is a passage:

```toml
{ at = [32600, 31866, 9], to = [32600, 31862, 9], level = 250, refusal = "You need level 250 to enter." },
```

| Campo | What it does |
|---|---|
| `at` |  Where it is: x, y and walk. It can be a list of places |
| `to` |  Where does it lead? |
| `town` | In place of `to`, the number of the city: leads to her temple |
| `citizen` |  With `town`: the player starts to live there |
| `use` | `true` for something you use, instead of stepping on |
| `effect` | The effect you see: `"teleport"`  If you don't say, `"none"` for none |
| `says`, `tells` |  What appears on the player's head, or as a message to him |
| `achievement`, `times` | The conquest and how many passages she asks |

Who can pass:

| Campo |  What you ask |
|---|---|
| `level` |  This level or more |
| `premium` | Premium account |
| `vocations` |  Only these vocations, promoted or not: `["sorcerer", "druid"]` |
| `quest`, `least` | A mission and how far it needs to have come (1 if not said) |
| `refusal` |  What others read |
| `back` |  Where the others go, if you don't tell them, they come back from where they came from. |

No `to` nem `town`, the passage only bar those who cannot enter.

Fate needs to be a free floor. If a field is wrong, the server warns when opening and tells what line it is, counting from top to bottom.

 Passage that depends on a mission, an item or the day has its own script, in `data/scripts/quests` ou `data/scripts/world`.
