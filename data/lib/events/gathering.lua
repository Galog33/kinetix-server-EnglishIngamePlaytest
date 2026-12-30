-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the events of the year bring to the world: visitors and monsters.
local gathering = {}

-- Tells everyone.
function gathering.announce(text)
	for _, player in ipairs(world.players()) do
		player:message(text)
	end
end

-- An NPC that stays around a place, or nothing.
function gathering.visitor(name, at)
	local npc = world.npc(name, at)
	if not npc then
		log.warn(("events: %s could not come to %s"):format(name, tostring(at)))
	end
	return npc
end

local function is_open(place)
	local tile = world.tile(place)
	return tile ~= nil and tile:is_free() and not tile:is_protected() and not tile:changes_floor()
end

-- The squares around a place that one can walk between: those joined to it or,
-- if nobody can stand there, the largest group. Whoever comes to a pocket
-- behind walls or bushes could not be reached.
local function grounds(at, reach)
	local group, groups = {}, {} -- the number of the group of each square
	local side = 2 * reach + 1
	local function key(column, row) return (row + reach) * side + column + reach end
	local function join(column, row)
		local found, number = { { column, row } }, #groups + 1
		group[key(column, row)] = number
		local next_one = 1
		while found[next_one] do
			local x, y = found[next_one][1], found[next_one][2]
			for near_y = math.max(-reach, y - 1), math.min(reach, y + 1) do
				for near_x = math.max(-reach, x - 1), math.min(reach, x + 1) do
					local near = key(near_x, near_y)
					if group[near] == nil then
						local open = is_open(at:offset(near_x, near_y))
						group[near] = open and number or false
						if open then
							found[#found + 1] = { near_x, near_y }
						end
					end
				end
			end
			next_one = next_one + 1
		end
		groups[number] = found
		return found
	end
	if is_open(at) then
		return join(0, 0)
	end
	local largest = {}
	for row = -reach, reach do
		for column = -reach, reach do
			if group[key(column, row)] == nil and is_open(at:offset(column, row)) then
				local found = join(column, row)
				largest = #found > #largest and found or largest
			end
		end
	end
	return largest
end

-- Up to so many monsters, no farther than `reach` squares from a place, where
-- one can walk to them.
function gathering.monsters(name, at, amount, reach)
	local came = {}
	local places = amount > 0 and grounds(at, reach) or {}
	while #came < amount and #places > 0 do
		local place = table.remove(places, math.random(#places))
		came[#came + 1] = world.monster(name, at:offset(place[1], place[2]))
	end
	return came
end

-- Sends away those of a list that are still there.
function gathering.disperse(monsters)
	for _, monster in ipairs(monsters) do
		if monster:exists() then
			world.effect(monster:position(), "poff")
			monster:vanish()
		end
	end
end

-- Those of a list that are still there.
function gathering.left(monsters)
	local left = {}
	for _, monster in ipairs(monsters) do
		if monster:exists() and monster:health() > 0 then
			left[#left + 1] = monster
		end
	end
	return left
end

-- More for several monsters to leave, `chance` in percent for each item. Only
-- as the server starts.
function gathering.more_loot(monsters, items, chance)
	for _, monster in ipairs(monsters) do
		for _, item in ipairs(items) do
			world.add_loot({ monster = monster, item = item, chance = chance })
		end
	end
end

return gathering
