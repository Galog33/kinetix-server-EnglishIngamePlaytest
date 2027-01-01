# Instances

Private copies of hunting areas or boss rooms for a player or their party. Edit `instances.toml`, save it and restart the server. Invalid settings are reported in the console with the reason, and the server will refuse to start until they are corrected.

## Creating an area

1. In the Kinetix map editor's zone palette, create a **Hunt instance** or **Boss instance** zone. Its name is shown to the player.
2. Paint every floor of the hunting area, including stairs. For bosses, paint only the room. Keep the lever outside and the arrival location and exit portal inside.
3. Save. The editor creates a `-zones.xml` file next to the map (`otservbr-zones.xml`). Both belong in `data/world`.
4. Start the server. Any unusable area is reported in the console with the reason.

Instance zones must not overlap.

## How players use instances

**Hunt.** No portal is needed. Near the inside edge, a bar at the bottom of the game shows the hunt, time and entry button. Players remain at the same position in the private copy. Leaving via the button or crossing the dotted boundary returns them to the shared hunt at the same position. Party members enter their party's copy.

**Boss.** The leader pulls the lever and selects the shared room or an instance. Characters standing in the required positions enter, and the boss cooldown is shared. For bosses with difficulty selection, the instance option is in the difficulty window.

The bar is available in Kinetix Client. Other clients can use `!instance` to enter or exit and `!instance room` to select the shared boss room.

Death works as usual. Items and spells that teleport players cannot be used inside. A player's place is reserved temporarily after logout. Once that time expires, they return to the shared hunt.

## Configuration

| Setting | Meaning |
|---|---|
| `maximum` | Maximum simultaneous copies of an area. With 5, two different hunts can have five copies each. With 0, only available space limits copies. |
| `quests` | `true` or `false`, whether quests work inside. |
| `blessings` | Number of blessings required to enter. |
| `loot_loss` | Percentage reduction in each item's drop chance. |

These settings belong under `[hunt]` and `[boss]`. The remaining settings apply to hunts only.

| Setting | Meaning |
|---|---|
| `[time]` `free_minutes`, `premium_minutes` | Daily time per character, reset at server save. |
| `[time]` `experience_loss` | Percentage reduction in monster experience during the second half of the time. |
| `[prices]` `hours` | Price per character level to restore all time, for the first purchase of the day, the second, and so on. `[]` disables purchases. |
| `[prices]` `experience` | Equivalent price to restore full experience gains. |
| `[waits]` `again_seconds` | Wait before entering again. |
| `[waits]` `other_copy_seconds` | Wait before entering another copy of the same hunt. |
| `[waits]` `kept_minutes` | How long an empty copy remains open, reserving places for logged-out players. |
| `[waits]` `stranger_seconds` | How long someone who leaves the party can remain. |
| `[waits]` `steps_from_edge` | Maximum distance in steps from the boundary when entering. |

## Quests

With `quests = false`, quest chests, levers, objects and tiles with action IDs or unique IDs cannot be used inside. Players are notified and can complete the quest in the shared hunt. Doors, including level and quest doors, stairs and holes always work.

With `quests = true`, these objects work. A script that teleports to a fixed world position takes the player outside the instance. Instance-specific quests must account for this.

Items placed on the map are visible but cannot be picked up regardless of the quest setting, because every new copy would otherwise create duplicates.

## Area-specific settings

An area can override settings by its zone name. Unspecified settings use the defaults for its type.

```toml
[[area]]
name = "Cyclops Thais"
maximum = 10
quests = true
```

## Boss rooms with custom scripts

A room with just a lever, boss and monsters supports instances as soon as its zone is painted. A room with custom callbacks (`began`, `fell`, `ended` and others) must explicitly support copies. See `copies` in `data/scripts/fights/README.md`. Until then, the console reports this at startup and only the shared room is available.
