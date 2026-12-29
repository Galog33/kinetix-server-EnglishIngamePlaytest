<p align="center">
  <a href="docs/index.html"><img src="docs/img/capa.png" alt="Kinetix Server: open-source MMORPG server in Rust for protocol 15.40" width="100%"></a>
</p>

<p align="center">
  <a href="https://github.com/lucasgiovannibr/kinetix-server/actions/workflows/ci.yml"><img src="https://github.com/lucasgiovannibr/kinetix-server/actions/workflows/ci.yml/badge.svg" alt="Upstream automated test status"></a>
  <a href="https://discord.gg/guYz4wAeTp"><img src="https://img.shields.io/badge/Discord-join-5865F2?logo=discord&logoColor=white" alt="Join the Discord server"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-GPL--2.0-blue" alt="GPL-2.0 license"></a>
</p>

<p align="center">
  <a href="docs/index.html"><b>Website</b></a> ·
  <a href="docs/funcionalidades.html">Features</a> ·
  <a href="docs/regras.html">Game Rules</a> ·
  <a href="docs/changelog.html">Changelog</a> ·
  <a href="https://github.com/lucasgiovannibr/kinetix-server/releases/tag/dev">Download</a> ·
  <a href="https://discord.gg/guYz4wAeTp">Discord</a>
</p>

# Kinetix Server

An open-source MMORPG server for protocol 15.40. The engine is written in Rust, and game content is implemented in Lua scripts that are easy to read and modify.

## Independent fork

