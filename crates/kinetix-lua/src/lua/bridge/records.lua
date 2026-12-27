-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What scripts of Canary wrote in its database and read back while the game
-- waited. Here it is kept with the values of the world and of each player,
-- which are saved along with everything else.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes

local records = {}

local function each(prefix, run)
	for _, name in ipairs(native.data_names(nil, prefix)) do
		run(native.data(nil, name), name:sub(#prefix + 1), name)
	end
end

--------------------------------------------- what others may ask of a player

-- Values that are asked even when the player is away: called with the player
-- and the new value as it changes, and again whenever the player arrives.
local noted = {}

function records.note(player, key, value)
	if noted[key] then
		noted[key](player, value)
	end
end

function records.arrive(player)
	for key, note in pairs(noted) do
		local value = player:getStorageValue(key)
		if value ~= -1 then
			note(player, value)
		end
	end
end

-- The highest value among the characters of an account.
local function of_account(player, key)
	return ("account.%d.storage.%d"):format(player:getAccountId(), key)
end

local function follow_account(key)
	noted[key] = function(player, value)
		local name = of_account(player, key)
		if value > (native.data(nil, name) or -1) then
			native.set_data(nil, name, value)
		end
	end
end

local function account_storage()
	-- Who has been in Dawnport may be told about Rookgaard.
	follow_account(Storage.Dawnport.Mainland)
	Player.getAccountStorage = function(player, key)
		if not noted[key] then
			error("Player.getAccountStorage of " .. tostring(key) .. " does not exist in Kinetix yet", 2)
		end
		return native.data(nil, of_account(player, key)) or false
	end
	classes.own(Player.getAccountStorage)
end

---------------------------------------------------- the memorial of outfits

local MEMORIAL = "memorial.%d."
local MEMORIAL_ITEMS = { 31518, 31519, 31520, 31521, 31522, 31523 }

local function follow_memorial(key)
	noted[key] = function(player, value)
		local known = value >= 1 and value <= 3
		native.set_data(nil, MEMORIAL:format(key) .. player:getGuid(), known and { name = player:getName(), part = value } or nil)
	end
end

-- Names of who has each part of an outfit: armor, helmet and boots.
local function write_owners(message, key)
	local owners = { {}, {}, {} }
	each(MEMORIAL:format(key), function(owner)
		table.insert(owners[owner.part], owner.name)
	end)
	for _, names in ipairs(owners) do
		table.sort(names)
		message:addU16(#names)
		for _, name in ipairs(names) do
			message:addString(name)
		end
	end
end

local function memorial()
	local golden, royal = Storage.Quest.U12_15.GoldenOutfits, Storage.OutfitQuest.RoyalCostumeOutfit
	follow_memorial(golden)
	follow_memorial(royal)
	local action = Action()
	function action.onUse(player)
		local message = NetworkMessage()
		message:addByte(0xB0)
		-- What each part costs, with those before it.
		for _, gold in ipairs({ 500000000, 750000000, 1000000000 }) do
			message:addU32(gold)
		end
		write_owners(message, golden)
		for _ = 1, 3 do
			message:addU16(30000) -- silver tokens
			message:addU16(25000) -- gold tokens
		end
		write_owners(message, royal)
		message:sendToPlayer(player)
		return true
	end
	action:id(unpack(MEMORIAL_ITEMS))
	action:register()
end

------------------------------------------------------------------ weddings

local WEDDING = "wedding.%d"

local function wedding(guid)
	return native.data(nil, WEDDING:format(tonumber(guid) or 0)) or {}
end

local function set_wedding(guid, field, value)
	local record, player = wedding(guid), Player(tonumber(guid))
	record[field] = value
	record.name = player and player:getName() or record.name
	-- Nothing is left to be known of who is free again.
	local is_free = (record.status or 0) == 0 and (record.spouse or -1) == -1
	native.set_data(nil, WEDDING:format(guid), not is_free and record or nil)
end

local function weddings()
	classes.replace("getPlayerMarriageStatus", function(guid) return wedding(guid).status or 0 end)
	classes.replace("getPlayerSpouse", function(guid) return wedding(guid).spouse or -1 end)
	classes.replace("setPlayerMarriageStatus", function(guid, value) set_wedding(guid, "status", value) end)
	classes.replace("setPlayerSpouse", function(guid, value) set_wedding(guid, "spouse", value) end)
	-- Both have to be in the game for a proposal, or have made one before.
	classes.replace("getPlayerGUIDByName", function(name)
		local player = Player(name)
		if player then
			return player:getGuid()
		end
		local found = 0
		each("wedding.", function(record, guid)
			if record.name and record.name:lower() == tostring(name):lower() then
				found = tonumber(guid)
			end
		end)
		return found
	end)
	classes.replace("getPlayerNameById", function(guid)
		local player = Player(tonumber(guid))
		return player and player:getName() or wedding(guid).name or "someone"
	end)
end

----------------------------------------------------------- the others in it

-- How long until a time, in words.
function getFormattedTimeRemaining(time)
	local left = math.max(0, time - os.time())
	local function some(amount, unit)
		return amount > 0 and ("%d %s%s"):format(amount, unit, amount == 1 and "" or "s") or nil
	end
	local days, hours, minutes = math.floor(left / 86400), math.floor(left % 86400 / 3600), math.floor(left % 3600 / 60)
	if days > 1 then
		return some(days, "day")
	end
	local words = {}
	words[#words + 1] = some(days, "day")
	words[#words + 1] = some(hours, "hour")
	words[#words + 1] = some(minutes, "minute")
	return #words > 0 and table.concat(words, " and ") or "less than 1 minute"
end

-- The engine knows what each level learns.
function Player:getGrindingXpBoost()
	return native.head_start(self)
end

function Player:removeIconBakragore()
	self:removeCondition(CONDITION_BAKRAGORE)
	return true
end

-- What events add is of the whole world, not of each player.
function Player:getBaseXpGain()
	return rawget(_G, "SCHEDULE_EXP_RATE") or 100
end

function Player:setBaseXpGain()
	return true
end

-- During its party, the anniversary changes what everyone learns.
local function anniversary(Event)
	for _, name in ipairs({ "startParty", "stopParty" }) do
		local run = Event[name]
		Event[name] = function(...)
			local answer = run(...)
			native.set_event_experience(math.max(0, SCHEDULE_EXP_RATE or 100))
			return answer
		end
	end
end

-- Whoever sees a part of the map change is told so as it happens.
function Player:sendCreatureAppear()
	return true
end

-- Every place where a monster of the bestiary is born, a few at a time: all of
-- them at once would take tens of megabytes.
local function births()
	local done, some, index = 0, {}, 0
	return function()
		index = index + 1
		if index > #some then
			some, index = native.birthplaces(done, 1000), 1
			done = done + #some
		end
		return some[index]
	end
end

function Game.getMonsterSpawns()
	local list = {}
	for birth in births() do
		list[#list + 1] = birth
	end
	return list
end

-- The map of the Cyclopedia asks whether each monster has one or more places in
-- a part of the world, and how often it returns: two of them are enough.
local function parts_of_map(Map)
	local count = Map.getSubareaCreatures
	local function few()
		local list, known = {}, {}
		for birth in births() do
			local part = Map.subareaAt({ x = birth[2], y = birth[3] })
			if part then
				local key = part .. ":" .. birth[1]
				local places = known[key]
				if not places then
					known[key] = { birth }
					list[#list + 1] = birth
				elseif not places[2] then
					places[2] = birth
					list[#list + 1] = birth
				else
					places[2][5] = math.min(places[2][5], birth[5])
				end
			end
		end
		return list
	end
	Map.getSubareaCreatures = function()
		local all = Game.getMonsterSpawns
		Game.getMonsterSpawns = few
		local done, creatures = pcall(count)
		Game.getMonsterSpawns = all
		return done and creatures or error(creatures, 0)
	end
end

-- Areas as `{ x, y, z, width, height, improved }`.
function Game.setRespawnAreas(areas)
	local corners, sizes, hastened = {}, {}, {}
	for index, area in ipairs(areas) do
		corners[index], sizes[index], hastened[index] = { area[1], area[2], area[3] }, { area[4], area[5] }, area[6] == true
	end
	return native.hasten_births(corners, sizes, hastened)
end

function records.after_library()
	weddings()
	Player.getFinalLowLevelBonus = Player.getGrindingXpBoost
	classes.own(Player.getFinalLowLevelBonus)
end

function records.after_scripts()
	if rawget(_G, "TibiaAnniversary") and TibiaAnniversary.startParty then
		anniversary(TibiaAnniversary)
	end
	if rawget(_G, "CyclopediaMap") and CyclopediaMap.getSubareaCreatures then
		parts_of_map(CyclopediaMap)
	end
	-- A folder of scripts may come without the quests.
	if rawget(_G, "Storage") and Storage.Dawnport and Storage.OutfitQuest then
		account_storage()
		memorial()
	end
end

return records
