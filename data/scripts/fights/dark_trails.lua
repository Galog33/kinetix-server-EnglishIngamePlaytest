-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The bosses of Dark Trails. Whoever wins leaves by the portal that opens for
-- five minutes as they fall.
-- ASSUMED(15.40): the time to win; CipSoft never told of one.
local places = include("quests/places")
local at = world.position
local MINUTE = 60
local QUEST = "U10_50.DarkTrails."

local PORTAL = 1949

-- The way out, and how far each of the winners is.
local function won(fight)
	return function(_, players)
		local portal = places.put(PORTAL, fight.portal)
		if portal then
			portal:lead_to(fight.leads_to)
			world.effect(fight.portal, "teleport")
			after(5 * MINUTE * 1000, function()
				if places.take(PORTAL, fight.portal) then
					world.effect(fight.portal, "poff")
				end
			end)
		end
		for _, player in ipairs(players) do
			if player:quest(QUEST .. fight.mission) < 1 then
				player:set_quest(QUEST .. fight.mission, 1)
			end
		end
	end
end

-- Runes that block the way make Shargon leave, and his reapers come instead.
-- ASSUMED(15.40): how many; players tell of twenty to thirty.
local WALLS, REAPERS = { [2128] = true, [2129] = true, [2130] = true }, 25

local function watch_the_walls(room, fight)
	local boss = fight.boss
	room:every(1, function()
		if not boss:exists() or boss:health() < 1 then
			return
		end
		for _, at in ipairs(room.region:tiles()) do
			for _, kind in ipairs(world.tile(at):types()) do
				if WALLS[kind] then
					world.effect(boss:position(), "teleport")
					boss:vanish()
					for _, place in ipairs(room.region:places(REAPERS)) do
						room:bring("Death Reaper", place)
					end
					return
				end
			end
		end
	end)
end

-- The tiles with a lizard heal the Ravager as long as he stands on them.
local LIZARD_TILE = 519

local function heal_on_tiles(room, fight)
	local boss = fight.boss
	room:every(1, function()
		if boss:exists() and boss:health() > 0 and boss:health() < boss:max_health() and places.find(LIZARD_TILE, boss:position()) then
			boss:recover(math.random(7500, 9000))
			boss:say("The Ravager is healed by the strange floor rune!")
		end
	end)
end

world.boss_room({
	boss = "Death Priest Shargon", at = at(33487, 32108, 9),
	unique_id = 30002,
	places = world.between(at(33583, 31844, 10), at(33587, 31844, 10)),
	arrives = at(33486, 32120, 9),
	area = { 33477, 32101, 33497, 32121, 9 }, exit = at(33583, 31844, 10),
	least = 5, wait = 0, time = 60 * MINUTE, time_after = 5 * MINUTE,
	monsters = {
		{ "Greater Death Minion", at = {
			at(33482, 32105, 9), at(33484, 32105, 9), at(33484, 32107, 9), at(33481, 32109, 9),
			at(33482, 32111, 9), at(33488, 32106, 9), at(33490, 32106, 9), at(33492, 32109, 9),
			at(33492, 32112, 9), at(33490, 32112, 9),
		} },
	},
	began = watch_the_walls,
	fell = won({ mission = "Mission18", portal = at(33487, 32101, 9), leads_to = at(33489, 32088, 9) }),
})

world.boss_room({
	boss = "The Ravager", at = at(33487, 32079, 8),
	unique_id = 30001,
	places = world.between(at(33417, 32102, 10), at(33420, 32102, 10)),
	arrives = at(33487, 32087, 8),
	area = { 33477, 32069, 33497, 32089, 8 }, exit = at(33417, 32102, 10),
	least = 4, wait = 0, time = 60 * MINUTE, time_after = 5 * MINUTE,
	monsters = {
		{ "Greater Canopic Jar", at = { at(33486, 32081, 8), at(33488, 32081, 8), at(33486, 32083, 8), at(33488, 32083, 8) } },
	},
	began = heal_on_tiles,
	fell = won({ mission = "Mission11", portal = at(33496, 32070, 8), leads_to = at(33459, 32083, 8) }),
})
