# Difficulty of the bosses

The window that opens when the leader pulls the lever of a boss. `boss-difficulty.toml` the numbers and texts of each level remain.

| Campo | What it does |
|---|---|
| `opens_ahead` |  Winning a level frees up to as many above it |
| `damage_per_level`, `health_per_level`, `loot_per_level` | As each level above 1 increases, by % |
| `learning_damage` |  Damage received at level 0 as % of normal |
| `bad_luck_per_victory` | How much up the chance of the best pieces with each win without them, in % |

 Each `[[boss]]` It has the name of the monster and, if you like:

| Campo | What it does |
|---|---|
| `changes` | Phrases that the window shows from the level. What they describe is in the fight script |
| `items` | Items that only fall from the level. `chance` e `more`, the chance grows at each level |
| `titles` |  Securities won when winning at the level |
| `best_pieces` | Items that count for accumulated unlucky; with `luck_ends`, only until the first |

To use the window on another boss, put `difficulty = true` on his lever and add one `[[boss]]`  Here.
