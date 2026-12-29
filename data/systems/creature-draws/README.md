# Creature draws

Which creatures can be drawn for hunting and weekly tasks, prey and the creature of the day. Change `creature-draws.toml`, save and open the server again.

The server already leaves out every bestiary creature that does not spawn on the map: nobody gets an impossible task. If you put the creature on the map, it joins the draw by itself.

## What you usually change

| Write | What it does |
|---|---|
| `never = ["Rat"]` | Never drawn, even if on the map. For places a player leaves and never returns to |
| `always = ["Yeti"]` | Joins the draw even without spawning on the map. For creatures that only appear through a script, raid or event |
| `only_born_on_the_map = false` | Turns off the map check: all of them join |

Under `[everywhere]`, it applies to every draw. Under `[tasks]`, `[prey]` or `[creature_of_the_day]`, only to that one.

## Good to know

- A name that does not exist in the bestiary appears as a warning on the console.
- The same creature in `never` and in `always` is an error, and the server does not open until fixed.
- Leaving the draw does not remove the creature from the bestiary: kills still count.
- For tasks, the creature still needs the stars the difficulty asks for, in `task-board/task-board.toml`.
- Anyone with a task for a creature that left the draw gets another one on login. A completed task stays, and an active prey lasts until the end.
