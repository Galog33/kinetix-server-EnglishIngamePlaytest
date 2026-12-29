# Raids

Every `.toml` file of this folder is read when the server starts. A file with a
mistake is left out as a whole, and the server tells which one and why.

```toml
[[raid]]
name = "Rats in Thais"
every = "15-30 days"
lasts = "4:00:00"

[[raid.warning]]
at = "0:00"
text = "Rat Plague in Thais!"

[[raid.wave]]
at = "0:15"
areas = [{ from = [32331, 32182, 7], to = [32426, 32261, 7] }]
monsters = [
    { name = "Rat", amount = 10 },
    { name = "Cave Rat", amount = [5, 10] },
]
```

A raid has as many warnings and waves as you want, and each belongs to the
`[[raid]]` above it.

| What | Meaning |
|---|---|
| `every` | `15-30 days`: any moment between 15 and 30 days after it last came. `3 hours`: every 3 hours from the server save on. Without it, the raid only comes with `/raid` |
| `lasts` | After this long, what is left of its monsters goes away. It starts early enough to end before the server save |
| `at` | How long after the start: `minutes:seconds` or `hours:minutes:seconds` |
| `areas` | From corner to corner, or `{ at = [x, y, z] }`, or `{ at = [x, y, z], radius = 10 }`. With more than one, a wave comes to one of them |
| `amount` | `10`, or `[5, 10]` for any amount between them |

Monsters never appear in protection zones and houses. When a raid comes next is
kept in the database, so a restart changes nothing. One that was to come while
the server was closed is missed.

`/raid Rats in Thais` starts one at once, and `/listraid` tells when each comes.
