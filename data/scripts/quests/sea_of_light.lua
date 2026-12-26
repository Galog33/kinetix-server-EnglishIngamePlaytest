-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Sea of Light: the rare crystal at the end of the Lost Mines.
local quests = include("tools/quests")

local POFF, RARE_CRYSTAL = 3, 9697
-- ASSUMED(15.40): the chance, from Canary.
local FINDS = 30
local QUESTLINE = "U8_54.SeaOfLight.Questline"

quests.want("pick", {
	position = world.position(33031, 31758, 8),
	run = function(use)
		local player = use.player
		if player:quest(QUESTLINE) ~= 4 then
			return false
		elseif math.random(100) > FINDS then
			world.effect(player:position(), POFF)
			return
		end
		player:hand(RARE_CRYSTAL)
		player:set_quest(QUESTLINE, 5)
		player:say("*crush*")
	end,
})
