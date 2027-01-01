# Battle Pass

A season contains missions that award points and a reward track. Players view the track, open reward chests and spend surplus points through the Battle Pass window in OTClient. The pass is disabled by default until the season is ready.

## Files

| File | Contents |
|---|---|
| `battle-pass.toml` | Enable or disable the pass and set season-wide rules for points, mission counts, exchanges, level purchases and exercise weapons. |
| `seasons/` | One file per season containing dates, the reward track, missions, rewards and the shop. |

Edit, save and restart the server. Invalid values are reported in the console with the file and reason. The server will refuse to start until they are corrected.

## Enabling and disabling

Set `enabled = true` in `battle-pass.toml` to enable it and `enabled = false` to disable it. While disabled, progress is paused and previous achievements remain saved. Season days continue to pass.

## Creating a season

1. Copy the last file in `seasons/` and assign a new number and name, for example `02-nome.toml`. The filename is for the administrator only.
2. Change `number`, `name`, missions and rewards.
3. Enter the start date in `first_day`. Without it, the season remains a draft and does not start.

Seasons begin and end automatically at server save. Prepare the next season before the current one ends. Seasons cannot overlap. Keep past season files as records. At startup, the console reports the active or next season.

| Season setting | Meaning |
|---|---|
| `number` | Unique season number. All players start from zero in a new season. |
| `name` | Name shown to players. |
| `first_day` | Start date, at server save. |
| `weeks` | Season duration in weeks. |
| `levels`, `level_points` | Number of reward track levels and points required for each. |

| Setting in `battle-pass.toml` | Meaning |
|---|---|
| `[bronze]`, `[silver]`, `[gold]` | Points per mission and number per week. |
| `[daily]` | Equivalent settings per day. |
| `[premium_daily]` | Additional daily missions for Premium Battle Pass buyers. |
| `[exercise.regular]`, `[exercise.durable]` | Exercise items that rewards can grant. Add another block for a different size. |
| `[already_owned]` | Compensation if the player already owns the reward outfit or mount. |
| `[level_sale]` `last_weeks` | Number of final weeks during which levels are sold in the Store. `0` disables sales. |
| `[exchange]` `prices` | Mission exchange price per character level for the first exchange of the day, second, etc. `[0]` permits one free exchange and `[]` disables exchanges. |

Weekly missions remain available until the season ends, including past weeks for late starters. Daily missions change at server save.

During an active season, keep `number`, `first_day`, existing mission `key` values and already reached level rewards unchanged.

## Rewards

Each level may contain a free and a Premium chest.

```toml
[[prize]]
level = 10
free = { prey_wildcards = 1 }
premium = { exercise = "durable" }
```

| Reward | Meaning |
|---|---|
| `exercise = "regular"` | Exercise weapon for the vocation. Knights receive the weapon for their highest skill. |
| `prey_wildcards = 2` | Prey Wildcards. |
| `xp_boost_minutes = 60` | Additional time for the Store's 50% XP Boost, up to 12 hours banked. |
| `item = { id = 3043, count = 5 }` | A non-tradable item. |
| `decoration = 28675` | A house decoration in a kit. |
| `outfit = { male = 1444, female = 1445, addons = 3 }` | An outfit. |
| `mount = 111` | A mount. |

Item rewards go to the Store Inbox. If they do not fit or the character has reached the Prey Wildcard limit, the chest remains unopened.

When a season ends, outstanding rewards are delivered automatically the next time the character logs in. Rewards that cannot fit wait until another login. The character retains the level and points of each season, so keep its file.

## Premium Battle Pass

The Store product `Premium Battle Pass` is configured in `data/systems/store/useful-things.toml`, including its price. It appears only when the pass is enabled and can be bought once per character during a season. Late buyers can also open Premium chests for levels already reached.

## Purchasing levels

The `Battle Pass Level` product is in the same Store file as the Premium pass. Levels can be purchased only during the final weeks and never beyond the end of the reward track.

## Battle Pass shop

Players continue earning points after the final level. These can be spent in the season shop.

```toml
[[shop]]
price = 1_200
gives = { mount = 208 }
```

`price` is in points, and `gives` accepts the same values as rewards. To bring back an item from a past season, add `from_season = 1` with its season number. It appears under past seasons. Surplus points carry over to the next season. During an active season, only append entries to the list.

## Missions

Each `[[mission]]` can be randomly assigned to a character. Every category needs at least one more mission without a `level` restriction than the number assigned at a time, so that exchanges are always possible.

| `goal` | What counts |
|---|---|
| `kill` | Creatures killed. `class = "dragon"` restricts the Bestiary class, and `creatures = ["Dragon Lord"]` restricts creature names. |
| `kill-influenced` | Influenced or fiendish creatures. |
| `kill-boss` | Bosstiary bosses. |
| `finish-bounty` | Completed bounty tasks. |
| `finish-weekly-task` | Completed weekly tasks. |
| `train` | Exercise weapon charges spent on a training dummy. |

`amount` is the required quantity and `level`, if present, is the minimum level for receiving the mission.

Creature kills count for players who damaged the creature and party members sharing experience with them. Summoned creatures do not count. Characters without a vocation cannot participate.
