-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the scripts written for Canary take for granted everywhere: how things
-- answer to `.uid`, how an event gets its function, and short helpers.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes

---------------------------------------------------------- fields of an object

local function fields(name, special)
	local methods = _G[name]
	rawgetmetatable(name).__index = function(self, key)
		local ask = special[key]
		if ask then
			return ask(self)
		end
		return methods[key]
	end
end

local function creature_fields(kind)
	return {
		uid = function(self) return self:getId() end,
		type = function() return kind end,
		itemid = function() return 1 end,
		actionid = function() return 0 end,
	}
end

fields("Player", creature_fields(CREATURETYPE_PLAYER + 1))
fields("Monster", creature_fields(CREATURETYPE_MONSTER + 1))
fields("Npc", creature_fields(CREATURETYPE_NPC + 1))

local item_fields = {
	itemid = function(self) return self:getId() end,
	actionid = function(self) return self:getActionId() end,
	uid = function(self) return self:getUniqueId() end,
	type = function(self) return self:getSubType() end,
}
for _, name in ipairs({ "Item", "Container", "Teleport" }) do
	fields(name, item_fields)
end

-- `event.onUse = function` is the same as `event:onUse(function)`; most also
-- have to be told which moment it is.
local function assigned(name, tells_moment)
	local methods = _G[name]
	rawgetmetatable(name).__newindex = function(self, key, value)
		local moment = type(key) == "string" and key:match("^on(%u%a+)$")
		local give = moment and methods[key]
		if not give then
			rawset(self, key, value)
			return
		end
		if tells_moment then
			self:type(moment:lower())
		end
		give(self, value)
	end
end

assigned("Action")
assigned("TalkAction")
assigned("Weapon")
assigned("CreatureEvent", true)
assigned("MoveEvent", true)
assigned("GlobalEvent", true)

------------------------------------------------------------- what a thing is

local questions = { "isPlayer", "isMonster", "isNpc", "isCreature", "isItem", "isContainer", "isTeleport", "isTile" }

local function no()
	return false
end

for _, name in ipairs({ "Creature", "Item", "Tile" }) do
	for _, question in ipairs(questions) do
		if not rawget(_G[name], question) then
			_G[name][question] = no
		end
	end
end

local function yes()
	return true
end

Container.isContainer, Teleport.isTeleport, Tile.isTile = yes, yes, yes

function Creature:getPlayer()
	return self:isPlayer() and self or nil
end

function Creature:getMonster()
	return self:isMonster() and self or nil
end

function Item:getType()
	return ItemType(self:getId())
end

local texts = { setText = ITEM_ATTRIBUTE_TEXT, setDescription = ITEM_ATTRIBUTE_DESCRIPTION, setName = ITEM_ATTRIBUTE_NAME }
for name, attribute in pairs(texts) do
	Item[name] = function(self, text)
		if text == "" then
			return self:removeAttribute(attribute)
		end
		return self:setAttribute(attribute, text)
	end
end

------------------------------------------------------------------ vocations

VOCATION = {
	ID = {
		NONE = 0, SORCERER = 1, DRUID = 2, PALADIN = 3, KNIGHT = 4,
		MASTER_SORCERER = 5, ELDER_DRUID = 6, ROYAL_PALADIN = 7, ELITE_KNIGHT = 8,
		MONK = 9, EXALTED_MONK = 10,
	},
	CLIENT_ID = {
		NONE = 0, KNIGHT = 1, PALADIN = 2, SORCERER = 3, DRUID = 4, MONK = 5,
		ELITE_KNIGHT = 11, ROYAL_PALADIN = 12, MASTER_SORCERER = 13, ELDER_DRUID = 14, EXALTED_MONK = 15,
	},
	BASE_ID = { NONE = 0, SORCERER = 1, DRUID = 2, PALADIN = 3, KNIGHT = 4, MONK = 9 },
}

function Vocation:getBase()
	return Vocation(self:getBaseId())
end

local bases = VOCATION.BASE_ID
local callings = {
	isSorcerer = { bases.SORCERER }, isDruid = { bases.DRUID }, isPaladin = { bases.PALADIN },
	isKnight = { bases.KNIGHT }, isMonk = { bases.MONK }, isMage = { bases.SORCERER, bases.DRUID },
}
for name, some in pairs(callings) do
	Player[name] = function(self)
		local base = self:getVocation():getBaseId()
		return base == some[1] or base == some[2]
	end
end

------------------------------------------------------------------- creatures

function Player:hasFlag(flag)
	return self:getGroup():hasFlag(flag)
end

