-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Rooms of quests: who is in them, emptying them and finding a place there.

local function inside(center, range_x, range_y, only_players)
	return Game.getSpectators(center, false, only_players, range_x, range_x, range_y, range_y)
end

function roomIsOccupied(center, only_players, range_x, range_y)
	return #inside(center, range_x, range_y, only_players) > 0
end

-- Takes the monsters out.
function clearRoom(center, range_x, range_y, storage)
	for _, creature in ipairs(inside(center, range_x, range_y, false)) do
		if creature:isMonster() then
			creature:remove()
		end
	end
	if storage and Game.getStorageValue(storage) == 1 then
		Game.setStorageValue(storage, -1)
	end
end

function iterateArea(run, from, to)
	for z = from.z, to.z do
		for y = from.y, to.y do
			for x = from.x, to.x do
				run(Position(x, y, z))
			end
		end
	end
end

function isPlayerInArea(from, to)
	for z = from.z, to.z do
		for y = from.y, to.y do
			for x = from.x, to.x do
				local tile = Tile(x, y, z)
				local top = tile and tile:getTopCreature()
				if top and top:isPlayer() then
					return true
				end
			end
		end
	end
	return false
end

-- The same for a room with one player, or with all if none is told.
function clearBossRoom(player, center, only_players, range_x, range_y, exit)
	for _, creature in ipairs(inside(center, range_x, range_y, only_players)) do
		if creature:isMonster() then
			creature:remove()
		elseif creature:isPlayer() and (not player or creature:getId() == player) then
			creature:teleportTo(exit)
			exit:sendMagicEffect(CONST_ME_TELEPORT)
		end
	end
end

-- The time to fight is over: monsters are gone and players leave.
function clearForgotten(from, to, exit, storage)
	iterateArea(function(position)
		local tile = Tile(position)
		local creature = tile and tile:getTopCreature()
		if creature and creature:isPlayer() then
			creature:teleportTo(exit)
			exit:sendMagicEffect(CONST_ME_TELEPORT)
			creature:say("Time out! You were teleported out by strange forces.", TALKTYPE_MONSTER_SAY)
		elseif creature and creature:isMonster() then
			creature:remove()
		end
	end, from, to)
	Game.setStorageValue(storage, 0)
end

-- Some place where one can stand; the last one tried if there is none.
local function free_position(from, to, tries, suits)
	local result
	for _ = 1, tries do
		result = Position(math.random(from.x, to.x), math.random(from.y, to.y), math.random(from.z, to.z))
		local tile = Tile(result)
		if tile and tile:isWalkable(false, false, false, false, true) and (not suits or suits(tile)) then
			break
		end
	end
	return result
end

function Position.getFreePosition(from, to)
	return free_position(from, to, 20)
end

function Position.getFreeSand()
	return free_position(ghost_detector_area.from, ghost_detector_area.to, 50, function(tile)
		return tile:getGround():getName() == "grey sand"
	end)
end

-- Sends away whoever stands there.
function Position:hasCreature(destination)
	local tile = Tile(self)
	local creature = tile and tile:getTopCreature()
	if creature then
		creature:teleportTo(destination, true)
	end
end

function Position.hasCreatureInArea(from, to, removes, removes_players, destination)
	iterateArea(function(position)
		local tile = removes and Tile(position)
		for _, creature in ipairs(tile and tile:getCreatures() or {}) do
			if creature:isMonster() then
				creature:remove()
			elseif removes_players and creature:isPlayer() then
				creature:teleportTo(destination)
			end
		end
	end, from, to)
end

-- Brings back an item and the lever that took it away.
function Position.revertItem(place, item, lever_place, lever, lever_after, effect)
	local tile = Tile(lever_place)
	local used = tile and tile:getItemById(lever)
	if used then
		used:transform(lever_after)
	end
	Position(place):createItem(item, effect)
end

-- Who is in a room, asked by the scripts that let players in.
Spectators = setmetatable({}, {
	__call = function(self)
		return setmetatable({ only_players = true, found = {} }, { __index = self })
	end,
})

function Spectators:setOnlyPlayer(only)
	self.only_players = only
end

function Spectators:setRemoveDestination(destination)
	self.destination = destination
end

function Spectators:setCheckPosition(area)
	self.area = area
end

function Spectators:check(area)
	area = area or self.area
	local range_x, range_y = (area.to.x - area.from.x) / 2, (area.to.y - area.from.y) / 2
	self.area = area
	self.found = inside(Position(area.from.x + range_x, area.from.y + range_y, area.from.z), range_x, range_y, self.only_players)
	return self.found
end

function Spectators:getPlayers()
	local count = 0
	for _, creature in ipairs(self.found) do
		count = count + (creature:isPlayer() and 1 or 0)
	end
	return count
end

function Spectators:removeMonsters()
	for _, creature in ipairs(self.found) do
		if creature:isMonster() then
			creature:remove()
		end
	end
end

function Spectators:removePlayers()
	for _, creature in ipairs(self.found) do
		if creature:isPlayer() then
			creature:teleportTo(self.destination or creature:getTown():getTemplePosition())
		end
	end
end

function Spectators:clearCreaturesCache()
	self.found = {}
end
