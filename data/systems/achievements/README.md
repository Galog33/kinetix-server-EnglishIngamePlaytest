# Achievements

`achievements.toml`  has the list: name, text, dots and is secret. `number` It's what the client and the character keep: never change or use again.

`rules.toml` It says how to win. Each rule has `achievement`, with the name of the conquest, and what she asks:

|  Rule |  What you ask |
|---|---|
| `[[outfit]]` | One of the clothes of `looks`, `addons`: 0 none, 1 the first, 2 the second, 3 the two |
| `[[mount]]` | One of the mounts of `mounts` |
| `[[bestiary]]` | `count` complete creatures in the bestiary; with `stars`, only those of this difficulty |
| `[[kill]]` | Matar `times`  times the monsters of `monsters`, somados |
| `[[each]]` | Kill each one of `monsters`  at least once |
| `[[trip]]` | Viajar `times`  times with NPCs of `npcs`, or with anyone |
| `[[quest]]` |  Reaching the values of `steps` on missions; `monster` Also kill this monster. |
| `[[repeated]]` |  Each mission of `quests`  made `times`  times |

One more, for example:

```toml
[[kill]]
achievement = "Rat Hunter"
monsters = ["rat", "cave rat"]
times = 500
```

The conquest must be in `achievements.toml`. A wrong name or field is warned when opening the server.

The ones that depend on a single gesture, like using an item, stay in his script: `player:count_toward("Bluebarian", 500)`.
