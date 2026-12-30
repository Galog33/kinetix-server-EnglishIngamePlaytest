# Guilds

The rules for founding and running a guild in game. Everything is in `guilds.toml`: change it, save and start the server again. A wrong value is reported on the console with the reason, and the server does not start until it is fixed.

The window appears in Kinetix OTC, on the guild button. It shows the player the values set here: if a guild costs gold or requires a level, that is written there before they try. Other clients do not have the window, and the rest of the guild (emblem, channel, bank with the NPC, war) works on them.

## What is usually changed

| Write | What it is |
|---|---|
| `enabled = true` | Whether guilds are founded and changed in game |
| `applications = true` | Whether players may apply to a guild |
| `wars = true` | Whether guilds may declare new wars |
| `automatic_promotion = true` | Whether leaders can set goals for automatic rank promotions |
| `events = true` | Whether guilds can announce events |
| `minimum_level = 0` | The level needed to found a guild. 0 is any |
| `cost = 0` | What founding costs, in gold from the character's bank |
| `premium = true` | Whether leader and vice leaders need Premium |
| `one_office_per_account = true` | Whether each account may have only one leader or vice leader |
| `vice_leaders = 4` | How many vice leaders the guild needs. With 0, it starts active |
| `days_to_form = 3` | How many days a new guild has to gather the vice leaders |
| `days_to_recover = 14` | How many days it has to replace missing ones later |
| `maximum_members = 0` | Maximum members. 0 is no limit |
| `application_days = 30` | How many days an application is kept, and how long a rejected player waits |

## War

These are under `[war]`.

| Write | What it is |
|---|---|
| `maximum = 5` | How many wars and declarations a guild may have at once |
| `minimum_days = 7` and `maximum_days = 180` | How many days a war may last |
| `minimum_kills = 10` and `maximum_kills = 1000` | The kill limit that can be agreed |
| `maximum_fee = 2_000_000_000` | The most gold each side can wager |
| `cost = 1_000` | What the war costs, in gold, besides the wager |
| `answer_days = 7` | How many days the other guild has to answer |
| `kills_of_same_victim = 5` | How many deaths of the same person count in 24 hours |

The numbers in the file are those of the official game.

## Automatic promotion

The leader sets the requirements for each member rank: days in the guild, level or achievement points. Once a day at server save, members who meet the requirements for a rank and all ranks below it are automatically promoted. Members are never automatically demoted, and leader and vice-leader ranks are never assigned this way.

A manually demoted member will be promoted again the next day if they still meet the requirements. Change the rank goal to prevent that.

## Events

Leaders and vice-leaders can announce events with a date, time and description, for members or everyone. The settings are under [event].

| Setting | Meaning |
|---|---|
| `maximum = 20` | Maximum simultaneous announced events per guild |
| `days_ahead = 180` | Maximum days in advance |

The official game does not specify these two limits. They are Kinetix defaults.

## Turning it off

Write `enabled = false`, or delete the file. The button disappears from the client, and the server refuses any request. Nothing is lost: existing guilds keep emblem, channel, message, bank and guildhall, and ongoing wars run to the end. The deadlines for gathering vice leaders pause, and start again when you turn it back on.

With `wars = false`, only new wars stop. Declarations that have not started yet are cancelled at no cost.

With `automatic_promotion = false`, automatic promotions stop. With `events = false`, events no longer appear in game. Stored goals and events remain for when the features are re-enabled.
