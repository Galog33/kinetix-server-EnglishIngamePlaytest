-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of The Dream Courts. The one of the Dream Scar changes with the
-- day of the week.
local at = world.position
local MINUTE = 60

-- From Sunday to Saturday.
local BOSSES = {
	"Alptramun", "Plagueroot", "Malofur Mangrinder", "Maxxenius", "Alptramun", "Izcandar The Banished", "Maxxenius",
}

local function boss_of_today()
	return BOSSES[date("*t").wday]
end

-- What comes with each one.
local helpers = {
	Maxxenius = {
		{ "Generator", at = {
			at(32205, 32048, 14), at(32210, 32045, 14), at(32210, 32051, 14),
		} },
	},
	Alptramun = {
		{ "Unpleasant Dream", at = {
			at(32208, 32048, 14), at(32208, 32048, 14),
		} },
	},
	["Izcandar The Banished"] = {
		{ "The Heat of Summer", after = 15, at = {
			at(32204, 32053, 14), at(32201, 32047, 14), at(32204, 32043, 14),
		} },
		{ "The Cold of Winter", after = 15, at = {
			at(32211, 32042, 14), at(32214, 32048, 14), at(32210, 32053, 14),
		} },
	},
	Plagueroot = {
		{ "Plant Attendant", after = 15, at = {
			at(32204, 32047, 14), at(32212, 32043, 14), at(32212, 32050, 14),
		} },
	},
	["Malofur Mangrinder"] = {
		{ "Whirling Blades", at = {
			at(32200, 32046, 14), at(32200, 32050, 14), at(32202, 32049, 14), at(32202, 32051, 14),
			at(32205, 32043, 14), at(32200, 32050, 14), at(32205, 32048, 14), at(32205, 32055, 14),
			at(32206, 32051, 14), at(32206, 32040, 14), at(32207, 32043, 14), at(32207, 32048, 14),
			at(32208, 32051, 14), at(32209, 32048, 14), at(32209, 32055, 14), at(32210, 32051, 14),
			at(32211, 32042, 14), at(32211, 32044, 14), at(32211, 32046, 14), at(32214, 32043, 14),
			at(32214, 32049, 14), at(32213, 32052, 14),
		} },
	},
}

world.boss_room({
	boss = boss_of_today, at = at(32208, 32048, 14),
	lever = at(32208, 32020, 13),
	places = world.between(at(32208, 32021, 13), at(32208, 32025, 13)),
	arrives = at(32207, 32041, 14),
	area = { 32199, 32039, 32229, 32055, 14 }, exit = at(32210, 32035, 13),
	level = 250, time = 30 * MINUTE,
	monsters = function(room)
		return helpers[room:name()]
	end,
})

world.boss_room({
	boss = "Faceless Bane", at = at(33617, 32561, 13),
	lever = at(33637, 32562, 13),
	places = world.between(at(33638, 32562, 13), at(33642, 32562, 13)),
	arrives = at(33617, 32567, 13),
	area = { 33607, 32553, 33627, 32570, 13 }, exit = at(33618, 32523, 15),
	level = 250, time = 15 * MINUTE,
})

world.boss_room({
	boss = "The Nightmare Beast", at = at(32208, 32046, 15),
	lever = at(32212, 32069, 15),
	places = world.between(at(32210, 32070, 15), at(32214, 32071, 15)),
	arrives = at(32208, 32052, 15),
	area = { 32195, 32035, 32220, 32055, 15 }, exit = at(32211, 32084, 15),
	level = 250,
})
