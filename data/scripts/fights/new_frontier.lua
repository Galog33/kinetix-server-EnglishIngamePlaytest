-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The arena of Chazorai, in The New Frontier. Two competitors fight thirteen
-- champions, two at a time. The next ones come after 90 seconds, whether the
-- ones before are still alive or not, and the last one ends it.
local at = world.position

local QUEST = "U8_54.TheNewFrontier."
local PAIR_EVERY = 90
local PAIRS = {
	{ "Baron Brute", "The Axeorcist" },
	{ "Menace", "Fatality" },
	{ "Incineron", "Coldheart" },
	{ "Dreadwing", "Doomhowl" },
	{ "Haunter", "The Dreadorian" },
	{ "Rocko", "Tremorak" },
	{ "Tirecz" },
}
local CORNERS = { at(33065, 31035, 3), at(33068, 31034, 3) }
local REWARD_ROOM = at(33062, 31029, 7)

world.boss_room({
	boss = "Tirecz",
	lever = at(33079, 31014, 2),
	places = { at(33080, 31014, 2), at(33081, 31014, 2) },
	arrives = { at(33059, 31032, 3), at(33057, 31034, 3) },
	area = { 33053, 31025, 33074, 31046, 3 }, exit = at(33049, 31017, 2),
	least = 2, wait = 0, time = 30 * 60,
	may = function(player)
		local questline = player:quest(QUEST .. "Questline")
		if questline > 25 then
			return false, "You already finished this battle."
		end
		return questline == 25, "You need the permission of Chrak to enter the arena."
	end,
	began = function(room)
		for index, pair in ipairs(PAIRS) do
			local function come()
				for corner, name in ipairs(pair) do
					room:bring(name, CORNERS[corner])
					world.effect(CORNERS[corner], "teleport")
				end
			end
			if index == 1 then
				come()
			else
				room:later((index - 1) * PAIR_EVERY, come)
			end
		end
	end,
	fell = function(room, players)
		for _, player in ipairs(players) do
			player:teleport(REWARD_ROOM)
			world.effect(REWARD_ROOM, "teleport")
			player:say("You have won! As new champion take the ancient armor as reward before you leave.")
			player:achieve("Champion of Chazorai")
			if player:quest(QUEST .. "Questline") == 25 then
				player:set_quest(QUEST .. "Questline", 26)
				player:set_quest(QUEST .. "Mission09.1", 2)
			end
		end
		room:clear()
	end,
})
