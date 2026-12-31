-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Stamina comes back while away: a minute for each three, and above 39 hours,
-- where it gives more experience, a minute for each six (tibia.com, manual
-- 5.1.4). A world without stamina keeps everyone where it changes nothing.
local STARTS_AFTER = 10 * 60 -- seconds
local COMMON, GREEN = 3 * 60, 6 * 60
local GREEN_FROM, FULL = 39 * 60, 42 * 60 -- minutes

on.login(function(player)
	if not setting("staminaSystem") then
		return player:set_stamina(GREEN_FROM)
	end
	local rested = player:time_away() - STARTS_AFTER
	if rested < COMMON then
		return
	end
	local stamina = player:stamina()
	local missing = math.max(0, GREEN_FROM - stamina)
	local gained = rested / COMMON
	if gained > missing then
		stamina = math.max(GREEN_FROM, stamina) + (rested - missing * COMMON) / GREEN
	else
		stamina = stamina + gained
	end
	player:set_stamina(math.floor(math.min(FULL, stamina)))
end)
