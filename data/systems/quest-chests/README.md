# Chests of quests

 What's in the chests, bones and shelves of the quests, once for each character. `chests.toml`, each line is a trunk:

```toml
{ at = [32171, 32197, 7], name = "shortswordbook", gives = [[2821, 1]], written = "traitors" },
```

| Campo | What it does |
|---|---|
| `at` |  Where it is on the map: x, y and walk |
| `name` | The name saved in the character. Each chest has its own, and it never changes: whoever has opened it depends on it |
| `quest` | In place of `name`The mission of the diary. Opens for those in `from` (0 if not said) and leads to `to`  Of several with the same mission, only one gives the prize |
| `begun` |  Only for those who have already begun the mission |
| `gives` |  What he gives: type and quantity of every thing. Either everything comes, or nothing |
| `one_of` | In place of `gives`, draw one of these |
| `inside` | The guy in the bag where everything comes |
| `filled` | The liquid of the vials and jars by number 0 is empty |
| `key` | The number of the door the key opens |
| `takes` | An item he asks for in return |
| `written` | The text of the book or ticket, which is at the end of the file |
| `hours` |  After how many hours there's something new |
| `fades` |  What he gives starts to break up on time |
| `says`, `effect`, `achievement`, `also` |  What the player says, the effect, the conquest and another mission that changes together |

## Chests made in the map editor

 Those who prefer to mount the chest in the editor do not need this list: put the prizes inside it, the action id 2000 and a unique number (unique id) that no other uses. Each character gets a copy of what is inside, and the trunk remains full.

 Chest that asks for more than that has its own script, in `data/scripts/quests`.
