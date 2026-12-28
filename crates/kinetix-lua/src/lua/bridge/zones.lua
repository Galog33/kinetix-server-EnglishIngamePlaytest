-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Zones and callbacks of whole systems, with the names of Canary.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old = classes.old

----------------------------------------------------------------------- zones

local by_name, by_number = {}, {}

-- The rooms of bosses are zones too: "boss.the-pale-worm".
local function room_number(name)
	local boss = name:match("^boss%.(.+)$")
	for _, room in ipairs(boss and kinetix.boss_rooms or {}) do
		if type(room.boss) == "string" and room.boss:lower():gsub(" ", "-") == boss then
			return room.region.number
		end
	end
end

local Zone, zone_meta
Zone, zone_meta = classes.make("Zone", nil, function(name)
	if type(name) ~= "string" then
		error("a zone needs a name", 2)
	end
	if not by_name[name] then
		local zone = setmetatable({ name = name, number = room_number(name) or native.region() }, zone_meta)
		by_name[name], by_number[zone.number] = zone, zone
	end
	return by_name[name]
end)

zone_meta.has_objects = true

function Zone:getName()
	return self.name
end

function Zone.getByName(name)
	return by_name[name] or room_number(name) and Zone(name) or nil
end

local function at(position)
	local zones = {}
	for _, number in ipairs(native.regions_at(classes.xyz(position))) do
		zones[#zones + 1] = by_number[number]
	end
	return zones
end

Zone.getByPosition = at
Position.getZones = at

function Creature:getZones()
	local position = self:getPosition()
	return position and at(position) or {}
end

function Zone.getAll()
	local all = {}
	for _, zone in pairs(by_name) do
		all[#all + 1] = zone
	end
	return all
end

local function mark(zone, one, other, inside)
	local x, y, z = classes.xyz(one)
	native.region_mark(zone.number, x, y, z, other.x, other.y, other.z, inside)
	return true
end

function Zone:addArea(one, other)
	return mark(self, one, other, true)
end

function Zone:subtractArea(one, other)
	return mark(self, one, other, false)
end

-- There is no list to renew: who is inside is looked up each time.
function Zone:refresh()
	return true
end

local function positions(numbers)
	local list = {}
	for index = 1, #numbers, 3 do
		list[#list + 1] = Position(numbers[index], numbers[index + 1], numbers[index + 2])
	end
	return list
end

function Zone:getPositions()
	return positions(native.region_tiles(self.number))
end

-- Random places for that many monsters: never in a protection zone or house.
function Zone:monsterPlaces(amount)
	return positions(native.region_monster_places(self.number, amount))
end

function Zone:getCreatures()
	return classes.all(native.region_creatures(self.number))
end

local function only(name, wanted)
	Zone[name] = function(self)
		local found = {}
		for _, creature in ipairs(self:getCreatures()) do
			if native.creature(creature, "kind") == wanted then
				found[#found + 1] = creature
			end
		end
		return found
	end
end
only("getPlayers", "player")
only("getMonsters", "monster")
only("getNpcs", "npc")

function Zone:getMonstersByName(name)
	local found = {}
	for _, monster in ipairs(self:getMonsters()) do
		if monster:getName():lower() == name:lower() then
			found[#found + 1] = monster
		end
	end
	return found
end

function Zone:countMonsters(name)
	return #(name and self:getMonstersByName(name) or self:getMonsters())
end

-- How many players are in it, but for those of a group with this flag.
function Zone:countPlayers(but)
	local count = 0
	for _, player in ipairs(self:getPlayers()) do
		if not but or not player:hasGroupFlag(but) then
			count = count + 1
		end
	end
	return count
end

function Zone:isInZone(position)
	for _, zone in ipairs(at(position)) do
		if zone == self then
			return true
		end
	end
	return false
end

-- Somewhere a creature may stand; nothing if there is no such place.
function Zone:randomPosition()
	local free = {}
	for _, position in ipairs(self:getPositions()) do
		local tile = Tile(position)
		if tile and tile:isWalkable(false, false, false, false, true) then
			free[#free + 1] = position
		end
	end
	return free[1] and free[math.random(#free)]
end

function Zone:sendTextMessage(...)
	for _, player in ipairs(self:getPlayers()) do
		player:sendTextMessage(...)
	end
end

-- No creature of a player gets in.
function Zone:blockFamiliars()
	return native.region_rule(self.number, "bars_servants", true)
end

-- No monster gets out.
function Zone:trapMonsters()
	return native.region_rule(self.number, "keeps_monsters", true)
end

function Zone:getItems()
	local list = {}
	for _, position in ipairs(self:getPositions()) do
		local tile = Tile(position)
		for _, item in ipairs(tile and tile:getItems() or {}) do
			list[#list + 1] = item
		end
	end
	return list
end

function Zone:setRemoveDestination(position)
	self.destination = Position(position)
	return true
end

function Zone:getRemoveDestination()
	return self.destination
end

function Zone:removePlayers()
	for _, player in ipairs(self:getPlayers()) do
		player:teleportTo(self.destination or player:getTown():getTemplePosition())
	end
	return true
end

local function clear(name, list)
	Zone[name] = function(self)
		for _, creature in ipairs(self[list](self)) do
			creature:remove()
		end
		return true
	end
end
clear("removeMonsters", "getMonsters")
clear("removeNpcs", "getNpcs")

------------------------------------------------------------------- callbacks

local called = {
	zoneAfterCreatureEnter = {}, zoneAfterCreatureLeave = {}, playerOnLoginComplete = {},
	playerOnStorageUpdate = {},
	playerOnKill = {}, playerOnThink = {}, partyOnDisband = {},
	monsterOnDropLoot = {}, monsterPostDropLoot = {}, creatureOnCombat = {},
}

local EventCallback, callback_meta
EventCallback, callback_meta = classes.make("EventCallback", nil, function(name)
	return setmetatable({ name = name }, callback_meta)
end)
callback_meta.has_objects = true

function EventCallback:type(kind)
	rawset(self, "kind", kind)
	return true
end

function EventCallback:register()
	for key, run in pairs(self) do
		if type(run) == "function" then
			if called[key] then
				table.insert(called[key], kinetix.keep(run, run))
			else
				parts.ignore("callback " .. key)
			end
		end
	end
	return true
end

local function call(kind, ...)
	for _, number in ipairs(called[kind]) do
		if kinetix.can_run(number) then
			local ok, reason = pcall(kinetix.run, number, ...)
			if not ok then
				native.log("error", ("script error in %s: %s"):format(kind, tostring(reason)))
			end
		end
	end
end

parts.callbacks = call

function parts.has_callbacks(kind)
	return called[kind][1] ~= nil
end

-- What scripts want of one zone only: `afterEnter(zone, creature)`,
-- `afterLeave(zone, creature)` and `onSpawn(monster, position)`.
local watches = {} -- by number of the zone

ZoneEvent = setmetatable({}, {
	__call = function(self, zone)
		return setmetatable({ zone = zone }, { __index = self })
	end,
})

function ZoneEvent:register()
	local function keep(name)
		return self[name] and kinetix.keep(self[name], self[name]) or nil
	end
	if self.beforeEnter or self.beforeLeave then
		error("a zone is told of who came and who left, not of who is about to", 2)
	end
	local number = self.zone.number
	watches[number] = watches[number] or {}
	table.insert(watches[number], {
		enter = keep("afterEnter"), leave = keep("afterLeave"), spawn = keep("onSpawn"),
	})
	return true
end

local function answer(number, ...)
	if number and kinetix.can_run(number) then
		local ok, reason = pcall(kinetix.run, number, ...)
		if not ok then
			native.log("error", "script error in a zone: " .. tostring(reason))
		end
	end
end

local function watched(zone, creature, entered)
	for _, watch in ipairs(watches[zone.number] or {}) do
		answer(entered and watch.enter or not entered and watch.leave, zone, creature)
		if entered and creature:isMonster() then
			answer(watch.spawn, creature:getMonster(), creature:getPosition())
		end
	end
end

function kinetix.hooks.region(who, number, entered)
	local zone, creature = by_number[number], old(who)
	if zone and creature then
		watched(zone, creature, entered)
		call(entered and "zoneAfterCreatureEnter" or "zoneAfterCreatureLeave", zone, creature)
	end
end

kinetix.listen("login", function(who)
	call("playerOnLoginComplete", old(who))
end, function() end)
