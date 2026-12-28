-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dark Trails: the murder of Quandon and the places the necrometer reveals.
local at = world.position
local QUEST = "U10_50.DarkTrails."

on.use({
	position = at(33574, 31952, 6),
	run = function(use)
		local player = use.player
		local step = player:quest(QUEST .. "Mission14")
		if step == 1 then
			player:message("Quandon has been murdered! You should report to Sholley about it!")
			player:set_quest(QUEST .. "Mission14", 2)
		elseif step >= 2 then
			player:message("This is empty!")
		else
			return false
		end
	end,
})

local NECROMETER = 21124
local HIDDEN_PASSAGE = at(33419, 32106, 10)

on.step_in({
	action_id = 25001,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		elseif player:quest(QUEST .. "Mission04") == 1 and player:quest(QUEST .. "Mission05") < 1 then
			player:message("A strange ritual has taken place here. Report about it to the Gloot Brothers.")
			player:set_quest(QUEST .. "Mission05", 1)
		elseif player:quest(QUEST .. "Mission10") >= 1 and player:carries(NECROMETER) > 0 then
			player:teleport(HIDDEN_PASSAGE)
			world.effect(HIDDEN_PASSAGE, "teleport")
			player:message("The necrometer reveals a hidden passage!")
		end
	end,
})
