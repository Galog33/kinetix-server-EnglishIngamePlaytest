# Kinetix Server - Copyright (C) 2026 Lucas Giovanni
# SPDX-License-Identifier: GPL-2.0-only
"""Copies the characters of a Canary server into the database of Kinetix.

Usage: python from_canary.py config.toml [--write] [--skip "Name"]... [--only "Name"]...

It needs Python 3.11 or newer and the driver: pip install pymysql cryptography

Both databases come from [database] in config.toml: `website` has the tables
of Canary, which are only read, and `name` is the one of the game. Open the
server once, so that it creates its tables, and close it before this.

Without --write it goes through everything, tells what it found and leaves
nothing written. With it, the same is done first, and only if there was no
problem the copy is made. Characters that are already in the game are left as
they are, so it can be run again. With --only, just the characters named come,
without guilds, houses, the market or the data of the world.

It brings items, depot, inbox, rewards, stash, skills, quests, bestiary, charms,
preys, wheel, weapon proficiency, outfits, mounts, hirelings, friends, deaths,
guilds, houses and the market. The history of the forge and of daily rewards
and the hunting tasks stay behind.
"""

import argparse
import json
import math
import pathlib
import re
import struct
import sys
import time
import tomllib
from collections import defaultdict

try:
    import pymysql
except ImportError:
    sys.exit("the MySQL driver is missing: pip install pymysql cryptography")

MONTH = 30 * 24 * 60 * 60
BODY, KEPT, INSIDE, TILE = range(4)
LAST_BOX, INBOX, REWARDS = 20, 100, 101
DEEPEST = 16


class Problem(Exception):
    """Something of the old database that is not understood."""


def small(value, most):
    """Zero for what does not fit, as for what is not there."""
    return value if value is not None and 0 <= value <= most else 0


# What the old database keeps in bytes.


class Bytes:
    def __init__(self, data):
        self.data, self.at = data, 0

    def left(self):
        return len(self.data) - self.at

    def raw(self, size):
        if size > self.left():
            raise Problem("it ends too early")
        self.at += size
        return self.data[self.at - size : self.at]

    def take(self, kind):
        return struct.unpack("<" + kind, self.raw(struct.calcsize("<" + kind)))[0]

    def text(self):
        # The bytes the client sent, which are Latin-1.
        return self.raw(self.take("H")).decode("latin-1")

    def varint(self):
        number = 0
        for shift in range(0, 64, 7):
            byte = self.take("B")
            number |= (byte & 0x7F) << shift
            if byte < 0x80:
                return number & 0xFFFF_FFFF_FFFF_FFFF
        raise Problem("a number is too long")

    def field(self):
        """A field of Protocol Buffers: its number and what it has."""
        tag = self.varint()
        match tag & 7:
            case 0:
                return tag >> 3, self.varint()
            case 1:
                return tag >> 3, self.take("d")
            case 2:
                return tag >> 3, self.raw(self.varint())
        raise Problem("unknown kind of field")


ATTRIBUTES = {
    1: ("store_time", "q"),
    4: ("action_id", "H"),
    5: ("unique_id", "H"),
    6: ("text", None),
    7: ("description", None),
    10: ("depot_id", "H"),
    14: ("house_door", "B"),
    16: ("duration", "i"),
    17: ("decaying", "B"),
    18: ("written_at", "q"),
    19: ("written_by", None),
    20: ("sleeper", "I"),
    21: ("sleeping_since", "I"),
    24: ("name", None),
    25: ("article", None),
    26: ("plural", None),
    27: ("weight", "I"),
    28: ("attack", "i"),
    29: ("defense", "i"),
    30: ("extra_defense", "i"),
    31: ("armor", "i"),
    32: ("hit_chance", "b"),
    33: ("shoot_range", "B"),
    34: ("special", None),
    35: ("imbuement_slots", "i"),
    36: ("open_window", "B"),
    38: ("loot_categories", "I"),
    39: ("amount", "H"),
    40: ("tier", "B"),
    42: ("store_category", None),
    43: ("owner", "I"),
    44: ("obtain_categories", "I"),
    45: ("mantra", "i"),
}
COUNTS = {12: "B", 15: "B", 22: "H"}
CONTENTS = 23
CUSTOM = (37, 41)
IMBUEMENTS = {"500": "imbuement_1", "501": "imbuement_2", "502": "imbuement_3"}


def attributes_from(data):
    """The count, the attributes and how many items are inside, if it tells."""
    count, found = None, {}
    while data.left():
        tag = data.take("B")
        if tag == 0:
            break
        if tag in COUNTS:
            count = data.take(COUNTS[tag])
        elif tag == CONTENTS:
            return count, found, data.take("I")
        elif tag in CUSTOM:
            read_custom(data, found)
        elif tag in ATTRIBUTES:
            name, kind = ATTRIBUTES[tag]
            found[name] = data.take(kind) if kind else data.text()
        else:
            raise Problem(f"unknown attribute {tag}")
    return count, found, None


def read_custom(data, found):
    """Values that scripts attached under names of their own."""
    for _ in range(data.take("Q")):
        name = data.text()
        match data.take("B"):
            case 1:
                value = data.text()
            case 2:
                value = data.take("q")
            case 3:
                value = data.take("d")
                if not math.isfinite(value):
                    raise Problem("a number is not finite")
            case 4:
                value = data.take("B") != 0
            case kind:
                raise Problem(f"unknown kind of value {kind}")
        if name in IMBUEMENTS and type(value) is int:
            # The number in one byte, then the time.
            number, seconds = value & 0xFF, value >> 8
            if number and 0 < seconds <= 0xFFFF_FFFF:
                found[IMBUEMENTS[name]] = number << 32 | seconds
        else:
            found[f"custom.{name}"] = value
    bring_podium(found)


def packed(kind, *values):
    return struct.unpack("<q", struct.pack("<" + kind, *values))[0]


