-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What the scripts of the store and of each new day need. Where Canary asks its database, this keeps values of its own.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes

local boards = {}

---------------------------------------------------------------------- boosts

local function whole(number, most)
	return math.min(math.max(0, math.floor(tonumber(number) or 0)), most)
end

function Player:getXpBoostPercent()
	return (native.boosts(self))
end

function Player:getXpBoostTime()
	return (select(2, native.boosts(self)))
end

function Player:isXpBoostPaused()
	return (select(4, native.boosts(self)))
end

function Player:setXpBoostPercent(percent)
	native.set_store_boost(self, whole(percent, 65535), nil)
	return true
end

function Player:setXpBoostTime(seconds)
	native.set_store_boost(self, nil, whole(seconds, 65535))
	return true
end

function Tile:isRestingArea()
	return native.is_resting_area(classes.xyz(self:getPosition()))
end

-- When the last save should have been, whether the server was open or not.
local function last_save_time()
	local hour, minute = tostring(configManager.getString(configKeys.GLOBAL_SERVER_SAVE_TIME)):match("^(%d+):(%d+)")
	local now = os.time()
	local at = os.date("*t", now)
	at.hour, at.min, at.sec, at.isdst = tonumber(hour) or 6, tonumber(minute) or 0, 0, nil
	local when = os.time(at)
	if when > now then
		at.day = at.day - 1
		when = os.time(at)
	end
	return when
end

---------------------------------------------------------------- the boss of the day

local BOSS_DAY = "boss-places.day"

-- After each server save the boss of the day may be fought again at once, and
-- one boss may leave its place for free (official manual, 3.6.16).
local function renew_bosses(player)
	local day = native.boosted_day()
	if native.data(player, BOSS_DAY) == day then
		return false
	end
	native.set_data(player, BOSS_DAY, day)
	native.renew_boss_places(player)
	player:kv():scoped("boss.cooldown"):remove(tostring(native.boosted()[2]))
	return true
end

local function next_bosses()
	native.set_server_save(last_save_time() % (24 * 60 * 60))
	native.choose_boosted()
	for _, player in ipairs(Game.getPlayers()) do
		if renew_bosses(player) then
			player:sendBosstiaryCooldownTimer()
		end
	end
end

local function next_day()
	next_bosses()
	native.renew_reward_day()
end

------------------------------------------------------------------- the store

function Player:getTibiaCoins()
	return (native.coins(self))
end

function Player:getTransferableCoins()
	return (select(2, native.coins(self)))
end

function Player:getReservedCoins()
	return (select(3, native.coins(self)))
end

function Player:setSex(sex)
	native.set_sex(self, sex == PLAYERSEX_MALE)
	return true
end

-- Only its owner may put it up in a house.
function Item:setOwner(owner)
	local number = type(owner) == "number" and owner or native.creature(owner, "character")
	return native.set_attribute(self, "owner", number)
end

-- The changes to a container are always told together.
local BatchUpdate, batch_meta
BatchUpdate, batch_meta = classes.make("BatchUpdate", nil, function()
	return setmetatable({}, batch_meta)
end)
batch_meta.has_objects = true
function BatchUpdate:add()
	return true
end
function BatchUpdate:delete()
	return true
end

-- What the soulpit may ask for.
function Game.getSoulCoreItems()
	local list = {}
	for index, id in ipairs(native.types_ending(" soul core")) do
		list[index] = ItemType(id)
	end
	return list
end

-- A boss adds to its totals in the characters of Canary, and another leaves
-- there the best somebody did. Here they are kept with the player.
local ADDS = "^UPDATE `players` SET `([%w_]+)` = `%1` %+ (%d+) WHERE `id` = (%d+)$"
local RAISES = "^UPDATE `players` SET `([%w_]+)` = GREATEST%(`%1`, (%d+)%) WHERE `id` = (%d+)$"

function db.asyncQuery(text)
	text = tostring(text)
	local column, amount, guid = text:match(ADDS)
	local adds = column ~= nil
	if not adds then
		column, amount, guid = text:match(RAISES)
	end
	local player = column and Player(tonumber(guid))
	if not player then
		error("db.asyncQuery does not exist in Kinetix yet", 2)
	end
	local name = "totals." .. column
	local before = native.data(player, name) or 0
	amount = tonumber(amount)
	return native.set_data(player, name, adds and before + amount or math.max(before, amount))
end

------------------------------------------------------------------- the client

-- Nothing here talks to a client apart from what the official one knows.
local function official_only()
	function Player.sendExtendedOpcode()
		return false
	end
	function Player.isUsingOTCR()
		return false
	end
	classes.own(Player.sendExtendedOpcode)
	classes.own(Player.isUsingOTCR)
	-- The server knows what loyalty gives and tells it to who comes in.
	function Player.initializeLoyaltySystem()
		return true
	end
	classes.own(Player.initializeLoyaltySystem)
end

function boards.after_library()
	official_only()
end

function boards.follow_server_save()
	native.set_server_save(last_save_time() % (24 * 60 * 60))
end

function boards.after_modules()
	local save = tostring(configManager.getString(configKeys.GLOBAL_SERVER_SAVE_TIME))
	local hour, minute = save:match("^(%d+):(%d+)")
	hour, minute = tonumber(hour) or 6, tonumber(minute) or 0
	-- Some seconds later, as the clock of the world may be a little behind.
	kinetix.daily(hour, minute, 5, next_day)
	kinetix.listen("startup", native.renew_reward_day, function() end)
end

function boards.arrive(player)
	renew_bosses(player)
end

return boards
