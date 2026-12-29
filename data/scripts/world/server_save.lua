-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The daily save of the server: warns the players, minute by minute, and then
-- cleans the map, closes or ends as told in settings.toml.
local MINUTE = 60 * 1000
local DRUM = 2777 -- sound

local function warn(minutes)
	if not setting("globalServerSaveNotifyMessage") then
		return
	end
	local text = ("Server is saving the game in %d minute%s. Please logout."):format(minutes, minutes == 1 and "" or "s")
	for _, player in ipairs(world.players()) do
		player:message(text, "highlight")
		world.sound(player:position(), DRUM, player)
	end
	log.info(text)
end

local function save()
	world.renew_daily_rewards()
	if setting("globalServerSaveCleanMap") then
		world.clean()
	end
	if setting("globalServerSaveClose") then
		world.set_gate("closed")
	end
	if setting("globalServerSaveShutdown") then
		world.shut_down()
	end
end

local function count_down(minutes)
	if minutes <= 0 then
		return save()
	end
	warn(minutes)
	after(MINUTE, count_down, minutes - 1)
end

on.daily("globalServerSaveTime", function()
	count_down(math.floor(setting("globalServerSaveNotifyDuration")))
end)
