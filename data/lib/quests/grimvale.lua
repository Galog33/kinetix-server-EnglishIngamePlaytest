-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Grimvale: when the moon is full, and how far one is in its three missions. Who
-- asks for what is said by the NPCs; where it is done is in
-- `scripts/quests/grimvale.lua`, `the_curse_spreads.lua` and `an_ancient_feud.lua`.
local storyline = include("quests/storyline")
local grimvale = {}

local QUEST = "U10_80.GrimvaleQuest."

-- From the 12th to the 14th of every month, as in the calendar of events.
grimvale.FIRST_DAY, grimvale.LAST_DAY = 12, 14

function grimvale.is_full_moon()
	local day = date("*t").day
	return day >= grimvale.FIRST_DAY and day <= grimvale.LAST_DAY
end

function grimvale.get(player, name)
	return math.max(0, player:quest(QUEST .. name))
end

function grimvale.set(player, name, value)
	player:set_quest(QUEST .. "Started", 1)
	player:set_quest(QUEST .. name, value)
end

-- The skull in the lairs only talks then.
function grimvale.is_night()
	return world.is_night()
end

-- Things that count once each, as bits of a number.
function grimvale.has(player, name, index)
	return math.floor(grimvale.get(player, name) / 2 ^ (index - 1)) % 2 == 1
end

-- True if it was the last one of `count`.
function grimvale.add(player, name, index, count)
	if not grimvale.has(player, name, index) then
		grimvale.set(player, name, grimvale.get(player, name) + 2 ^ (index - 1))
	end
	return grimvale.get(player, name) == 2 ^ count - 1
end

--------------------------------------------------- the curse of the full moon

grimvale.MOON_BEGUN, grimvale.MOON_BROKEN = 1, 2
grimvale.BLOSSOM, grimvale.BLOSSOMS, grimvale.BEASTS = 22082, 3, 50

function grimvale.begin_moon(player)
	if grimvale.get(player, "Moon") == 0 then
		grimvale.set(player, "Moon", grimvale.MOON_BEGUN)
	end
end

-- Whether the way to Feroxa is open for them.
function grimvale.is_contender(player)
	return grimvale.get(player, "Blossoms") > 0 and grimvale.get(player, "Beasts") >= grimvale.BEASTS
end

-- Two missions make one achievement, whatever their order.
local function honour(player)
	if grimvale.get(player, "Moon") == grimvale.MOON_BROKEN and grimvale.get(player, "Spread") >= grimvale.spread.DONE then
		player:achieve("Over the Moon")
	end
end

function grimvale.break_moon(player)
	if grimvale.get(player, "Moon") ~= grimvale.MOON_BROKEN then
		grimvale.set(player, "Moon", grimvale.MOON_BROKEN)
		honour(player)
	end
end

------------------------------------------------------------ the curse spreads

-- How far the story is, by what comes next.
grimvale.spread = {
	ASK_MILOS = 1, NOTES = 2, BREW = 3, ASK_YOEM = 4, SANCTUM = 5, TELL_YOEM = 6, TELL_MILOS = 7,
	TOTEMS = 8, WATER = 9, WATER_IS_CLEAN = 10, TELL_DANIEL = 11, LEADERS = 12, LEADERS_DEAD = 13, DONE = 14,
}
grimvale.the_curse = storyline.new(QUEST, "Spread")
-- What was written down about it: gold, silver, shadow bite and the rest.
grimvale.NOTES = { 27372, 27371, 27443, 27370 }
grimvale.CRIMSON, grimvale.SILVER_DUST, grimvale.GOLD_DUST, grimvale.BERRIES = 27465, 27447, 27446, 27460
grimvale.DISTILLATE, grimvale.LEY_LINES, grimvale.SUON, grimvale.FOXTAIL = 27461, 27464, 27499, 27565
grimvale.LEADERS = { "Bloodback", "Darkfang", "Sharpclaw", "Black Vixen", "Shadowpelt" }

function grimvale.finish_spread(player)
	player:hand(grimvale.FOXTAIL)
	honour(player)
end

-------------------------------------------------------------- an ancient feud

grimvale.feud = {
	ASK_DOMIZIAN = 1, SITES = 2, ASK_SKULL = 3, TELL_UNDEAD = 4, FIND_RHARGU = 5, FOOD = 6, BURN = 7,
	ASK_FOR_HELP = 8, BLESS = 9, TELL_BURNT = 10, HUNT = 11, STATUE = 12, BOSSES = 13, HELIODOR = 14,
	PARDONED = 15, DONE = 16,
}
grimvale.the_feud = storyline.new(QUEST, "Feud")
grimvale.HYAENAS = 300
grimvale.EMPTY_CASK = 33917
grimvale.CASKS = { 33931, 33939, 33940, 33941, 33942 } -- with one salted rat to five
grimvale.TORCH, grimvale.BLESSED_TORCH, grimvale.LION_RING = 34017, 34016, 34080
grimvale.FOOD = { { 12310, 1 }, { 33947, 1 }, { 9691, 5 }, { grimvale.CASKS[5], 1 } }
grimvale.SHORTCUT, grimvale.DOORS = "AncientFeudShortcut", "AncientFeudDoors"

return grimvale
