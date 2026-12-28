-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- To Blind the Enemy: a hand mirror blows up the lens of the dwarves.
local places = include("quests/places")

local QUEST = "U8_1.ToBlindTheEnemy.Questline"
local MIRROR, LENS, BACK_AFTER = 3463, 132, 60
local place = world.position(32592, 31645, 2)

on.use({
	type = MIRROR,
	run = function(use)
		local player = use.player
		if use.at ~= place or player:quest(QUEST) ~= 1 or not places.find(LENS, place) or not use.item:remove(1) then
			return false
		end
		places.take(LENS, place)
		player:set_quest(QUEST, 2)
		world.effect(place, 182) -- a cloud of powder
		player:say("KABOOM !!", place, player)
		after(BACK_AFTER * 1000, function()
			places.put(LENS, place)
		end)
	end,
})