This repository is the online source code backup for our independent Kinetix development. The original project is maintained by [Lucas Giovanni](https://github.com/lucasgiovannibr/kinetix-server). Our default development branch is `server-main`, the remote for this fork is `online-source-code-backup-server`, and the original project is available as `upstream`.

Clone the fork with its local remote name:

```sh
git clone --branch server-main --origin online-source-code-backup-server https://github.com/Galog33/kinetix-server-V0.2-Galog.git
cd kinetix-server-V0.2-Galog
git remote add upstream https://github.com/lucasgiovannibr/kinetix-server.git
```

We develop locally and publish explicit source code checkpoints with `git push online-source-code-backup-server server-main`. Upstream updates are integrated deliberately. Our server-specific additions are the `/forceperiod` staff command for ambient day and night sounds and a fallback for fresh corpses that need loot containers. The local deployment, account data, database backups and client assets need their own backups.

> **In development.** Kinetix can already be installed and played, but it is not yet ready to run as a public server.

## Highlights

- **Lightweight.** Uses 328 MB of memory with the full map and approximately 83,000 monsters, and starts in up to 2.5 seconds.
- **Protects player data.** Every item has a unique ID, and a trade is saved for both participants or for neither. Progress is saved every five minutes and on logout.
- **Included content.** Approximately 1,700 monsters and 1,000 NPCs, along with quests, bosses, spells and raids.
- **Easy to customize.** Monsters, NPCs and spells are defined in short Lua tables, with documentation to guide development.
- **Administration support.** Optional server health page, Prometheus metrics and automatic backups.

## What already works

| Area | Features |
|---|---|
| World and characters | Full map, items, backpacks, outfits, titles and rankings |
| Combat and hunting | Weapons, spells, runes, monsters, bosses, PvP, death and hunting analyzers |
| Progression | Forge, Wheel of Destiny, weapon proficiency, Prey, Bestiary, tasks and imbuements |
| Towns and economy | NPCs, store, daily rewards, bank, depot, mail, market, houses and secure trading |
| Groups and communication | Parties, guilds, group finder, chat channels and friend list |

The [features page](docs/funcionalidades.html) lists what has been verified in game, what has been covered by automated tests, and what remains to be implemented or verified.

## Performance

| Players | Memory |
|---|---|
| None, with the world loaded | 328 MB |
| 1,000 simulated | 511 MB |
| 2,000 simulated | 685 MB |

Measured on December 24 and 25, 2026 on the same computer. The measurements with players show peak memory usage during the tests. Extended tests over several hours and tests with real players are still outstanding.

## Getting started

### Requirements

| Item | Purpose |
|---|---|
| MySQL 8 | Stores game data and accounts. The server creates its own tables in empty databases. |
| [Kinetix AAC](https://github.com/lucasgiovannibr/kinetix-aac) | The website, which creates accounts and handles login. |
| [Kinetix OTC](https://github.com/lucasgiovannibr/kinetix-otc) | The game client. |
| Two files from the 15.40 client and a map | These are not included. The [data directory guide](data/README.md#files-you-provide) explains where to obtain and install them. |
| An RSA key | Must match the client's key. See `LEIA-ME.txt` for details. |

### Download a prebuilt package

1. Download the Windows or Linux package from the [upstream releases page](https://github.com/lucasgiovannibr/kinetix-server/releases/tag/dev). The package is rebuilt whenever a change passes the upstream tests.
2. Extract it and follow [`LEIA-ME.txt`](packaging/LEIA-ME.txt), which covers everything from creating the databases to entering the game.

### Build from source

In addition to the requirements above, you need [Rust](https://rustup.rs) and a C compiler.

```sh
git clone --branch server-main --origin online-source-code-backup-server https://github.com/Galog33/kinetix-server-V0.2-Galog.git
cd kinetix-server-V0.2-Galog
cp config.example.toml config.toml
```

In `config.toml`, fill in the RSA key, world, database settings and map name. Every option has an English explanation next to it. Then run:

```sh
cargo run --release
```

The server is ready when `listening on` appears.

## Creating content

A new command is a `.lua` file in `data/scripts`:

```lua
on.say({
	words = "!cheer",
	about = "Lights fireworks on a player.",
	takes = { { "player", "player" } },
	run = function(player, given)
		world.effect(given.player:position(), "holy")
		player:message("You cheered for " .. given.player:name() .. ".")
	end,
})
```

The server reads the file on startup, validates the player's input and explains any errors.

Guides: [scripts](data/scripts/README.md) · [spells](data/scripts/spells/README.md) · [items and objects](data/scripts/items/README.md) · [quests](data/scripts/quests/README.md) · [bosses](data/scripts/fights/README.md) · [monsters](data/monsters/README.md) · [NPCs](data/npcs/README.md) · [raids](data/raids/README.md) · [store and other systems](data/systems/README.md)

## Architecture

```mermaid
flowchart LR
    C[Clients] <--> N[Network]
    N <--> G[Game<br>world and rules]
    G <--> L[Lua scripts]
    G <--> B[Database]
    B <--> M[(MySQL)]
```

A single thread manages the world. The network and database run separately and communicate with it through messages.

| Directory | Responsibility |
|---|---|
| [`kinetix-server`](crates/kinetix-server) | Executable, configuration and coordination of components |
| [`kinetix-game`](crates/kinetix-game) | Game world and rules |
| [`kinetix-lua`](crates/kinetix-lua) | Lua scripting |
| [`kinetix-net`](crates/kinetix-net) | Connections and client input |
| [`kinetix-protocol`](crates/kinetix-protocol) | Protocol 15.40 message formats |
| [`kinetix-db`](crates/kinetix-db) | Database reads and writes |
| [`kinetix-data`](crates/kinetix-data) | Loading map, items and other data files |
| [`kinetix-core`](crates/kinetix-core) | Shared fundamental types |

## Community

The project's [Discord server](https://discord.gg/guYz4wAeTp) brings together the server, client, website and ideas for upcoming systems.

Found a bug or a rule that differs from the official game? [Open an upstream issue](https://github.com/lucasgiovannibr/kinetix-server/issues/new/choose) and choose the appropriate form. For game rules, a video or an official page is particularly helpful because several rules are still marked as needing verification.

If you plan to modify the code, these checks run on each change:

```sh
cargo fmt --all --check
cargo clippy --workspace --all-targets --locked -- -D warnings
cargo test --workspace --locked
```

## Authors and license

Created and maintained by **Lucas Giovanni** ([@lucasgiovannibr](https://github.com/lucasgiovannibr)). Copyright (C) 2026 Lucas Giovanni.

Distributed under [GPL-2.0](LICENSE). You may use, modify and redistribute the project. When redistributing it, retain the attribution notices and publish the source under the same license. Third-party content is credited in [AUTHORS](AUTHORS) and in the [data directory credits](data/README.md#credits).

An independent project with no affiliation with CipSoft. Tibia is a registered trademark of CipSoft GmbH.
