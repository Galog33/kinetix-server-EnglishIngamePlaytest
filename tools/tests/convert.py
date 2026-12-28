# Kinetix Server - Copyright (C) 2026 Lucas Giovanni
# SPDX-License-Identifier: GPL-2.0-only
"""Tries from_canary.py on the MySQL of KINETIX_TEST_DATABASE, which must be a test one.

Usage: python convert.py              converts canary.sql and compares it with what the server reads
       python convert.py <old> <new>  only converts one database into another
"""

import datetime
import os
import pathlib
import subprocess
import sys
import tempfile
import urllib.parse

import pymysql

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parent.parent
SERVER = urllib.parse.urlsplit(os.environ["KINETIX_TEST_DATABASE"])
MIGRATIONS = sorted((ROOT / "crates/kinetix-db/migrations").glob("*.sql"))
# Counted by the database, and a try that is undone counts as well.
COUNTED = {"market_deals": "id", "guild_war_kills": "id"}


def connect():
    return pymysql.connect(
        host=SERVER.hostname,
        port=SERVER.port or 3306,
        user=SERVER.username,
        password=SERVER.password,
        charset="utf8mb4",
        autocommit=True,
        client_flag=pymysql.constants.CLIENT.MULTI_STATEMENTS,
    )


def run(link, script):
    with link.cursor() as cursor:
        cursor.execute(script)
        while cursor.nextset():
            pass


def convert(old, new, *options):
    with tempfile.TemporaryDirectory() as folder:
        config = pathlib.Path(folder) / "config.toml"
        config.write_text(
            f'[database]\nhost = "{SERVER.hostname}"\nport = {SERVER.port or 3306}\n'
            f'user = "{SERVER.username}"\npassword = "{SERVER.password}"\n'
            f'name = "{new}"\nwebsite = "{old}"\n[data]\nfolder = "{(ROOT / "data").as_posix()}"\n',
            "utf-8",
        )
        tool = [sys.executable, ROOT / "tools/from_canary.py", config, *options]
        return subprocess.run(tool, capture_output=True, text=True, errors="replace")


def content(link, name):
    """Every row of every table, with the items numbered in their order."""
    with link.cursor() as cursor:
        cursor.execute("SELECT UNIX_TIMESTAMP(), UTC_TIMESTAMP()")
        now, today = cursor.fetchone()
        cursor.execute(f"SELECT id FROM {name}.items ORDER BY id")
        items = {row[0]: at for at, row in enumerate(cursor.fetchall(), 1)}
        cursor.execute(f"SHOW TABLES FROM {name}")
        tables = {row[0] for row in cursor.fetchall()} - {"world", "server_runs"}

        def seen(table, column, value):
            if table == "items" and column in ("id", "container_id"):
                return items.get(value)
            if isinstance(value, int) and abs(now - value) < 3600:
                return "now"
            if isinstance(value, datetime.datetime) and abs((today - value).total_seconds()) < 3600:
                return "now"
            return value

        found = {}
        for table in sorted(tables):
            cursor.execute(f"SELECT * FROM {name}.{table}")
            columns = [it[0] for it in cursor.description]
            rows = [
                [seen(table, c, v) for c, v in zip(columns, row) if c != COUNTED.get(table)]
                for row in cursor.fetchall()
            ]
            found[table] = sorted(rows, key=repr)
        return found


def main():
    if len(sys.argv) == 3:
        done = convert(*sys.argv[1:], "--write")
        print(done.stdout, done.stderr)
        return done.returncode
    link, ends = connect(), ("old", "new", "right")
    old, new, right = names = [f"kinetix_test_convert_{end}_{os.getpid()}" for end in ends]
    failed = []

    def check(what, good, detail=""):
        print("ok    " if good else "FAILED", what, "" if good else detail)
        if not good:
            failed.append(what)

    try:
        for name in names:
            run(link, f"CREATE DATABASE {name}")
        link.select_db(old)
        run(link, (HERE / "canary.sql").read_text("utf-8"))
        for name in (new, right):
            link.select_db(name)
            for file in MIGRATIONS:
                run(link, file.read_text("utf-8"))
        run(link, (ROOT / "crates/kinetix-db/tests/game.sql").read_text("utf-8"))
        link.select_db("mysql")
        empty = content(link, new)

        damaged = ("--skip", "Orphan", "--skip", "Broken")
        done = convert(old, new, "--write")
        check("what is damaged stops everything", done.returncode and content(link, new) == empty, done.stdout)
        done = convert(old, new, *damaged)
        check("nothing is written unasked", not done.returncode and content(link, new) == empty, done.stderr)
        done = convert(old, new, *damaged, "--only", "Ana")
        check("only one is looked at", "characters: 1," in done.stdout, done.stdout + done.stderr)
        done = convert(old, new, *damaged, "--write")
        found, wanted = content(link, new), content(link, right)
        check("it goes through", not done.returncode, done.stdout + done.stderr)
        for table in sorted(found.keys() | wanted.keys()):
            one, other = found.get(table), wanted.get(table)
            if one != other:
                check(table, False, f"\n  found {one}\n  wanted {other}")
        check("the server reads what was converted", bool(found["items"]) and not failed)
        done = convert(old, new, *damaged, "--write")
        check("a second time changes nothing", not done.returncode and content(link, new) == found, done.stderr)
    finally:
        for name in names:
            run(link, f"DROP DATABASE IF EXISTS {name}")
    return bool(failed)


if __name__ == "__main__":
    sys.exit(main())
