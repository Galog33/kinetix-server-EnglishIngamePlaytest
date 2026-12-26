-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Secret Service, mission 6 of the TBI: an amazon breaks a cask of beer in
-- front of witnesses.
local quests = include("tools/quests")

local AMAZON = 137 -- what the disguise looks like
local MISSION = "U8_1.SecretService.TBIMission06"

quests.want("crowbar", {
	action_id = 12566,
	run = function(use)
		local player = use.player
		if player:quest(MISSION) ~= 1 or player:look() ~= AMAZON then
			return false
		end
		player:set_quest(MISSION, 2)
		local witness = world.position(32204, 31157, 8)
		world.monster("Barbarian Skullhunter", witness)
		player:say("Nooooo! What have you done??", witness)
		world.monster("Barbarian Skullhunter", witness:offset(0, -1))
	end,
})
