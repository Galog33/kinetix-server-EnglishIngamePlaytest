-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The time to face a boss again, and what the rooms of bosses in
-- `boss_rooms.lua` tell the scripts of Canary.
local kinetix, parts = ...
local classes = parts.classes

--------------------------------------------------------------- time to come back

Game.getTimeInWords = kinetix.in_words

-- How long a boss makes wait, with what the events of today change.
function Game.getBossCooldownTime(seconds)
	return math.floor(seconds * Game.getEventBonus("boss_wait") / 100)
end

local function wait_key(boss)
	local kind = MonsterType(boss)
	if not kind then
		error("there is no boss '" .. tostring(boss) .. "'", 3)
	end
	-- Those that the client gives no number to would all share one wait.
	local number = kind:raceId()
	return "boss.cooldown." .. (number > 0 and number or kind:getName():lower())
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

---------------------------------------------------------------------- the rooms

function kinetix.hooks.boss_times()
	return configManager.getNumber(configKeys.BOSS_DEFAULT_TIME_TO_FIGHT_AGAIN),
		configManager.getNumber(configKeys.BOSS_DEFAULT_TIME_TO_DEFEAT)
end

local fights = {} -- by the name of the boss, in small letters

-- For the fights that are not rewritten yet: run(boss, players, level, zone),
-- with everyone in the room of this boss.
function Game.onBossFight(name, run)
	fights[name:lower()] = run
end

function kinetix.hooks.boss_fight(_, fight, team)
	local run = fights[fight.name:lower()]
	if run then
		local players = {}
		for index, player in ipairs(team) do
			players[index] = classes.old(player)
		end
		run(classes.old(fight.boss), players, fight.level or 1, Zone("boss." .. fight.name:lower():gsub(" ", "-")))
	end
end
