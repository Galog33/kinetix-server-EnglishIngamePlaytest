-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The time to face a boss again, as the rooms of bosses in
-- `boss_rooms.lua` and the scripts of Canary ask for it.
local kinetix = ...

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

---------------------------------------------------------------------- the rooms

function kinetix.hooks.boss_times()
	return configManager.getNumber(configKeys.BOSS_DEFAULT_TIME_TO_FIGHT_AGAIN),
		configManager.getNumber(configKeys.BOSS_DEFAULT_TIME_TO_DEFEAT)
end
