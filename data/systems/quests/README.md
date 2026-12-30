# Quests

What the server stores and displays about each quest. Edit, save and restart the server. Errors appear in the console with the file and reason.

| File | Contents |
|---|---|
| `numbers.toml` | Storage number recording the progress of each quest stage. Scripts, NPCs, doors and the quest log refer to its name |
| `log/` | Quest log, one file per quest. The number at the start of the filename determines the order |

**Do not change a storage number players already have:** they would lose their progress.

## A new quest

1. In `numbers.toml`, assign numbers between 61000 and 65000:

   ```toml
   [quests.Minhas.AnelPerdido]
   Passo = 61000
   Ratos = 61001
   ```

2. Create `log/054-anel-perdido.toml`:

   ```toml
   name = "The Lost Ring"
   starts = { quest = "Minhas.AnelPerdido.Passo", at = 1 }

   [[missions]]
   number = 20001
   name = "The Sewer"
   follows = "Minhas.AnelPerdido.Passo"
   from = 1
   to = 2
   [missions.texts]
   1 = "Kill 10 rats. You have killed {Minhas.AnelPerdido.Ratos}."
   2 = "You found the ring."
   ```

3. In a script, `player:set_quest("Minhas.AnelPerdido.Passo", 1)` starts the quest and `player:quest("Minhas.AnelPerdido.Passo")` returns its progress.

- **`from` and `to`:** the mission appears from `from` and ends at `to`.
- **`text`** applies to all values. With **`texts`**, each text applies until the next number.
- **`{name}`** displays that stage's value; **`{setting.name}`** displays a setting from `data/settings.toml`.
- **`number`** is the mission number in the client and must be unique.
- Add new files at the end of the list to preserve the order of existing quests.
