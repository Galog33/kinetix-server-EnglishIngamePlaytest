-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Sea of Light: the rare crystal at the end of the Lost Mines, the shrine it is
-- brought to and the mirror crystal of the collector.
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

local MISSION = "U8_54.SeaOfLight.Mission3"

on.use({
	type = RARE_CRYSTAL,
	run = function(use)
		local player = use.player
		if use.at ~= world.position(32011, 31709, 7) or player:quest(QUESTLINE) ~= 7 or not use.item:remove(1) then
			return false
		end
		player:set_quest(QUESTLINE, 8)
		player:set_quest(MISSION, player:quest(MISSION) + 1)
		player:teleport(world.position(32017, 31730, 8))
		world.effect(player:position(), "teleport")
	end,
})

local DEVICE, MIRROR_CRYSTAL, COLLECTOR = 9698, 9699, 9695

on.use({
	type = DEVICE,
	run = function(use)
		local player, corpse = use.player, use.target
		if not corpse or not corpse:is_item() or corpse:type() ~= COLLECTOR or player:quest(QUESTLINE) ~= 8 then
			return false
		elseif not use.item:become(MIRROR_CRYSTAL) then
			return
		end
		player:set_quest(QUESTLINE, 9)
		player:set_quest(MISSION, 3)
		player:say("You carefully put the mirror crystal into the astronomers's device.")
	end,
})
