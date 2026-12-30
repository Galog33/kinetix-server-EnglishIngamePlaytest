-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The treasure of the fairies: a map in four parts, from the Tooth Fairy, a
-- tired tree, a grumpy stone and a mushroom, and what it leads to. Who gives
-- what is said here; where it is done is in `scripts/quests/fairy_treasure.lua`.
local dreams = include("quests/threatened_dreams")
local treasure = {}

treasure.PRESENT, treasure.MILK_TOOTH, treasure.PEARL = 25302, 25303, 3026
treasure.UPPER_LEFT, treasure.BOTTOM_LEFT, treasure.UPPER_RIGHT, treasure.MAP = 24943, 24944, 24945, 24947
treasure.CHILDREN, treasure.STONES = 3, 5
treasure.ASKED, treasure.DONE = 1, 2

local QUEST = dreams.QUEST .. "FairyTreasure."

function treasure.get(player, name)
	return math.max(0, player:quest(QUEST .. name))
end

function treasure.set(player, name, value)
	dreams.begin(player)
	player:set_quest(QUEST .. name, value)
end

-- Things that count once each, as bits of a number.
function treasure.has(player, name, index)
	return math.floor(treasure.get(player, name) / 2 ^ (index - 1)) % 2 == 1
end

function treasure.add(player, name, index)
	if not treasure.has(player, name, index) then
		treasure.set(player, name, treasure.get(player, name) + 2 ^ (index - 1))
	end
end

function treasure.has_all(player, name, count)
	return treasure.get(player, name) == 2 ^ count - 1
end

---------------------------------------------------------- the Tooth Fairy

-- What she collects, one of each.
treasure.teeth = {
	{ 10196, "orc tooth" }, { 22649, "shark teeth" }, { 9685, "vampire teeth" },
	{ 5893, "perfect behemoth fang" }, { 10275, "carrion worm fang" }, { 22052, "werewolf fangs" },
}

function treasure.visited_all(player)
	return treasure.has_all(player, "MilkTeeth", treasure.CHILDREN) and treasure.has_all(player, "Presents", treasure.CHILDREN)
end

local function honour(player)
	if treasure.get(player, "Teeth") == treasure.DONE and treasure.has_all(player, "Collected", #treasure.teeth) then
		player:achieve("Toothfairy Assistant")
	end
end

function treasure.finish_teeth(player)
	treasure.set(player, "Teeth", treasure.DONE)
	local teeth = player:carries(treasure.MILK_TOOTH)
	if teeth > 0 then
		player:take(treasure.MILK_TOOTH, math.min(teeth, treasure.CHILDREN))
	end
	player:hand(treasure.UPPER_LEFT)
	honour(player)
end

function treasure.collect(player, index)
	if treasure.has(player, "Collected", index)
		or not player:exchange({ carried = { { treasure.teeth[index][1], 1 } }, gives = { { treasure.PEARL, 1 } } }) then
		return false
	end
	treasure.add(player, "Collected", index)
	honour(player)
	return true
end

return treasure
