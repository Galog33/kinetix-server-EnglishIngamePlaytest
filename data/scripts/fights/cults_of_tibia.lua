-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The seven bosses of Cults of Tibia. How each one changes as it is hurt is
-- still in `data/global/scripts/quests/cults_of_tibia`.
-- ASSUMED(15.40): the hour to win and the five minutes to leave.
local places = include("quests/places")
local at = world.position
local MINUTE = 60

-- The seven rooms share the lever, the times and the size of the team.
local function cult_room(given)
	given.time, given.time_after = 60 * MINUTE, 5 * MINUTE
	return world.boss_room(given)
end

---------------------------------------------------------- the barkless: Leiden

-- Leiden comes weak, and what heals it is what defeats it.
cult_room({
	boss = "Ravenous Hunger",
	action_id = 5501,
	places = world.between(at(33138, 31953, 15), at(33138, 31957, 15)),
	arrives = at(33161, 31959, 15),
	area = { 33151, 31942, 33176, 31966, 15 }, exit = at(33121, 31951, 15),
	monsters = { { "Wine Cask", at = at(33162, 31945, 15) } },
	began = function(room)
		local leiden = room:bring("Leiden", at(33162, 31950, 15))
		if leiden then
			leiden:set_health(math.floor(leiden:health() / 2))
		end
	end,
})

------------------------------------------------- the minotaurs: The False God

local IDOL = 25300

-- Statues that come to life one by one, and then spheres of wrath.
local function wake_idols(room)
	local idols = {}
	for _, row in ipairs({ 31910, 31921 }) do
		for column = 33158, 33168, 2 do
			table.insert(idols, at(column, row, 15))
		end
	end
	for turn, place in ipairs(idols) do
		places.put(IDOL, place)
		room:later(turn * 15, function()
			places.take(IDOL, place)
			room:bring("Minotaur Idol", place)
		end)
	end
	for turn = 13, 16 do
		room:later(turn * 15, function()
			room:bring("Sphere Of Wrath", at(math.random(33158, 33169), math.random(31912, 31919), 15))
		end)
	end
end

cult_room({
	boss = "The False God", at = at(33159, 31914, 15),
	action_id = 5502,
	places = world.between(at(33162, 31893, 15), at(33162, 31897, 15)),
	arrives = at(33169, 31915, 15),
	area = { 33152, 31908, 33175, 31923, 15 }, exit = at(33181, 31894, 15),
	began = wake_idols,
})

------------------------------------------------ the humans: Essence of Malice

cult_room({
	boss = "Essence of Malice",
	action_id = 5500,
	places = world.between(at(33095, 31943, 15), at(33095, 31947, 15)),
	arrives = at(33098, 31921, 15),
	area = { 33084, 31907, 33114, 31933, 15 }, exit = at(33091, 31963, 15),
	monsters = {
		{ "Pillar of Summoning", at = at(33093, 31919, 15) },
		{ "Pillar of Death", at = at(33098, 31915, 15) },
		{ "Pillar of Protection", at = at(33103, 31919, 15) },
		{ "Pillar of Healing", at = at(33101, 31925, 15) },
		{ "Pillar of Draining", at = at(33095, 31925, 15) },
		{ "Dorokoll The Mystic STOP", at = at(33095, 31924, 15) },
		{ "Eshtaba The Conjurer STOP", at = at(33094, 31919, 15) },
		{ "Eliz The Unyielding STOP", at = at(33102, 31919, 15) },
		{ "Mezlon The Defiler STOP", at = at(33101, 31924, 15) },
		{ "Malkhar Deathbringer STOP", at = at(33098, 31916, 15) },
	},
})

--------------------------------------------- the misguided: The Souldespoiler

local GEYSER, ERUPTING = 25509, 25510
local GEYSERS = {
	at(33132, 31917, 15), at(33135, 31919, 15), at(33135, 31923, 15), at(33128, 31922, 15),
	at(33128, 31918, 15), at(33124, 31920, 15), at(33124, 31925, 15), at(33131, 31927, 15),
	at(33135, 31926, 15), at(33128, 31929, 15), at(33133, 31930, 15), at(33127, 31933, 15),
}