def bring_podium(found):
    # Every podium that ever showed something has this one.
    if type(found.get("custom.PodiumVisible")) is not int:
        return

    def take(name, most=0xFFFF):
        value = found.pop(f"custom.{name}", 0)
        return small(value if type(value) is int else 0, most)

    def colors(start):
        return [take(start + part, 0xFF) for part in ("Head", "Body", "Legs", "Feet")]

    own, riding = colors("Look"), colors("LookMount")
    look, item = take("LookType"), take("LookTypeEx")
    addons, mount = take("LookAddons", 0xFF), take("LookMount")
    race, facing = take("PodiumMonsterRaceId"), take("LookDirection")
    hidden = found.pop("custom.PodiumVisible") == 0
    for spare in ("MonsterVisible", "PastLookType", "PastLookMount"):
        take(spare)
    # It said there what it shows.
    found.pop("name", None)
    facing = facing if facing in (0, 1, 3) else 2
    found["podium"] = packed("BBHI", facing, hidden, race, 0)
    if look or item:
        found["podium_figure"] = packed("HH4B", look, addons if look else item, *own)
    if mount:
        found["podium_mount"] = packed("HH4B", mount, 0, *riding)


def value_from(blob, deepest=DEEPEST):
    """What a script kept: a message whose only field tells the kind."""
    data = Bytes(blob)
    kind, value = data.field()
    if data.left():
        raise Problem("there is more than one value")
    match kind, value:
        case 1, bytes():
            return value.decode("utf-8")
        case 2, int():
            return value - (1 << 64) if value >> 63 else value
        case 3, float() if math.isfinite(value):
            return value
        case 6, int():
            return value != 0
        case (4 | 5), bytes() if deepest > 0:
            data, entries = Bytes(value), []
            while data.left():
                number, entry = data.field()
                if number != 1 or type(entry) is not bytes:
                    raise Problem("unknown value")
                entries.append(entry)
            if kind == 4:
                return [value_from(entry, deepest - 1) for entry in entries]
            return dict(entry_from(entry, deepest - 1) for entry in entries)
    raise Problem("unknown value")


def entry_from(blob, deepest):
    data, name, found = Bytes(blob), "", []
    while data.left():
        match data.field():
            case 1, bytes() as text:
                name = text.decode("utf-8")
            case 2, bytes() as value:
                found = [value_from(value, deepest)]
            case _:
                raise Problem("unknown value")
    if not found:
        raise Problem("a name has no value")
    return name, found[0]


def named_value(name, blob):
    try:
        value = value_from(blob)
    except (Problem, UnicodeDecodeError) as problem:
        raise Problem(f"value {name!r} is damaged: {problem}") from None
    if not is_name(name):
        raise Problem(f"value {name!r} has a name that cannot be kept")
    return value


def is_name(name):
    printable = all(ord(it) >= 32 and not 127 <= ord(it) < 160 for it in name)
    return 0 < len(name.encode()) <= 190 and printable


