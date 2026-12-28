-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Bosses called by a lever: who may fight, the room, and the time to win, to
-- leave and to come back.
local kinetix, parts = ...
local native, classes = kinetix.native, parts.classes
local old, all = classes.old, classes.all

local levers = {}

--------------------------------------------------------------- time to come back

function Game.getTimeInWords(seconds)
	local words = {}
	for _, unit in ipairs({ { 86400, "day" }, { 3600, "hour" }, { 60, "minute" }, { 1, "second" } }) do
		local amount = math.floor(seconds / unit[1])
		seconds = seconds % unit[1]
		if amount > 0 then
			words[#words + 1] = ("%d %s%s"):format(amount, unit[2], amount > 1 and "s" or "")
		end
	end
	if #words == 0 then
		return "0 seconds"
	end
	local last = table.remove(words)
	return #words > 0 and table.concat(words, ", ") .. " and " .. last or last
end

-- How long a boss makes wait, with what the events of today change.
function Game.getBossCooldownTime(seconds)
	return math.floor(seconds * Game.getEventBonus("boss_wait") / 100)
end

local function wait_key(boss)
	local kind = MonsterType(boss)
	if not kind then
		error("there is no boss '" .. tostring(boss) .. "'", 3)
	end
	return "boss.cooldown." .. kind:raceId()
end

-- When a player may face a boss again.
function Player:getBossCooldown(boss)
	return self:kv():get(wait_key(boss)) or 0
end

function Player:setBossCooldown(boss, time)
	local now = os.time()
	if time > now then
		time = now + Game.getBossCooldownTime(time - now)
	end
	local done = self:kv():set(wait_key(boss), time)
	self:sendBosstiaryCooldownTimer()
	return done
end

function Player:canFightBoss(boss)
	return self:getBossCooldown(boss) <= os.time()
end

---------------------------------------------------------------------- teleport

-- Takes players from one place to another, unless `condition` refuses.
function SimpleTeleport(from, to, condition, quiet)
	local step = MoveEvent()
	function step.onStepIn(creature, item, position, came_from)
		local player = creature:getPlayer()
		if not player or condition and not condition(player, item, position, came_from) then
			return false
		end
		player:teleportTo(to)
		if not quiet then
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		end
		return true
	end
	step:position(from)
	step:register()
	return step
end

-------------------------------------------------------------------- the levers

local lever = {}
local by_name = {} -- by the name of the boss, in small letters
local called = {} -- the bosses in a fight: { lever, level, team }, by their number

-- BossLever({
--     boss = { name, position }, or `createFunction` in the place of `position`,
--     playerPositions = { { pos, teleport, effect }, ... },
--     specPos = { from, to }, -- the room
--     exit = position,
--     requiredLevel, minPlayers, timeToFightAgain, timeToDefeat, timeAfterKill,
--     monsters = { { name, pos, delay }, ... }, exitTeleporter, disabled,
--     disableCooldown, difficulty, encounter,
--     onUseExtra(player) -- may refuse with false, onStart(boss, players, level, zone)
-- }):position(where):register(), or :uid(number) or :aid(number)
BossLever = setmetatable({}, {
	__call = function(_, config)
		local boss = config.boss
		if type(boss) ~= "table" or type(boss.name) ~= "string" then
			error("a BossLever needs the name of its boss", 2)
		end
		return setmetatable({
			name = boss.name:lower(),
			bossPosition = boss.position,
			create = boss.createFunction,
			timeToFightAgain = config.timeToFightAgain or configManager.getNumber(configKeys.BOSS_DEFAULT_TIME_TO_FIGHT_AGAIN),
			timeToDefeat = config.timeToDefeat or configManager.getNumber(configKeys.BOSS_DEFAULT_TIME_TO_DEFEAT),
			timeAfterKill = config.timeAfterKill or 60,
			requiredLevel = config.requiredLevel or 0,
			minPlayers = config.minPlayers or 1,
			places = config.playerPositions,
			room = config.specPos,
			exit = config.exit,
			exitTeleporter = config.exitTeleporter,
			monsters = config.monsters or {},
			disabled = config.disabled,
			disableCooldown = config.disableCooldown,
			difficulty = config.difficulty,
			encounter = config.encounter,
			onUseExtra = config.onUseExtra,
			onStart = config.onStart,
		}, { __index = lever })
	end,
})

for _, mark in ipairs({ "position", "uid", "aid" }) do
	lever[mark] = function(self, value)
		self.mark = { mark, value }
		return self
	end
end

function lever:getZone()
	return Zone("boss." .. self.name:gsub(" ", "-"):gsub("%s+", ""))
end

function lever:register()
	for _, field in ipairs({ "places", "room", "exit", "mark" }) do
		if not self[field] then
			error(("the lever of '%s' lacks its %s"):format(self.name, field), 2)
		end
	end
	local zone = self:getZone()
	zone:addArea(self.room.from, self.room.to)
	zone:blockFamiliars()
	zone:setRemoveDestination(self.exit)

	local action = Action()
	action.onUse = function(player)
		return self:pull(player)
	end
	action[self.mark[1]](action, self.mark[2])
	action:register()
	if self.exitTeleporter then
		SimpleTeleport(self.exitTeleporter, self.exit)
	end
	by_name[self.name] = self
	return true
end

-- Who stands before it, in the order of the places, and the place of each.
function lever:players()
	local players, places = {}, {}
	for _, place in ipairs(self.places) do
		local tile = Tile(place.pos)
		for _, creature in ipairs(tile and tile:getCreatures() or {}) do
			if creature:isPlayer() then
				players[#players + 1], places[#places + 1] = creature, place
				break
			end
		end
	end
	return players, places
end

local function tell(player, text)
	player:sendTextMessage(MESSAGE_EVENT_ADVANCE, text)
end

local function is_staff(player)
	return player:getAccountType() >= ACCOUNT_TYPE_GAMEMASTER or player:getGroup():getId() >= GROUP_TYPE_GOD
end

function lever:has_level(leader, players)
	for _, player in ipairs(players) do
		if player:getLevel() < self.requiredLevel and not is_staff(player) then
			local text = ("All players need to be level %d or higher."):format(self.requiredLevel)
			tell(player, text)
			if player ~= leader then
				tell(leader, text)
			end
			return false
		end
	end
	return true
end

function lever:has_rested(leader, players)
	local rested, now = true, os.time()
	for _, player in ipairs(players) do
		local wait = not self.disableCooldown and not is_staff(player) and player:getBossCooldown(self.name) - now or 0
		if wait > 0 then
			rested = false
			local text = ("%s to face %s again!"):format(Game.getTimeInWords(wait), self.name)
			if player ~= leader then
				tell(leader, "A member in your team has to wait " .. text)
			end
			tell(player, "You have to wait " .. text)
			player:getPosition():sendMagicEffect(CONST_ME_POFF)
		end
	end
	return rested
end

function lever:may_enter(leader, players)
	if #players < self.minPlayers then
		for _, player in ipairs(players) do
			tell(player, ("You need %d qualified players for this challenge."):format(self.minPlayers))
			player:getPosition():sendMagicEffect(CONST_ME_POFF)
		end
		return false
	end
	return self:has_level(leader, players)
end

-- Nobody fights in it any more.
function lever:finish()
	if self.timeout then
		kinetix.cancel(self.timeout)
		self.timeout = nil
	end
	native.region_trial(self:getZone().number, nil, nil)
end

local function empty(self)
	self.timeout = nil
	self:finish()
	for number, fight in pairs(called) do
		if fight.lever == self then
			called[number] = nil
		end
	end
	self:getZone():removePlayers()
end

-- The boss, or whether there is something else to fight.
function lever:call_boss()
	if not self.create then
		if not self.bossPosition then
			return nil, true -- a script of the quest brings it
		end
		return Game.createMonster(self.name, self.bossPosition, true, true)
	end
	local made = self.create()
	local is_boss = type(made) == "userdata" and made:getName():lower() == self.name
	return is_boss and made or nil, made
end

function lever:begin(players, places, level)
	local zone = self:getZone()
	zone:removeMonsters()
	-- Whatever appears from now on follows the difficulty.
	if level then
		native.region_trial(zone.number, parts.difficulty.trial(level))
	end
	local boss, made = self:call_boss()
	if not boss and not made then
		return self:finish()
	end
	if boss then
		local team = {}
		for index, player in ipairs(players) do
			team[index] = player:getId()
		end
		called[boss:getId()] = { lever = self, level = level, team = team }
		if level == 0 then
			boss:setDropLoot(false)
			boss:setBosstiaryProgress(false)
		end
	end
	for _, monster in ipairs(self.monsters) do
		if monster.delay then
			addEvent(Game.createMonster, monster.delay, monster.name, monster.pos, true, true)
		else
			Game.createMonster(monster.name, monster.pos, true, true)
		end
	end
	local again = os.time() + self.timeToFightAgain
	for index, player in ipairs(players) do
		player:teleportTo(places[index].teleport)
		player:getPosition():sendMagicEffect(places[index].effect or CONST_ME_TELEPORT)
		player:setBossCooldown(self.name, again)
		if boss and level then
			-- ASSUMED(15.40): the words; the log only is said to tell the level.
			tell(player, ("The fight against %s starts on difficulty %d."):format(boss:getName(), level))
		end
	end
	if self.onStart and boss then
		self.onStart(boss, players, level or 1, zone)
	end
	if self.encounter then
		Game.startFight(self.encounter)
	end
	if self.timeout then
		kinetix.cancel(self.timeout)
	end
	self.timeout = kinetix.after(self.timeToDefeat * 1000, empty, self)
end

-- With a difficulty, the first time only opens the window.
function lever:pull(leader, level)
	local players, places = self:players()
	local takes_part = false
	for _, player in ipairs(players) do
		takes_part = takes_part or player == leader
	end
	if not takes_part then
		return false
	elseif self.disabled then
		tell(leader, "The boss is temporarily disabled.")
		return true
	elseif self:getZone():countPlayers(IgnoredByMonsters) > 0 then
		tell(leader, ("There's already someone fighting with %s."):format(MonsterType(self.name):getName()))
		return true
	elseif not self:may_enter(leader, players) then
		return true
	elseif self.difficulty and not level then
		parts.difficulty.ask(self, leader, players)
		return true
	elseif not self:has_rested(leader, players) then
		return true
	end
	for _, player in ipairs(players) do
		if self.onUseExtra and self.onUseExtra(player) == false then
			return true
		end
	end
	self:begin(players, places, level)
	return true
end

------------------------------------------------------------------- the victory

-- The level a boss was fought at. One that scripts of the staff brought has
-- none, and leaves what it does on the first.
function levers.level_of(who)
	local fight = called[native.creature(who, "number")]
	return fight and fight.level or parts.difficulty.knows(native.creature(who, "name")) and 1 or nil
end

function levers.fell(who)
	local number = native.creature(who, "number")
	local fight = called[number]
	if not fight then
		return
	end
	called[number] = nil
	local self, boss = fight.lever, old(who)
	local name, zone = boss:getName(), self:getZone()
	self:finish()
	if fight.level then
		local race = boss:getType():raceId()
		for _, member in ipairs(fight.team) do
			local player = Player(member)
			if player then
				parts.difficulty.won(player, name, race, fight.level)
			end
		end
	end
	if self.timeAfterKill > 0 then
		local title = name:lower():find("^the ") and name or "The " .. name
		zone:sendTextMessage(MESSAGE_EVENT_ADVANCE, ("%s has been defeated. You have %d seconds to leave the room."):format(
			title, self.timeAfterKill))
		self.timeout = kinetix.after(self.timeAfterKill * 1000, empty, self)
	end
	for _, player in ipairs(all(native.fighters(who))) do
		player:takeScreenshot(SCREENSHOT_TYPE_BOSSDEFEATED)
	end
end

return levers
