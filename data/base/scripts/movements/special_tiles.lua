local increasing = { [419] = 420, [431] = 430, [452] = 453, [563] = 564, [549] = 562, [10145] = 10146 }
local decreasing = { [420] = 419, [430] = 431, [453] = 452, [564] = 563, [562] = 549, [10146] = 10145 }

local function isBesideDepot(position)
	for _, direction in ipairs(DIRECTIONS_TABLE) do
		local beside = Position(position)
		beside:getNextPosition(direction)
		local tile = Tile(beside)
		if tile and tile:getItemByType(ITEM_TYPE_DEPOT) then
			return true
		end
	end
	return false
end

local function tellDepot(player)
	if not isBesideDepot(player:getPosition()) then
		return
	end

	-- a stack counts all its units, but uses one slot; what is inside containers counts too
	local items, slots, limit = player:getDepotUse()
	local stashed = player:getStashCount()
	local depot = string.format("Your depot contains %d item%s using %d out of %d available slots.", items, items ~= 1 and "s" or "", slots, limit)
	local stash = string.format("Your stash contains %d item%s.", stashed, stashed ~= 1 and "s" or "")
	player:sendTextMessage(MESSAGE_STATUS, depot .. " " .. stash)
	player:addAchievementProgress("Safely Stored Away", 1000)
end

local tile = MoveEvent()

function tile.onStepIn(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	if not increasing[item.itemid] then
		return true
	end

	item:transform(increasing[item.itemid])

	if item.actionid >= 1000 then
		if player:getLevel() < item.actionid - 1000 then
			player:teleportTo(fromPosition, false)
			position:sendMagicEffect(CONST_ME_MAGIC_BLUE)
			player:sendTextMessage(MESSAGE_LOOK, "The tile seems to be protected against unwanted intruders.")
		end
		return true
	end

	if Tile(position):hasFlag(TILESTATE_PROTECTIONZONE) then
		tellDepot(player)
		return true
	end

	if item.actionid ~= 0 and player:getStorageValue(item.actionid) <= 0 then
		player:teleportTo(fromPosition, false)
		position:sendMagicEffect(CONST_ME_MAGIC_BLUE)
		player:sendTextMessage(MESSAGE_EVENT_ADVANCE, "The tile seems to be protected against unwanted intruders.")
		return true
	end
	return true
end

for index, value in pairs(increasing) do
	tile:id(index)
end

tile:type("stepin")
tile:register()

tile = MoveEvent()

function tile.onStepOut(creature, item, position, fromPosition)
	local player = creature:getPlayer()
	if not player then
		return true
	end

	if not decreasing[item.itemid] then
		return true
	end

	item:transform(decreasing[item.itemid])
	return true
end

for index, value in pairs(decreasing) do
	tile:id(index)
end

tile:type("stepout")
tile:register()
