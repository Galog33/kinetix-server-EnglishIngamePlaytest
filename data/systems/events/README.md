# Events of the year

Weekends of bonuses and parties, with the dates of each, in `events.toml`. Change, save and open the server again. Wrong value appears on the console with the event name and reason, and the server does not open until fixed.

 Bonuses start and end on their own, without restarting. The parties that have scripts (Christmas, Halloween...) prepare the world when the server opens: their news appears the first time it opens after the date.

## Create an event

```toml
[[event]]
name = "Fim de semana do meu servidor"
description = "Experiência em dobro."
experience = 200
days = [["2027-03-12", "2027-03-15"]]
```

`days` It goes from the first day to the last: here, from Friday to Monday morning. To repeat, add other pairs.

For a few hours a day, use `hours` Then the last day also counts:

```toml
hours = ["18:00", "22:00"]
```

|  Bonus | 100 is the usual. |
|---|---|
| `experience`, `skill` |  Experience; training, also magic |
| `loot`, `boss_loot` | Chance of monster items; of prize bosses for each |
| `births` | 200: Monsters come back in half the time |
| `boss_wait` | 50: half the wait to face the boss again |

|  Other bonuses | |
|---|---|
| `forge = 20` |  Too many points in the chance of merger |
| `double_bestiary`, `double_bosstiary` | `true`: each death counts twice as many |
| `fast_exercise` | `true`: training weapons twice as fast |

 Two events from this file on the same day multiply. If both have the same number, it counts once. Seasonal reward experience bonuses are added according to the experience rules.

`kind` (`"bonus"`, `"special"`, `"seasonal"`), `priority` e `colors`  only change how the client calendar shows the event.

## Client calendar

 Send the events to the client is the site, in the login. `config.toml`  where the site reads his file, and the server writes it every time it opens:

```toml
[world]
festivals_for_website = "caminho/events.json"
```

To turn off all events: `festivals = false`, also in `[world]`.

## In your scripts

```lua
world.has_event("Halloween") -- is the event active now?
world.event_bonus("experience") -- 200 when doubled

-- Extra experience on top of events, until ended by name:
world.give_experience("my party", { percent = 150 })
world.give_experience("dragon night", { percent = 200, premium = true, monsters = { "Dragon" } })
world.end_experience("my party")

world.strengthen_potions(133) -- potions are 33% stronger
world.favor_parties("my party", 10) -- 10% more shared experience; 0 ends it
```

NPCs use `Game.hasEvent` and `Game.getEventBonus`.

## Scripted world events

| File | Contents |
|---|---|
| `parties.toml` | Quantities, chances and rewards for each event: grapes, cakes or babies the world must collect. The quantities match the official values for a full world. Reduce them for smaller populations |
| `mini-changes.toml` | The chance of each daily change: Fury Gate, Yasir, Nightmare Isles, nomads, elephants, spider nests, bank robbery, floods, volcano and others. Set to `0` to disable a change. The implementation is in `data/scripts/world/` |

Each event is implemented in its own file in `data/scripts/events/`. To create an event with a world-wide goal and reward, see `data/lib/events/world_quest.lua`; `bewitched.lua` is a good example.