function Player:isPremium()
	return self:getPremiumDays() > 0 or configManager.getBoolean(configKeys.FREE_PREMIUM)
end

function Player:sendCancelMessage(message)
	if type(message) == "number" then
		message = Game.getReturnMessage(message)
	end
	return self:sendTextMessage(MESSAGE_FAILURE, message)
end

-- The engine knows what each vocation gets back from food. False if it is full.
function kinetix.members.creature:feed(seconds)
	return native.feed(self, seconds)
end

-- Seconds for which what it ate still helps it to recover.
function kinetix.members.creature:food_left()
	return native.food_left(self)
end

-- Looks like a monster for a while, in thousandths of a second.
function Creature:setMonsterOutfit(name, time)
	local kind = MonsterType(name)
	if not kind then
		return false
	end
	local looks = Condition(CONDITION_OUTFIT)
	looks:setOutfit(kind:getOutfit())
	looks:setTicks(time)
	self:addCondition(looks)
	return true
end

-- The nearest place to `position` with nobody on it, up to `reach` tiles away.
-- Without one, a position that is nowhere.
function Creature:getClosestFreePosition(position, reach, must_get_there)
	reach = reach == true and 2 or reach or 1
	local here = self:getPosition()
	for distance = 0, reach do
		local best, best_distance
		for y = -distance, distance do
			for x = -distance, distance do
				if math.max(math.abs(x), math.abs(y)) == distance then
					local at = Position(position.x + x, position.y + y, position.z)
					local tile = Tile(at)
					if tile and tile:getCreatureCount() == 0 and not tile:hasProperty(CONST_PROP_IMMOVABLEBLOCKSOLID)
						and (not must_get_there or self:getPathTo(at)) then
						local far = here:getDistance(at)
						if not best or far < best_distance then
							best, best_distance = at, far
						end
					end
				end
			end
		end
		if best then
			return best
		end
	end
	return Position()
end

-- Those who run the server stand where they want to.
function Player:getClosestFreePosition(position, reach, must_get_there)
	if self:getGroup():getAccess() and self:getAccountType() == ACCOUNT_TYPE_GOD then
		return position
	end
	return Creature.getClosestFreePosition(self, position, reach, must_get_there)
end

---------------------------------------------------------------------- places

local steps = {
	[DIRECTION_NORTH] = { 0, -1 }, [DIRECTION_EAST] = { 1, 0 },
	[DIRECTION_SOUTH] = { 0, 1 }, [DIRECTION_WEST] = { -1, 0 },
	[DIRECTION_SOUTHWEST] = { -1, 1 }, [DIRECTION_SOUTHEAST] = { 1, 1 },
	[DIRECTION_NORTHWEST] = { -1, -1 }, [DIRECTION_NORTHEAST] = { 1, -1 },
}

NORTH, EAST, SOUTH, WEST = DIRECTION_NORTH, DIRECTION_EAST, DIRECTION_SOUTH, DIRECTION_WEST

-- Moves the position itself.
function Position:getNextPosition(direction, count)
	local step = steps[direction]
	if step then
		self.x, self.y = self.x + step[1] * (count or 1), self.y + step[2] * (count or 1)
	end
end

function Position:compare(other)
	return self.x == other.x and self.y == other.y and self.z == other.z
end

local function between(value, one, other)
	return value >= math.min(one, other) and value <= math.max(one, other)
end

function Position:isInRange(from, to)
	return between(self.x, from.x, to.x) and between(self.y, from.y, to.y) and between(self.z, from.z, to.z)
end

function Position:transformItem(from, to, effect)
	local tile = Tile(self)
	local item = tile and tile:getItemById(from)
	if item then
		item:transform(to)
		if effect then
			self:sendMagicEffect(effect)
		end
	end
end

function Position:createItem(id, effect)
	local tile = Tile(self)
	if tile and not tile:getItemById(id) then
		Game.createItem(id, 1, self)
		if effect then
			self:sendMagicEffect(effect)
		end
	end
end

function Position:removeItem(id, effect)
	local tile = Tile(self)
	local item = tile and tile:getItemById(id)
	if item then
		item:remove(1)
		if effect then
			self:sendMagicEffect(effect)
		end
	end
end

function Position:hasItem(id)
	local tile = Tile(self)
	return tile ~= nil and tile:getItemById(id) ~= nil
end

-- Everyone and everything that can move goes to another tile. What was spilled
-- stays behind or, if asked, is gone.
local function move_all(from, to, clean)
	local tile = Tile(from)
	if from == to or not tile or not Tile(to) then
		return false
	end
	for index = tile:getThingCount() - 1, 0, -1 do
		local thing = tile:getThing(index)
		if thing and thing:isCreature() then
			thing:teleportTo(to)
		elseif thing and clean and thing:getFluidType() ~= 0 then
			thing:remove()
		elseif thing and thing:getType():isMovable() then
			thing:moveTo(to)
		end
	end
	return true