def races(blob):
    blob = blob or b""
    return [it for (it,) in struct.iter_unpack("<H", blob[: len(blob) // 2 * 2])]


def triples(blob):
    blob = blob or b""
    return struct.iter_unpack("<3B", blob[: len(blob) // 3 * 3])


# Both databases.


class Item:
    __slots__ = ("attributes", "count", "id", "place", "type")

    def __init__(self, id, place, type, count, attributes):
        self.id, self.place, self.type = id, place, type
        self.count, self.attributes = count, attributes


class Copy:
    """One pass over everything. Unless it writes, all of it is undone."""

    def __init__(self, link, old, new, monsters, skipped, only, writes):
        self.monsters = monsters
        self.link, self.old, self.new = link, f"`{old}`", f"`{new}`"
        self.skipped, self.only, self.writes = skipped, only, writes
        self.problems, self.told = [], []
        if writes:
            # Numbers of items come from the number of the run, as those of the
            # server do. It also stops a server that was left open.
            run = self.run(f"INSERT INTO {self.new}.server_runs () VALUES ()")
            link.commit()
        else:
            runs = f"SELECT COALESCE(MAX(id), 0) + 1 AS id FROM {self.new}.server_runs"
            run = self.rows(runs)[0]["id"]
        self.last_item = run << 40

    def next_item(self):
        self.last_item += 1
        return self.last_item

    def rows(self, sql, *values):
        with self.link.cursor() as cursor:
            cursor.execute(sql.replace("OLD.", f"{self.old}."), values or None)
            return cursor.fetchall()

    def run(self, sql, *values):
        with self.link.cursor() as cursor:
            cursor.execute(sql, values or None)
            return cursor.lastrowid

    def add(self, table, columns, rows, more=""):
        """Rows that must not be there yet, unless `more` says what to do."""
        rows = list(rows)
        names = ", ".join(f"`{it}`" for it in columns.split())
        marks = ", ".join(["%s"] * len(columns.split()))
        with self.link.cursor() as cursor:
            sql = f"INSERT INTO {self.new}.{table} ({names}) VALUES ({marks}) {more}"
            for start in range(0, len(rows), 500):
                cursor.executemany(sql, rows[start : start + 500])

    def known(self, sql):
        return self.rows(f"SELECT EXISTS({sql.replace('NEW.', self.new + '.')}) AS it")[0]["it"]

    def part(self, name, work):
        """Does something whole or not at all."""
        try:
            self.link.begin()
            result = work()
            self.link.commit() if self.writes else self.link.rollback()
            return result
        except (Problem, UnicodeDecodeError, struct.error, pymysql.MySQLError) as problem:
            if not self.link.open:
                raise
            self.link.rollback()
            self.problems.append(f"{name}: {problem}")

    def everything(self):
        fresh = not self.known("SELECT 1 FROM NEW.characters")
        if not self.only:
            self.part("data of the world", lambda: self.world_data(fresh))
        here = {it["id"] for it in self.rows(f"SELECT id FROM {self.new}.characters")}
        everyone = self.rows("SELECT id, name FROM OLD.players ORDER BY id")
        if self.only:
            everyone = [it for it in everyone if it["name"].casefold() in self.only]
            for name in sorted(self.only - {it["name"].casefold() for it in everyone}):
                self.problems.append(f"there is no character {name}")
        items = came = 0
        absent = set()
        for one in everyone:
            if one["id"] in here:
                self.told.append(f"{one['name']} is already in the game and stays as it is")
            elif one["name"].casefold() in self.skipped:
                absent.add(one["id"])
                self.told.append(f"{one['name']} is left out, with its houses and offers")
            else:
                number = self.part(one["name"], lambda one=one: self.character(one["id"]))
                came += number is not None
                items += number or 0
        self.told.append(f"characters: {came}, with {items} items")
        if self.only:
            return
        self.present = {it["id"] for it in everyone} | here
        self.present -= absent
        self.part("guilds", self.guilds)
        self.part("houses", self.houses)
        self.part("market", self.market)

    # What belongs to one character.

    def character(self, id):
        [row] = self.rows("SELECT * FROM OLD.players WHERE id = %s", id)
        data = self.character_data(id, row)
        look = self.wardrobe(id, data)
        hunts = self.hunts(id, data)
        self.masteries(row, hunts)
        items = self.items(id)
        self.lamps(id, items)
        self.lay(items, character=id)  # Checks them before anything is written.
        prey = self.preys(id)
        bosses = self.rows("SELECT * FROM OLD.player_bosstiary WHERE player_id = %s", id)
        charms = self.rows(
            "SELECT max_charm_points AS points, max_minor_charm_echoes AS echoes, charm_expansion, "
            "charms, `tracker list` AS tracked FROM OLD.player_charms WHERE player_id = %s",
            id,
        )
        boss, charm = (it[0] if it else {} for it in (bosses, charms))
        for race in races(charm.get("tracked")) + races(boss.get("tracker")):
            if race in hunts:
                hunts[race]["tracked"] = 1
        # Two bytes of the race and one of the tier for each charm.
        owned = [
            (number, tier, low | high << 8)
            for number, (low, high, tier) in enumerate(triples(charm.get("charms")))
            if number < 25 and 1 <= tier <= 3
        ]
        given = sum(sum((50, 100, 200)[:tier]) for it, tier, _ in owned if MAJOR >> it & 1)
        # A limit was once raised by one; it goes up to the next step.
        limit = min(max(row["forge_dust_level"], 100), 4600)
        limit = 100 + -((100 - limit) // 20) * 20
        wheel = self.wheel(id, data)
        values = {
            "id": id,
            "account_id": row["account_id"],
            "name": row["name"],
            "sex": row["sex"],
            "vocation": row["vocation"],
            "town_id": row["town_id"],
            "experience": row["experience"],
            "health": row["health"],
            "mana": row["mana"],
            "soul": row["soul"],
            "stamina_minutes": row["stamina"],
            "offline_training_seconds": row["offlinetraining_time"],
            "x": row["posx"],
            "y": row["posy"],
            "z": row["posz"],
            "look": row["looktype"],
            "look_head": row["lookhead"],
            "look_body": row["lookbody"],
            "look_legs": row["looklegs"],
            "look_feet": row["lookfeet"],
            "look_addons": row["lookaddons"],
            "mount": look["mount"],
            "charm_points": max(charm.get("points", 0), 0),
            "charm_echoes": max(charm.get("echoes", 0) - given, 0),
            "charm_expansion": bool(charm.get("charm_expansion")),
            "prey_cards": small(row["prey_wildcard"], 0xFFFF_FFFF),
            "third_prey": any(it["slot"] == 2 and it["state"] for it in prey),
            "boss_one": boss.get("bossIdSlotOne", 0),
            "boss_two": boss.get("bossIdSlotTwo", 0),
            # It counted from one.
            "boss_removals": max(boss.get("removeTimes", 0) - 1, 0),
            "loot_to_backpack": bool(row["quickloot_fallback"]),
            "is_staff": row["group_id"] >= 4,
            "dust": min(max(row["forge_dusts"], 0), limit),
            "dust_limit": limit,
            "wheel_scrolls": wheel["scrolls"],
            "wheel_began": wheel["began"],
            "gift_left": wheel["gift"],
        }
        for column, old in (("last_login_at", "lastlogin"), ("last_logout_at", "lastlogout")):
            values[column] = moment(row[old]) if row[old] else None
        first = "SELECT 1 FROM NEW.characters WHERE account_id = " + str(row["account_id"])
        befriends = not self.known(first)
        # Names belong to the website, and here somebody may still have it.
        self.run(
            f"UPDATE {self.new}.characters SET name = CONCAT('#', id) WHERE name = %s", row["name"]
        )
        self.add("characters", " ".join(values), [tuple(values.values())])
        self.skills(id, row)
        for table, columns, rows in (
            ("character_outfits", "look addons", look["outfits"].items()),
            ("character_companions", "kind companion", look["companions"]),
            ("character_charms", "charm tier race", owned),
            ("character_wheel", "slice points", wheel["points"].items()),
            ("character_mods", "is_supreme number grade", wheel["grades"]),
        ):
            self.add(table, f"character_id {columns}", ((id, *it) for it in rows))
        self.add(
            "character_hunts",
            "character_id race kills tracked mastered warden",
            ((id, race, *it.values()) for race, it in hunts.items()),
        )
        self.add(
            "character_gems",
            "character_id number quality first_mod second_mod supreme_mod is_locked vessel",
            ((id, number, *gem) for number, gem in enumerate(wheel["gems"], 1)),
        )
        self.write_preys(id, prey)
        self.weapons(id, data)
        self.history(id, row["name"])
        if befriends:
            self.friends(row["account_id"])
        self.add("items", ITEM, self.lay(items, character=id))
        self.write_data("character_data", data, id)
        return len(items)

    def skills(self, id, row):
        skills = [(id, 0, row["maglevel"], row["manaspent"])]
        for number, it in enumerate("fist club sword axe dist shielding fishing".split(), 1):
            skills.append((id, number, row[f"skill_{it}"], row[f"skill_{it}_tries"]))
        self.add("character_skills", "character_id skill level tries", skills)
        blessed = ((id, it, max(row[f"blessings{it}"], 0)) for it in range(1, 9))
        self.add(
            "character_blessings", "character_id blessing amount", (it for it in blessed if it[2])
        )
        if row["balance"]:
            self.add("character_banks", "character_id balance", [(id, row["balance"])])
        # The lighter skulls end with the fight.
        if row["skull"] >= 4 and row["skulltime"] > 0:
            skull = (id, row["skull"], row["skulltime"])
            self.add("character_skulls", "character_id skull ends_at", [skull])
        stash = self.rows(
            "SELECT player_id, item_id, item_count FROM OLD.player_stash WHERE player_id = %s", id
        )
        self.add("character_stash", "character_id type_id amount", (tuple(it.values()) for it in stash))

    def character_data(self, id, row):
        data = {}
        sql = "SELECT `key`, value FROM OLD.player_storage WHERE player_id = %s"
        for it in self.rows(sql, id):
            data[f"storage.{it['key']}"] = it["value"]
        owner = f"player.{id}."
        sql = "SELECT key_name AS name, value FROM OLD.kv_store WHERE key_name LIKE %s"
        for it in self.rows(sql, owner + "%"):
            name = it["name"].removeprefix(owner)
            data[name] = named_value(name, it["value"])
        for it in self.rows("SELECT name FROM OLD.player_spells WHERE player_id = %s", id):
            name = f"spell.{it['name'].lower()}"
            if is_name(name):
                data[name] = 1
        if row["task_points"] > 0:
            data["task.points"] = row["task_points"]
        return data

    def masteries(self, row, hunts):
        """Monsters whose soul was defeated, which were kept by name."""
        blob = Bytes(row["animus_mastery"] or b"")
        while blob.left() >= 2:
            size = blob.take("H")
            if size > blob.left():
                break
            name = blob.raw(size).decode("utf-8", "replace")
            if race := self.monsters.get(name.lower()):
                hunts[race]["mastered"] = 1
            else:
                self.told.append(f"{row['name']} had the mastery of an unknown monster: {name}")

    def wardrobe(self, id, data):
        """Outfits, mounts and familiars, packed in numbered values."""
        outfits, companions, mount = {}, set(), 0
        for key, value in numbered(data, 10_001_000, 10_003_500):
            bits = small(value, 0xFFFF_FFFF)
            high, low = bits >> 16, bits & 0xFFFF
            if key < 10_001_500:
                if high:
                    outfits.setdefault(high, small(low, 0xFF))
            elif key >= 10_003_000:
                if high:
                    companions.add((2, high))
            elif key == 10_002_011:
                mount = low
            elif 10_002_001 <= key < 10_002_011:
                first = (key - 10_002_001) * 31 + 1
                companions.update((1, first + bit) for bit in range(31) if bits >> bit & 1)
            else:
                continue
            del data[f"storage.{key}"]
        # The same as the one it rides, when it rides.
        last = data.pop("last-mount", 0)
        mount = mount or small(last if type(last) is int else 0, 0xFFFF)
        return {"outfits": outfits, "companions": sorted(companions), "mount": mount}

    def hunts(self, id, data):
        hunts = defaultdict(lambda: dict.fromkeys(("kills", "tracked", "mastered", "warden"), 0))
        for key, kills in numbered(data, 61_305_000, 61_310_000):
            if key > 61_305_000 and 0 < kills <= 0xFFFF_FFFF:
                hunts[key - 61_305_000]["kills"] = kills
            del data[f"storage.{key}"]
        if type(data.get("echo-wardens-defeated")) is dict:
            for race, done in data.pop("echo-wardens-defeated").items():
                if done is True and race.isdecimal() and int(race) <= 0xFFFF:
                    hunts[int(race)]["warden"] = 1
        return hunts

    def items(self, id):
        found = []
        for table, outermost in (
            ("player_items", lambda slot: (BODY, slot)),
            # There were boxes with other numbers too, shown as the last one.
            ("player_depotitems", lambda box: (KEPT, box if 1 <= box <= LAST_BOX else LAST_BOX)),
            ("player_inboxitems", lambda _: (KEPT, INBOX)),
            ("player_rewards", lambda _: (KEPT, REWARDS)),
        ):
            rows = self.rows(
                f"SELECT pid, sid, itemtype, count, attributes FROM OLD.{table} "
                "WHERE player_id = %s ORDER BY sid",
                id,
            )
            # These numbers are only their own inside each table.
            ids = {it["sid"]: self.next_item() for it in rows}
            for it in rows:
                parent = it["pid"]
                # Smaller parents are slots or boxes.
                if 0 <= parent < 100:
                    place = outermost(parent)
                elif parent in ids:
                    place = (INSIDE, ids[parent])
                else:
                    raise Problem(f"item {it['sid']} of {table} is inside nothing")
                try:
                    count, attributes, contents = attributes_from(Bytes(it["attributes"]))
                    if contents is not None:
                        raise Problem("it has its contents along")
                except Problem as problem:
                    raise Problem(f"item {it['sid']} of {table}: {problem}") from None
                count = it["count"] if count is None else count
                found.append(Item(ids[it["sid"]], place, it["itemtype"], count, attributes))
        return found

    def lamps(self, id, items):
        """Here a lamp is the hireling: each one goes back to its own, or gets
        one. Those that were out come home, to be called again."""
        living = {}
        sql = "SELECT * FROM OLD.player_hirelings WHERE player_id = %s ORDER BY id"
        for it in self.rows(sql, id):
            colors = (small(it[f"look{part}"], 0xFF) for part in ("head", "body", "legs", "feet"))
            living[it["id"]] = {
                "hireling.name": it["name"] or "",
                "hireling.male": it["sex"] == 1,
                "hireling.look": packed("4BHH", *colors, small(it["looktype"], 0xFFFF), 0),
            }
        for item in items:
            if item.type == LAMP:
                # A second lamp of the same one stays empty.
                item.attributes |= living.pop(item.attributes.pop("custom.Hireling", None), {})
        for facts in living.values():
            items.append(Item(self.next_item(), (KEPT, INBOX), LAMP, 1, facts))

    def lay(self, items, character=None, house=None):
        """Rows of items, in order, making sure that all can be reached."""
        inside = defaultdict(list)
        for item in items:
            if item.place[0] == INSIDE:
                inside[item.place[1]].append(item.id)
        reached, new = set(), [it.id for it in items if it.place[0] != INSIDE]
        while new:
            id = new.pop()
            reached.add(id)
            new += inside[id]
        if len(reached) != len(items):
            raise Problem("there are items inside each other")
        rows, following = [], defaultdict(int)
        for item in reversed(items):
            kind, where = item.place
            if kind == BODY:
                position = where
            else:
                position = following[item.place]
                following[item.place] -= 1
            attributes = json.dumps(item.attributes, allow_nan=False) if item.attributes else None
            row = (item.id, character, house, where if kind == INSIDE else None)
            row += (where if kind == KEPT else None, position, item.type, item.count, attributes)
            rows.append(row + (where if kind == TILE else (None, None, None)))
        return rows

    def preys(self, id):
        return self.rows(
            "SELECT slot, state, raceid, `option`, bonus_type, bonus_rarity, bonus_time, "
            "free_reroll, monster_list FROM OLD.player_prey WHERE player_id = %s AND slot < 3 "
            "ORDER BY slot",
            id,
        )

    def write_preys(self, id, preys):
        slots = {it["slot"]: (0, 0, 0, 0, 0, 0, 0, b"") for it in preys}
        slots = {it: (0, 0, 0, 0, 0, 0, 0, b"") for it in range(max(slots, default=-1) + 1)}
        for it in preys:
            # The fourth kind was no bonus.
            has_bonus = it["bonus_type"] < 4
            slots[it["slot"]] = (
                written(it["raceid"]),
                it["bonus_type"] if has_bonus else 0,
                min(it["bonus_rarity"], 10) if has_bonus else 0,
                written(it["bonus_time"]),
                it["option"],
                it["state"] == 5,
                it["free_reroll"] // 1000,
                it["monster_list"] or b"",
            )
        self.add(
            "character_preys",
            "character_id slot race bonus stars seconds renewal any_race free_at choices",
            ((id, slot, *prey) for slot, prey in slots.items()),
        )

    def wheel(self, id, data):
        """Points in bytes, gems among the values of scripts and a wait in a
        numbered value."""
        points = {}
        for it in self.rows("SELECT slot FROM OLD.player_wheeldata WHERE player_id = %s", id):
            for slot, low, high in triples(it["slot"]):
                if 1 <= slot <= 36 and low | high:
                    points[slot] = min(points.get(slot, 0xFFFF), low | high << 8)
        gift = data.pop("storage.43200", 0)
        wheel = {"points": points, "scrolls": 0, "began": False, "grades": []}
        wheel["gift"] = small(gift if type(gift) is int else 0, 0xFFFF_FFFF)
        gems, vessels = {}, {}
        for name in [it for it in data if it.startswith("wheel-of-destiny.")]:
            value = data.pop(name)
            match name.split(".")[1:]:
                case ["scrolls", scroll] if scroll in SCROLLS:
                    wheel["scrolls"] |= 1 << SCROLLS.index(scroll)
                case ["gems", "initialGems"]:
                    wheel["began"] = True
                case ["gems", "revealed", gem] if type(value) is dict:
                    if facts := gem_from(value):
                        gems[gem] = facts
                case ["gems", "active", vessel] if type(value) is str:
                    vessel = vessel.removeprefix("vessel")
                    if vessel.isdecimal():
                        vessels[int(vessel)] = value
                case ["gems", ("Lesser" | "Greater") as kind, number, "grade"]:
                    grade = min(whole(value), 3)
                    if number.isdecimal() and int(number) <= 0xFF and grade > 0:
                        wheel["grades"].append((kind == "Greater", int(number), grade))
        for vessel, gem in sorted(vessels.items()):
            # Each vessel takes one quality.
            takes = (0, 1, 2, 0, 2, 1, 2, 2)[vessel] if vessel < 8 else None
            if gem in gems and gems[gem][0] == takes and not gems[gem][-1]:
                gems[gem][-1] = vessel + 1
        wheel["gems"] = [gems[it] for it in sorted(gems, key=str.encode)]
        return wheel

    def weapons(self, id, data):
        """What was learned about weapons, which had a whole copy of each perk."""
        learned, picked = {}, {}
        for name in [it for it in data if it.startswith("weapon-proficiency.")]:
            facts, weapon = data.pop(name), name.removeprefix("weapon-proficiency.")
            if not weapon.isdecimal() or int(weapon) > 0xFFFF or type(facts) is not dict:
                continue
            weapon = int(weapon)
            learned[weapon] = min(max(whole(facts.get("experience", 0)), 0), 0xFFFF_FFFF)
            perks = {}
            for level, place, _ in filter(None, map(perk_from, listed(facts, "perks"))):
                perks.setdefault(level, [place, 0, 0])
            for level, place, shape in filter(None, map(perk_from, listed(facts, "shaped"))):
                if level in perks and perks[level][0] == place:
                    perks[level][1:] = shape
            picked |= {(weapon, level): perk for level, perk in perks.items()}
        self.add(
            "character_weapons",
            "character_id type_id experience",
            ((id, *it) for it in learned.items()),
        )
        self.add(
            "character_weapon_perks",
            "character_id type_id level place shape shape_rank",
            ((id, *key, *perk) for key, perk in picked.items()),
        )

    def history(self, id, name):
        kills = self.rows("SELECT time FROM OLD.player_kills WHERE player_id = %s", id)
        self.add(
            "character_kills",
            "character_id position killed_at part",
            ((id, position, it["time"], 100) for position, it in enumerate(kills)),
        )
        falls = self.rows(
            "SELECT time, level, killed_by, mostdamage_by FROM OLD.player_deaths "
            "WHERE player_id = %s AND time >= UNIX_TIMESTAMP() - %s ORDER BY time DESC LIMIT 200",
            id,
            MONTH,
        )
        rows = []
        for position, it in enumerate(reversed(falls)):
            by, worst = it["killed_by"], it["mostdamage_by"]
            if by and worst and worst != by:
                by = f"{by} and by {worst}"
            rows.append((id, position, it["time"], it["level"], (by or worst)[:255]))
        self.add("character_falls", "character_id position fell_at level fell_by", rows)
        victims = self.rows(
            "SELECT d.time, p.name, d.killed_by, d.unjustified, d.mostdamage_unjustified "
            "FROM OLD.player_deaths AS d JOIN OLD.players AS p ON p.id = d.player_id "
            "WHERE ((d.killed_by = %s AND d.is_player = 1) "
            "OR (d.mostdamage_by = %s AND d.mostdamage_is_player = 1)) "
            "AND d.time >= UNIX_TIMESTAMP() - 70 * 86400 ORDER BY d.time DESC LIMIT 200",
            name,
            name,
        )
        rows = []
        for position, it in enumerate(reversed(victims)):
            unfair = it["unjustified" if it["killed_by"] == name else "mostdamage_unjustified"]
            rows.append((id, position, it["time"], it["name"][:64], not unfair))
        self.add("character_victims", "character_id position killed_at name fair", rows)

    def friends(self, account):
        """The same for the whole account, so they come with its first one."""
        numbers, own, made = {}, iter(range(4, 9)), []
        sql = "SELECT * FROM OLD.account_vipgroups WHERE account_id = %s ORDER BY customizable, id"
        for it in self.rows(sql, account):
            if it["customizable"]:
                number = next(own, None)
            else:
                number = {"Enemies": 1, "Friends": 2}.get(it["name"], 3)
            if number:
                numbers[it["id"]] = number
                if it["customizable"]:
                    made.append((account, number, it["name"]))
        groups = defaultdict(int)
        for it in self.rows("SELECT * FROM OLD.account_vipgrouplist WHERE account_id = %s", account):
            if it["vipgroup_id"] in numbers:
                groups[it["player_id"]] |= 1 << numbers[it["vipgroup_id"]] - 1
        friends = self.rows(
            "SELECT list.player_id AS id, players.name, list.description, list.icon, list.notify "
            "FROM OLD.account_viplist AS list JOIN OLD.players ON players.id = list.player_id "
            "WHERE list.account_id = %s",
            account,
        )
        if friends or made:
            for table in ("account_friends", "account_friend_groups"):
                self.run(f"DELETE FROM {self.new}.{table} WHERE account_id = %s", account)
        self.add(
            "account_friends",
            "account_id character_id name description icon notify in_groups",
            (
                (account, it["id"], it["name"], it["description"], small(it["icon"], 0xFF))
                + (bool(it["notify"]), groups[it["id"]])
                for it in friends
            ),
        )
        self.add("account_friend_groups", "account_id number name", made)

    # What belongs to the world.

    def write_data(self, table, data, id=None, more=""):
        rows = ((name, json.dumps(value, allow_nan=False)) for name, value in data.items())
        if id is None:
            self.add(table, "name value", rows, more)
        else:
            self.add(table, "character_id name value", ((id, *it) for it in rows), more)

    def world_data(self, fresh):
        data = {}
        for it in self.rows("SELECT `key`, value FROM OLD.global_storage"):
            try:
                value = int(it["value"])
                value = value if -(1 << 63) <= value < 1 << 63 else it["value"]
            except ValueError:
                value = it["value"]
            data[f"storage.{it['key']}"] = value
        rows = self.rows(
            "SELECT key_name AS name, value FROM OLD.kv_store "
            "WHERE key_name NOT LIKE 'player.%' AND key_name NOT LIKE 'migrations.%'"
        )
        for it in rows:
            data[it["name"]] = named_value(it["name"], it["value"])
        # In a world where somebody already played, what it has is newer.
        value = "VALUES(value)" if fresh else "world_data.value"
        self.write_data("world_data", data, more=f"ON DUPLICATE KEY UPDATE value = {value}")
        self.told.append(f"values of the world: {len(data)}")

    def guilds(self):
        if self.known("SELECT 1 FROM NEW.guilds"):
            self.told.append("guilds: the game already has some, so none was brought")
            return
        guilds = self.rows("SELECT * FROM OLD.guilds")
        self.add(
            "guilds",
            "id name motto bank founded_at",
            (
                (it["id"], it["name"][:60], it["motd"], it["balance"], moment(it["creationdata"]))
                for it in guilds
            ),
        )
        ranks = self.rows(
            "SELECT r.id, r.guild_id, LEFT(r.name, 60) AS name, LEAST(GREATEST(r.level, 1), 3) "
            "AS level FROM OLD.guild_ranks r JOIN OLD.guilds g ON g.id = r.guild_id"
        )
        self.add("guild_ranks", "id guild_id name level", (tuple(it.values()) for it in ranks))
        members = self.rows(
            "SELECT m.player_id, m.guild_id, m.rank_id, m.nick FROM OLD.guild_membership m "
            "JOIN OLD.guilds g ON g.id = m.guild_id "
            "JOIN OLD.guild_ranks r ON r.id = m.rank_id AND r.guild_id = m.guild_id"
        )
        self.add(
            "guild_members",
            "character_id guild_id rank_id nick",
            (tuple(it.values()) for it in members if it["player_id"] in self.present),
        )
        invited = self.rows(
            "SELECT i.player_id, i.guild_id FROM OLD.guild_invites i "
            "JOIN OLD.guilds g ON g.id = i.guild_id"
        )
        self.add(
            "guild_invitations",
            "character_id guild_id",
            (tuple(it.values()) for it in invited if it["player_id"] in self.present),
        )
        # Those that are going on. Until it is over, `ended` is when it will
        # end; zero is never.
        wars = self.rows(
            "SELECT w.*, LEFT(a.name, 60) AS one, LEFT(b.name, 60) AS other "
            "FROM OLD.guild_wars w JOIN OLD.guilds a ON a.id = w.guild1 "
            "JOIN OLD.guilds b ON b.id = w.guild2 WHERE w.status = 1"
        )
        self.add(
            "guild_wars",
            "id guild_id enemy_id guild_name enemy_name is_accepted started_at ends_at kill_limit",
            (
                (it["id"], it["guild1"], it["guild2"], it["one"], it["other"], 1)
                + (moment(it["started"]),)
                + (moment(it["ended"]) if it["ended"] > 0 else None, it["frags_limit"])
                for it in wars
            ),
        )
        going = {it["id"] for it in wars}
        self.add(
            "guild_war_kills",
            "war_id guild_id killer victim killed_at",
            (
                (it["warid"], it["killerguild"], it["killer"], it["target"], moment(it["time"]))
                for it in self.rows("SELECT * FROM OLD.guildwar_kills")
                if it["warid"] in going
            ),
        )
        self.told.append(f"guilds: {len(guilds)}")

    def houses(self):
        if self.known(
            "SELECT 1 FROM NEW.houses WHERE owner_id IS NOT NULL OR offer_by IS NOT NULL"
        ) or self.known("SELECT 1 FROM NEW.items WHERE house_id IS NOT NULL"):
            self.told.append("houses: the game already has some with owner, so none was brought")
            return
        records, owned = [], {}
        for it in self.rows("SELECT * FROM OLD.houses ORDER BY id"):
            owner, bidder, state = it["owner"], it["bidder"], it["state"]
            is_owned = owner != 0
            if is_owned and owner not in self.present:
                self.told.append(f"house {it['id']} had an owner that is not here: it is empty now")
                is_owned = False
            # For auction, or being handed over by the owner.
            offers = bidder != 0 and state == (3 if owner else 0) and bidder in self.present
            offers = offers and is_owned == (owner != 0)
            leaves = is_owned and state > 3
            price = it["internal_bid" if owner else "highest_bid"]
            record = {
                "id": it["id"],
                "owner_id": owner if is_owned else None,
                "guild_id": (it["guildid"] or None) if is_owned else None,
                "paid_until": it["paid"],
                "warnings": min(max(it["warnings"], 0), 7),
                "guests": "",
                "subowners": "",
                "due": max(it["bid_end_date"], 0) if offers or leaves else 0,
                "offer_by": bidder if offers else None,
                "offer_price": price if offers else 0,
                "offer_limit": it["internal_bid"] if offers else 0,
                # Not in the tables made by the website.
                "offer_guild": (it.get("bid_guild") or None) if offers else None,
                "offer_accepted": bool(offers and (not owner or it["transfer_status"])),
            }
            records.append(record)
            if is_owned:
                owned[it["id"]] = record
        doors = []
        for it in self.rows("SELECT house_id, listid, list FROM OLD.house_lists"):
            if it["house_id"] in owned:
                if it["listid"] in (0x100, 0x101):
                    part = "guests" if it["listid"] == 0x100 else "subowners"
                    owned[it["house_id"]][part] = it["list"]
                elif 0 <= it["listid"] <= 0xFF:
                    doors.append((it["house_id"], it["listid"], it["list"]))
        if records:
            columns = " ".join(records[0])
            news = ", ".join(f"{it} = VALUES({it})" for it in columns.split()[1:])
            rows = (tuple(it.values()) for it in records)
            self.add("houses", columns, rows, f"ON DUPLICATE KEY UPDATE {news}")
        guests = "ON DUPLICATE KEY UPDATE guests = VALUES(guests)"
        self.add("house_doors", "house_id door guests", doors, guests)
        items = defaultdict(list)
        for it in self.rows("SELECT house_id, data FROM OLD.tile_store"):
            if it["house_id"] in owned:
                try:
                    items[it["house_id"]] += self.tile(Bytes(it["data"]))
                except Problem as problem:
                    raise Problem(f"house {it['house_id']}: {problem}") from None
        for house, laid in items.items():
            self.add("items", ITEM, self.lay(laid, house=house))
        number = sum(map(len, items.values()))
        self.told.append(f"houses with owner: {len(owned)}, with {number} items")

    def tile(self, data):
        where = data.take("H"), data.take("H"), data.take("B")
        found = []
        self.contents(data, data.take("I"), (TILE, where), 0, found)
        # They were written from the last one to the first.
        found.reverse()
        return found

    def contents(self, data, count, place, depth, found):
        if depth > 100:
            raise Problem("too many containers inside each other")
        for _ in range(count):
            type, id = data.take("H"), self.next_item()
            amount, attributes, inside = attributes_from(data)
            found.append(Item(id, place, type, 1 if amount is None else amount, attributes))
            if inside is not None:
                self.contents(data, inside, (INSIDE, id), depth + 1, found)
                if data.take("B") != 0:
                    raise Problem("a container has no end")

    def market(self):
        if self.known("SELECT 1 FROM NEW.market_offers") or self.known(
            "SELECT 1 FROM NEW.market_deals"
        ):
            self.told.append("market: the game already has one, so nothing was brought")
            return
        offers, last = [], defaultdict(int)
        for it in self.rows("SELECT * FROM OLD.market_offers ORDER BY id"):
            ends = it["created"] + MONTH
            last[ends] += 1
            if it["player_id"] in self.present:
                offers.append(
                    (ends, last[ends], it["player_id"], bool(it["sale"]), it["itemtype"])
                    + (it["tier"], it["amount"], it["price"], bool(it["anonymous"]))
                )
        self.add(
            "market_offers",
            "ends_at number character_id sells type_id tier amount price anonymous",
            offers,
        )
        deals = self.rows(
            "SELECT * FROM OLD.market_history WHERE inserted > UNIX_TIMESTAMP() - %s ORDER BY id",
            MONTH,
        )
        # Cancelled, expired, accepted and taken from another.
        ends = {1: 0, 2: 1, 3: 2, 255: 3}
        self.add(
            "market_deals",
            "character_id at sells type_id tier amount price ended",
            (
                (it["player_id"], it["inserted"], bool(it["sale"]), it["itemtype"], it["tier"])
                + (it["amount"], it["price"], ends[int(it["state"])])
                for it in deals
                if int(it["state"]) in ends
            ),
        )
        self.told.append(f"offers of the market: {len(offers)}")


LAMP = 29432
# One bit for each major charm.
MAJOR = 0b1_1100_1001_1000_0001_1011_1111
SCROLLS = ("abridged", "basic", "revised", "extended", "advanced")
ITEM = "id character_id house_id container_id kept_in position type_id count attributes x y z"


def numbered(data, first, end):
    """The numbered values from one number to before another."""
    found = []
    for name, value in data.items():
        key = name.removeprefix("storage.")
        if key != name and key.isdecimal() and first <= int(key) < end and type(value) is int:
            found.append((int(key), value))
    return found


def moment(seconds):
    """Unix time as the tables keep it."""
    return time.strftime("%Y-%m-%d %H:%M:%S", time.gmtime(max(seconds, 0)))


def written(text):
    """A small number that was kept as text."""
    text = str(text).strip()
    return small(int(text), 0xFFFF) if text.isdecimal() else 0


def whole(value):
    return value if type(value) is int else 0


def listed(facts, name):
    return facts[name] if type(facts.get(name)) is list else []


def fact(facts, name, most):
    # What is zero is left out of some values.
    value = facts.get(name, 0)
    return value if type(value) is int and 0 <= value <= most else None


def perk_from(facts):
    if type(facts) is not dict:
        return None
    level, place = fact(facts, "level", 0xFF), fact(facts, "index", 0xFF)
    if level is None or place is None:
        return None
    return level, place, [fact(facts, "option", 0xFFFF) or 0, fact(facts, "rank", 0xFF) or 0]


def gem_from(facts):
    quality = fact(facts, "quality", 2)
    mods = [fact(facts, it, 0xFF) for it in ("basicModifier1", "basicModifier2", "supremeModifier")]
    if quality is None or mods[0] is None:
        return None
    if None in mods[: quality + 1]:
        return None
    mods = [mod if quality >= least else 0 for least, mod in enumerate(mods)]
    return [quality, *mods, facts.get("locked") is True, 0]


def monsters_of(folder):
    """The race of each monster, by its name, as the content of the server tells."""
    found = {}
    for path in folder.glob("monsters/**/*.lua"):
        text = path.read_text(encoding="utf-8", errors="replace")
        for one in re.split(r"^(?=monster\()", text, flags=re.MULTILINE):
            name = re.match(r"""monster\((["'])(.+?)\1""", one)
            race = re.search(r"^\t(?:bestiary|boss) = \{\s*number = (\d+)", one, re.MULTILINE)
            if name and race:
                found[name[2].lower()] = int(race[1])
    return found


def main():
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter
    )
    parser.add_argument("config", help="the config.toml of the server")
    parser.add_argument("--write", action="store_true", help="make the copy")
    parser.add_argument("--skip", action="append", default=[], metavar="NAME", help="leave out")
    parser.add_argument("--only", action="append", default=[], metavar="NAME", help="bring these")
    chosen = parser.parse_args()
    try:
        with open(chosen.config, "rb") as file:
            config = tomllib.load(file)
        place = config["database"]
        folder = pathlib.Path(chosen.config).parent / config["data"]["folder"]
        old, new = place["website"], place["name"]
        link = pymysql.connect(
            host=place["host"],
            port=place["port"],
            user=place["user"],
            password=place["password"],
            charset="utf8mb4",
            autocommit=False,
            cursorclass=pymysql.cursors.DictCursor,
            # What does not fit has to be told, not cut.
            init_command="SET SESSION sql_mode = 'STRICT_ALL_TABLES', time_zone = '+00:00'",
        )
    except (OSError, KeyError, tomllib.TOMLDecodeError, pymysql.MySQLError) as problem:
        sys.exit(f"could not open the databases of {chosen.config}: {problem!r}")
    if "`" in old + new:
        sys.exit("the names of the databases cannot have `")

    def tables(name):
        with link.cursor() as cursor:
            sql = "SELECT TABLE_NAME AS it FROM information_schema.TABLES WHERE TABLE_SCHEMA = %s"
            cursor.execute(sql, (name,))
            return {row["it"] for row in cursor.fetchall()}

    if not {"players", "player_items", "kv_store"} <= tables(old):
        sys.exit(f"{old} does not have the tables of a Canary server")
    if not {"characters", "server_runs"} <= tables(new):
        sys.exit(f"{new} does not have the tables of Kinetix: open the server once and close it")
    with link.cursor() as cursor:
        cursor.execute(
            "SELECT 1 FROM information_schema.PROCESSLIST WHERE DB = %s AND ID <> CONNECTION_ID()",
            (new,),
        )
        if cursor.fetchall():
            sys.exit(f"something is using {new}: close the server first")
    link.rollback()

    monsters = monsters_of(folder)
    if not monsters:
        sys.exit(f"there are no monsters in {folder}")
    skipped = {it.casefold() for it in chosen.skip}
    only = {it.casefold() for it in chosen.only}
    copy = Copy(link, old, new, monsters, skipped, only, False)
    copy.everything()
    if not copy.problems and chosen.write:
        copy = Copy(link, old, new, monsters, skipped, only, True)
        copy.everything()
    print(*copy.told, sep="\n")
    if copy.problems:
        print("\nProblems:", *copy.problems, sep="\n", file=sys.stderr)
        if copy.writes:
            sys.exit("\nWhat has a problem was not copied. Run it again after solving it.")
        sys.exit("\nNothing was written. Repair these, or leave a character out with --skip.")
    print("\nDone." if copy.writes else "\nNothing was written yet: run it again with --write.")


if __name__ == "__main__":
    main()
