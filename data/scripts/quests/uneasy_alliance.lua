-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- An Uneasy Alliance: the renegade orc and the crystal ball.
local places, hunts = include("quests/places"), include("quests/hunts")

local ALLIANCE = "U8_54.AnUneasyAlliance."

hunts.advance({ monster = "Renegade Orc", quest = ALLIANCE .. "QuestDoor", from = 0, to = 1 })

local BALL, GLOWING, GLOWS = 10186, 10187, 10 -- seconds
local place = world.position(33155, 31297, 3)

on.use({
	position = place,
	run = function(use)
		if use.player:quest(ALLIANCE .. "Questline") ~= 3 or not places.change(BALL, GLOWING, place) then
			return
		end
		use.player:set_quest(ALLIANCE .. "Questline", 4)
		world.effect(place, "energy hit")
		after(GLOWS * 1000, function()
			places.change(GLOWING, BALL, place)
		end)
	end,
})
