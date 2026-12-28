-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A jump from the mountain down a waterfall, to the cave behind it.
local passages = include("quests/passages")
local at = world.position

local EAST, SOUTH = 1, 2

passages.open({ position = at(32966, 32626, 5), to = at(32968, 32626, 5), effect = "water splash" })

on.step_in({
	position = at(32968, 32630, 7),
	run = function(step)
		if step.creature:is_player() then
			world.effect(step.position, "water splash")
		end
	end,
})

passages.open({
	position = at(32968, 32629, 7),
	to = at(32968, 32631, 8),
	effect = false,
	passed = function(player)
		player:turn(SOUTH)
	end,
})

passages.open({
	position = at(32967, 32630, 8),
	to = at(32971, 32620, 8),
	effect = false,
	passed = function(player)
		player:turn(EAST)
	end,
})
