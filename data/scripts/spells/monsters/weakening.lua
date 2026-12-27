-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What takes skills away for a while. `to` is what is left of them, in percent.
-- ASSUMED(15.40): which skills and how much come from the scripts of Canary.
-- How to write one: README.md in this folder.

local areas = include("areas")

monster_spell("barbarian brutetamer skill reducer", {
	aim = "target", effect = "hit area", missile = "snowball",
	weakens = { skills = { "melee", "distance", "shielding" }, to = { 90, 99 }, lasts = 8 },
})

monster_spell("betrayed wraith skill reducer", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5), effect = "yellow rings",
	weakens = { skills = { "distance" }, to = { 1, 20 }, lasts = 8 },
})

monster_spell("big skill reducer", {
	area = areas.burst6, effect = "blue magic",
	weakens = { skills = { "melee", "distance", "magic" }, by = 15, lasts = 6 },
})

monster_spell("breach brood reducer", {
	area = areas.square1, effect = "red magic", missile = "burst arrow",
	weakens = { skills = { "magic" }, by = 15, lasts = 10 },
})

monster_spell("cliff strider skill reducer", {
	area = areas.circle2, effect = "red magic",
	weakens = { skills = { "distance" }, to = { 15, 45 }, lasts = 4 },
})

-- ASSUMED(15.40): only seen. What it strengthens is not known.
monster_spell("Cults of Tibia Armor Buff", { aim = "ahead", area = areas.circle5, effect = "red magic" })

monster_spell("dark torturer skill reducer", {
	aim = "ahead", area = areas.wave(1, 1, 3, 3, 3, 5, 5, 5, 7, 7, 7, 9, 9, 9, 11), effect = "purple sound",
	weakens = { skills = { "shielding" }, to = { 1, 40 }, lasts = 4 },
})

monster_spell("deepling spellsinger skill reducer", {
	aim = "target", area = areas.spot, effect = "stun", missile = "sudden death",
	weakens = { skills = { "melee", "distance" }, to = { 35, 65 }, lasts = 8 },
})

monster_spell("demon outcast skill reducer", {
	aim = "target", area = areas.circle2, effect = "green magic", missile = "flash arrow",
	weakens = { skills = { "distance" }, to = { 20, 25 }, lasts = 10 },
})

monster_spell("diabolic imp skill reducer", {
	aim = "target", area = areas.spot, effect = "small clouds", missile = "energy",
	weakens = { skills = { "melee" }, to = { 5, 20 }, lasts = 6 },
})

monster_spell("dreadbeast skill reducer", {
	aim = "target", effect = "yellow energy", missile = "energy",
	weakens = { skills = { "melee" }, to = { 70, 80 }, lasts = 20 },
})

monster_spell("energized raging mage skill reducer", {
	area = areas.circle6, effect = "energy hit", weakens = { skills = { "distance" }, to = 50, lasts = 6 },
})

monster_spell("enslaved dwarf skill reducer 1", {
	area = areas.circle2, effect = "red magic",
	weakens = { skills = { "shielding" }, to = { 20, 65 }, lasts = 6 },
})

monster_spell("enslaved dwarf skill reducer 2", {
	area = areas.circle1, effect = "hit area", weakens = { skills = { "melee" }, to = { 35, 75 }, lasts = 6 },
})

monster_spell("feversleep skill reducer", {
	area = areas.burst6, effect = "yellow rings",
	weakens = { skills = { "melee" }, to = { 35, 60 }, lasts = 8 },
})

monster_spell("forest fury skill reducer", {
	aim = "target", area = areas.circle2, effect = "blue magic", missile = "large rock",
	weakens = { skills = { "shielding" }, to = { 40, 50 }, lasts = 7 },
})

monster_spell("fury skill reducer", {
	area = areas.circle3, effect = "yellow sound",
	weakens = { skills = { "shielding" }, to = { 65, 80 }, lasts = 5 },
})

monster_spell("glooth fairy skill reducer", {
	aim = "ahead", area = areas.beam[8], effect = "energy area",
	weakens = { skills = { "magic" }, to = { 40, 60 }, lasts = 6 },
})

monster_spell("hirintror skill reducer", {
	area = areas.square1, effect = "hit area",
	weakens = { skills = { "melee", "distance", "shielding" }, to = { 20, 40 }, lasts = 15 },
})

monster_spell("ice golem skill reducer", {
	area = areas.square1, effect = "hit area",
	weakens = { skills = { "melee", "distance", "shielding" }, to = { 20, 40 }, lasts = 15 },
})

monster_spell("mooh'tah master skill reducer", {
	aim = "target", effect = "stun", missile = "sudden death",
	weakens = { skills = { "shielding" }, to = 1, lasts = 3 },
})

monster_spell("pirate corsair skill reducer", {
	aim = "ahead", area = areas.spot, effect = "purple sound",
	weakens = { skills = { "melee", "distance" }, to = { 25, 55 }, lasts = 7 },
})

monster_spell("pixie skill reducer", {
	area = areas.circle2, effect = 184,
	weakens = { skills = { "melee", "distance", "shielding" }, to = 30, lasts = 6 },
})

monster_spell("shock head skill reducer 1", {
	area = areas.burst6, effect = "stun", weakens = { skills = { "shielding" }, to = { 15, 30 }, lasts = 6 },
})

monster_spell("shock head skill reducer 2", {
	area = areas.circle4, effect = "red magic", weakens = { skills = { "magic" }, to = { 20, 50 }, lasts = 6 },
})

monster_spell("silencer skill reducer", {
	aim = "target", area = areas.circle2, effect = "energy hit", missile = "energy",
	weakens = { skills = { "magic" }, to = { 40, 70 }, lasts = 7 },
})

monster_spell("stampor skill reducer", {
	aim = "target", area = areas.spot, effect = "small plants", missile = "poison",
	weakens = { skills = { "melee", "distance" }, to = { 60, 85 }, lasts = 25 },
})

monster_spell("tyrn skill reducer", {
	area = areas.burst6, effect = "white sound",
	weakens = { skills = { "melee", "shielding" }, to = { 40, 55 }, lasts = 12 },
})

monster_spell("war golem skill reducer", {
	aim = "ahead", area = areas.beam[8], effect = "stun",
	weakens = { skills = { "shielding" }, to = { 40, 60 }, lasts = 8 },
})

monster_spell("warlock skill reducer", {
	aim = "target", effect = "small clouds", missile = "sudden death",
	weakens = { skills = { "melee", "shielding" }, to = { 40, 50 }, lasts = 6 },
})

monster_spell("werewolf skill reducer", {
	aim = "ahead",
	area = {
		"x x x x x x x",
		". x x x x x .",
		". . x o x . .",
	},
	effect = "red sound", weakens = { skills = { "melee" }, to = { 65, 85 }, lasts = 4 },
})

-------------------------------------------------------------- by vocation

local BY_VOCATION = {
	knight = { "melee", "shielding" }, paladin = { "distance", "shielding" }, sorcerer = { "magic" }, druid = { "magic" },
}

monster_spell("lisa skill reducer", {
	aim = "target", area = areas.circle4, effect = "small plants", missile = "small earth",
	weakens = { skills = BY_VOCATION, to = { 60, 75 }, lasts = 7 },
})

monster_spell("walker skill reducer", {
	area = areas.circle3, effect = "red magic", weakens = { skills = BY_VOCATION, to = { 45, 60 }, lasts = 7 },
})
