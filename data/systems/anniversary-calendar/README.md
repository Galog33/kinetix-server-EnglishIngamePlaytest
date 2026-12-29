# Birthday Calendar

A window with a gift a day, from December 1st to January 7th, and a mount for those who took many. Everything stays in `anniversary-calendar.toml`: change, save and open the server again. Wrong value appears on the console with the day and the reason, and the server does not open until fixed.

 Give each gift and mount it once is only with the server. The day changes in the save server.

## What you usually change

- ** Dates:** `first_day` e `until`. Mudar `first_day`  starts a new calendar, from scratch for everyone. The client writes "December 01" on the first day, whatever the date.
- ** Presents:**  each `[[day]]`  gives one or more things:

| On time. | For a while, in percentage |
|---|---|
| `cosmetic_tokens`, `prey_wildcards`, `hunting_points`, `bounty_points`, `presents` | `loot`, `bestiary`, `weapon_experience`, `bounty_experience`, `onslaught`, `ruse`, `momentum`, `transcendence`, `amplification` |

- **How long the bonuses last:** `favor_minutes`. Just count the time in struggle. A new bonus changes the previous one, and the customer asks first.
- ** Experience:**  Each gift taken sum `experience`, even `most_experience`.
- **A montaria:**  how many gifts she asks for, since when and what they are, in `[mount]`. O NPC Desmond Cheers, in Thais' warehouse, uses these values.
- **Desligar:**  delete the folder, or all `[[day]]`.

The client shows up to 40 days.

## In your scripts

```lua
player:open("calendar")
world.calendar_is_on()
player:calendar_mount() -- "claims", "waits", "ready", "chosen" ou "over"
player:choose_calendar_mount("horse", "red")
```