end

function Position:relocateTo(to)
	return move_all(self, to, false)
end

function Tile:relocateTo(to)
	return move_all(self:getPosition(), to, true)
end

local walls = {
	CONST_PROP_BLOCKPATH, CONST_PROP_IMMOVABLEBLOCKPATH, CONST_PROP_IMMOVABLENOFIELDBLOCKPATH, CONST_PROP_NOFIELDBLOCKPATH,
}

-- Each option, when true, is one more thing that must not be there: a
-- protected place, somebody, a way to another floor, what is in the way, and
-- what does not move.
function Tile:isWalkable(protected, somebody, floors, in_the_way, fixed)
	if not self:getGround() or self:hasProperty(CONST_PROP_BLOCKSOLID) or self:hasProperty(CONST_PROP_BLOCKPROJECTILE)
		or self:hasProperty(CONST_PROP_IMMOVABLEBLOCKSOLID) then
		return false
	end
	if protected and (self:getHouse() or self:hasFlag(TILESTATE_PROTECTIONZONE)) then
		return false
	end
	if somebody and self:getTopCreature() or floors and self:hasFlag(TILESTATE_FLOORCHANGE) then
		return false
	end
	if in_the_way then
		for _, property in ipairs(walls) do
			if self:hasProperty(property) then
				return false
			end
		end
		local top = self:getTopTopItem()
		if top and top:hasProperty(CONST_PROP_BLOCKPATH) then
			return false
		end
	end
	for _, item in ipairs(fixed and self:getItems() or {}) do
		local kind = item:getType()
		if kind:getType() ~= ITEM_TYPE_MAGICFIELD and not kind:isMovable()
			and (item:hasProperty(CONST_PROP_BLOCKSOLID) or item:hasProperty(CONST_PROP_BLOCKPROJECTILE)) then
			return false
		end
	end
	return true
end

local water = {}
for _, id in ipairs({ 629, 630, 631, 632, 633, 634, 4809, 4810, 4811, 4812, 4813, 4814 }) do
	water[id] = true
end

-- Who swims cannot become invisible nor take the looks of something else
-- (manual, 5.3.7).
function isSwimming(creature)
	local tile = creature and Tile(creature:getPosition())
	local ground = tile and tile:getGround()
	return ground ~= nil and water[ground:getId()] == true
end

------------------------------------------------------------------- the world

local kept = {} -- until the server stops

function Game.getStorageValue(key)
	return kept[key] or -1
end

function Game.setStorageValue(key, value)
	if key == nil then
		error("Game.setStorageValue needs a key", 2)
	end
	kept[key] = value ~= -1 and value or nil
end

function Game.broadcastMessage(message, kind, sound)
	for _, player in ipairs(Game.getPlayers()) do
		player:sendTextMessage(kind or MESSAGE_GAME_HIGHLIGHT, message)
		if sound then
			player:sendSingleSoundEffect(sound, false)
		end
	end
end

function getTibiaTimerDayOrNight()
	return kinetix.environment.world.is_night() and "night" or "day"
end

------------------------------------------------------------- tables and text

function table.find(list, value)
	for key, known in pairs(list) do
		if known == value then
			return key
		end
	end
	return nil
end

function table.contains(list, value)
	return table.find(list, value) ~= nil
end

function table.empty(list)
	return next(list) == nil
end

function table.count(list, value)
	local count = 0
	for _, known in pairs(list) do
		if known == value then
			count = count + 1
		end
	end
	return count
end

function table.copy(list)
	local copy = {}
	for key, value in pairs(list) do
		copy[key] = type(value) == "table" and table.copy(value) or value
	end
	return copy
end

function string.split(text, mark)
	local pieces = {}
	for piece in text:gmatch("([^" .. mark .. "]+)") do
		pieces[#pieces + 1] = piece
	end
	return pieces
end

function string.trim(text)
	return text:match("^%s*(.*%S)") or ""
end

function string.titleCase(text)
	return (text:gsub("(%a)([%w_']*)", function(first, rest)
		return first:upper() .. rest:lower()
	end))
end

-- An amount with a comma at each thousand.
function FormatNumber(number)
	local minus, whole, rest = tostring(number):match("(%-?)(%d+)(%.?%d*)")
	whole = whole:reverse():gsub("(%d%d%d)", "%1,"):reverse():gsub("^,", "")
	return minus .. whole .. rest
end
