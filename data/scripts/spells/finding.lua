-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Spells that tell where someone is. How to write one: scripts/spells/README.md.

local STAFF = 4 -- rank from which players cannot be found by the others

-- How somewhere is told: by how far and on which floor.
local near = { below = "is below you", same = "is standing next to you", above = "is above you" }
local close = {
	below = "is on a lower level to the ", same = "is to the ", above = "is on a higher level to the ",
}

-- An eighth of a turn for each way: less than 22.5 degrees off a straight one
-- is still that one.
local STRAIGHT = math.tan(math.rad(22.5))

local function way(x, y)
	local across, along = math.abs(x), math.abs(y)
	local north_south = y > 0 and "south" or "north"
	local east_west = x > 0 and "east" or "west"
	if along < across * STRAIGHT then
		return east_west
	elseif across < along * STRAIGHT then
		return north_south
	end
	return north_south .. "-" .. east_west
end

local function where(from, to)
	local x, y = to.x - from.x, to.y - from.y
	local far = math.max(math.abs(x), math.abs(y))
	local floor = to.z < from.z and "above" or to.z > from.z and "below" or "same"
	if far < 5 then
		return near[floor]
	elseif far < 101 then
		return close[floor] .. way(x, y)
	elseif far < 275 then
		return "is far to the " .. way(x, y)
	end
	return "is very far to the " .. way(x, y)
end

spell("Find Person", {
	id = 20, words = "exiva", group = "support",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 8, mana = 20,
	cooldown = 2,
	aim = "self", text = true,
	effect = "blue magic",
	cast = function(cast)
		local player, other = cast.player, world.player_named(cast.text or "")
		if not other or other:rank() >= STAFF and player:rank() < STAFF then
			return cast:refuse("A player with this name is not online.")
		elseif not player:may_find(other) then
			-- Hidden, as those behind a Prevail Shield of the Wheel are.
			return cast:refuse("A player with this name is not online.")
		end
		player:message(("%s %s."):format(other:name(), where(player:true_position(), other:true_position())), "look")
	end,
})

-- By how many have to be killed to know everything about the monster.
local difficulties = {
	{ 25, "Harmless" }, { 250, "Trivial" }, { 500, "Easy" }, { 1000, "Medium" }, { 2500, "Hard" },
	{ 5000, "Challenging" },
}
local SOON = 15 -- minutes left from which it tells the time

local function difficulty(player, monster)
	if player:knows_monster(monster) then
		local kills = monster:kills_to_know()
		for _, step in ipairs(difficulties) do
			if kills <= step[1] then
				return step[2]
			end
		end
	end
	return "Unknown"
end

spell("Find Fiend", {
	id = 248, words = "exiva moe res", group = "support",
	vocations = { "druid", "knight", "monk", "paladin", "sorcerer" }, level = 25, mana = 20,
	cooldown = 2,
	aim = "self",
	effect = "blue magic",
	cast = function(cast)
		local player = cast.player
		local here, nearest, least = player:true_position(), nil, nil
		for _, fiend in ipairs(world.fiendish()) do
			local at = fiend.creature:position()
			local far = math.max(math.abs(at.x - here.x), math.abs(at.y - here.y))
			if not least or far < least then
				nearest, least = fiend, far
			end
		end
		if not nearest then
			return cast:refuse("No creatures around")
		end
		local monster = nearest.creature
		local text = ('The monster %s. Be prepared to find a creature of difficulty level "%s".'):format(
			where(here, monster:position()), difficulty(player, monster))
		if nearest.left < SOON * 60 then
			text = ("%s This monster will stay fiendish for less than %d minutes and %d seconds."):format(
				text, math.floor(nearest.left / 60), nearest.left % 60)
		end
		player:message(text, "look")
	end,
})
