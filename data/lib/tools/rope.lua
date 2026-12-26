-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Climbs out of a hole, or pulls up who or what is down one.
local tools = include("tools/common")

local spots = tools.set(386, 421, 7762, 12202, 12935, 12936, 14238, 17238, 21965, 21966, 21967, 21968, 23363)
local holes = tools.set(
	294, 369, 370, 385, 394, 411, 412, 413, 432, 433, 435, 482, 483, 594, 595, 607, 609, 610, 615, 868, 874,
	1156, 4824, 5731, 7515, 7516, 7517, 7518, 7519, 7520, 7521, 7522, 7737, 7755, 7762, 7767, 7768, 8144,
	8690, 8709, 12203, 12961, 17239, 19220, 21342, 23364
)

-- South of the hole if possible, as everyone expects.
local sides = { { 0, 1 }, { 0, -1 }, { 1, 0 }, { -1, 0 }, { -1, 1 }, { 1, 1 }, { -1, -1 }, { 1, -1 } }

local function leads_away(tile)
	for _, type in ipairs(tile:types()) do
		if kind(type, "floor_change") then
			return true
		end
	end
	return false
end

-- Where who comes out of a hole stands.
local function beside(hole)
	for _, side in ipairs(sides) do
		local tile = world.tile(hole:offset(side[1], side[2]))
		if tile and tile:is_free() and not leads_away(tile) then
			return tile.position
		end
	end
end

local function lift(player, who, to)
	local ok, reason = who:may_go(to)
	if ok then
		ok, reason = who:teleport(to)
	end
	if not ok then
		player:refuse(reason)
	end
end

local function pull(player, hole, to)
	local below = world.tile(hole:offset(0, 0, 1))
	if not below then
		return player:refuse("Sorry, not possible.")
	elseif below:is_house() and not player:may_go(below.position) then
		return player:refuse("You are not invited.")
	end
	-- Since 2010 monsters stay where they are.
	local creatures = below:creatures()
	local first = creatures[#creatures]
	if first then
		if first:is_player() then
			return lift(player, first, to)
		end
		return player:refuse("Sorry, not possible.")
	end
	-- What lies loose comes after the rest, the uppermost first.
	for _, item in ipairs(below:items()) do
		if kind(item:type(), "movable") then
			local ok, reason = item:move_to(to)
			return ok or player:refuse(reason)
		end
	end
	player:refuse("Sorry, not possible.")
end

return function(use)
	local tile = tools.ground_of(use)
	if not tile then
		return false
	end
	local at, is_spot, is_hole = tile.position, false, false
	for _, type in ipairs(tile:types()) do
		is_spot = is_spot or spots[type]
		is_hole = is_hole or holes[type]
	end
	if not (is_spot and at.z > 0 or is_hole and at.z < 15) then
		return false
	end
	local to = beside(is_spot and at:offset(0, 0, -1) or at)
	if not to then
		use.player:refuse("There is not enough room.")
	elseif is_spot then
		lift(use.player, use.player, to)
	else
		pull(use.player, at, to)
	end
	return true
end