-- Every nine seconds one of the geysers erupts, for as long.
local function erupt(room)
	room:later(9, function()
		local place = GEYSERS[math.random(#GEYSERS)]
		if places.find(GEYSER, place) and not places.find(ERUPTING, place) then
			room:later(5, function()
				places.put(ERUPTING, place)
				local anyone = room.region:players()[1]
				if anyone then
					anyone:say("SPLASH!", place)
				end
				-- Even if the fight ends before.
				after(9000, function() places.take(ERUPTING, place) end)
			end)
		end
		erupt(room)
	end)
end

cult_room({
	boss = "The Souldespoiler",
	action_id = 5503,
	places = world.between(at(33127, 31892, 15), at(33127, 31896, 15)),
	arrives = at(33130, 31919, 15),
	area = { 33119, 31913, 33142, 31936, 15 }, exit = at(33109, 31887, 15),
	monsters = { { "The Sinister Hermit Dirty", at = at(33131, 31925, 15) } },
	began = erupt,
})

--------------------------------------------- the orcs: The Armored Voidborn

-- Beams between four crystals close the boss in until the machine is gone.
local CRYSTAL, BEAM_ACROSS, BEAM_DOWN = 7805, 6116, 6117

local function close_in()
	for _, corner in ipairs({ at(33133, 31856, 15), at(33140, 31856, 15), at(33140, 31863, 15), at(33133, 31863, 15) }) do
		places.put(CRYSTAL, corner)
	end
	for _, row in ipairs({ 31856, 31863 }) do
		for _, place in ipairs(world.between(at(33134, row, 15), at(33139, row, 15))) do
			places.put(BEAM_ACROSS, place)
		end
	end
	for _, column in ipairs({ 33133, 33140 }) do
		for _, place in ipairs(world.between(at(column, 31857, 15), at(column, 31862, 15))) do
			places.put(BEAM_DOWN, place)
		end
	end
end

cult_room({
	boss = "The Armored Voidborn", at = at(33135, 31859, 15),
	ends_with = "The Unarmored Voidborn",
	action_id = 5504,
	places = world.between(at(33164, 31859, 15), at(33164, 31863, 15)),
	arrives = at(33137, 31867, 15),
	area = { 33123, 31846, 33149, 31871, 15 }, exit = at(33179, 31840, 15),
	monsters = {
		{ "Security Golem", at = { at(33131, 31855, 15), at(33142, 31855, 15), at(33141, 31863, 15), at(33132, 31863, 15) } },
		{ "Containment Machine", at = at(33133, 31864, 15) },
	},
	began = close_in,
})

------------------------------------------------------- the life: The Sandking

cult_room({
	boss = "The Sandking",
	action_id = 5505,
	places = world.between(at(33507, 32228, 10), at(33507, 32232, 10)),
	arrives = at(33099, 31864, 15),
	area = { 33087, 31848, 33109, 31871, 15 }, exit = at(33459, 32269, 10),
	monsters = { { "The Sandking Fake", at = at(33099, 31858, 15) } },
})

---------------------------------------------- the end: The Source Of Corruption

-- The two rooms above that the souls of the dark come to.
local SHRINES = {
	{ room = world.region({ areas = { { 33023, 31904, 33037, 31915, 14 } } }), west = 33028, east = 33036 },
	{ room = world.region({ areas = { { 33039, 31902, 33052, 31916, 14 } } }), west = 33042, east = 33051 },
}
local MOST_SOULS = 4

-- Every half a minute a dark soul comes to each shrine with someone in it. As
-- the fifth one would come, those before vanish.
local function bring_dark_souls(room)
	room:later(30, function()
		for _, shrine in ipairs(SHRINES) do
			if #shrine.room:players() > 0 then
				local souls = shrine.room:monsters("Dark Soul")
				for _, soul in ipairs(#souls >= MOST_SOULS and souls or {}) do
					soul:vanish()
				end
				room:bring("Dark Soul", at(math.random(shrine.west, shrine.east), math.random(31908, 31914), 14))
			end
		end
		bring_dark_souls(room)
	end)
end

local function bring_stolen_souls(room)
	room:later(30, function()
		local name = math.random(2) == 1 and "Stolen Soul" or "Soul Reaper"
		room:bring(name, at(math.random(33034, 33048), math.random(31916, 31927), 15))
		bring_stolen_souls(room)
	end)
end

cult_room({
	boss = "The Source Of Corruption",
	action_id = 5506,
	places = {
		at(33074, 31884, 15), at(33073, 31885, 15), at(33074, 31885, 15), at(33075, 31885, 15), at(33073, 31886, 15),
		at(33074, 31886, 15), at(33075, 31886, 15), at(33073, 31887, 15), at(33074, 31887, 15), at(33075, 31887, 15),
	},
	arrives = at(33039, 31925, 15),
	area = { 33023, 31904, 33052, 31932, 14, 15 }, exit = at(33072, 31867, 15),
	monsters = {
		{ "The Remorseless Corruptor", at = at(33039, 31922, 15) },
		{ "Zarcorix Of Yalahar", at = at(33039, 31921, 15) },
		{ "Stolen Soul", at = at(33039, 31920, 15) },
		{ "Soul Reaper", at = at(33039, 31919, 15) },
	},
	began = function(room)
		bring_dark_souls(room)
		bring_stolen_souls(room)
	end,
})
