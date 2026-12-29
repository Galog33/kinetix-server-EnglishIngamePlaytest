-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What a new level gives.
local SEASONED = 50
local READY = 8 -- to leave the island of the beginners
local DAWNPORT = 2 -- a town that tells of it by itself: world/dawnport.lua
local SAVES_AFTER = 1000 -- milliseconds

local saving = {} -- by the number of the character

on.advance(function(event)
	local player = event.player
	if event.skill ~= "level" then
		return
	end
	player:heal(player:max_health())
	player:fill_mana(player:max_mana())
	if event.from < READY and event.to >= READY and player:vocation() == 0 and player:town() ~= DAWNPORT then
		player:message("Congratulations! You are ready to leave this island and choose a vocation now. Go see the Oracle over the academy in Rookgaard before you advance to level 10!")
	end
	if event.to >= SEASONED then
		player:achieve("Seasoned Adventurer")
	end

	-- Several levels at once are saved together.
	local character = player:character()
	if not saving[character] then
		saving[character] = true
		after(SAVES_AFTER, function()
			saving[character] = nil
			if player:exists() then
				player:save()
			end
		end)
	end
end)
