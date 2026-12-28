-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Tibia Tales, The Ultimate Booze: a bottle filled with special beer.
local QUEST = "U8_1.TibiaTales.UltimateBoozeQuest"
local BOTTLE, FILLED, CASK = 138, 136, 5538

on.use({
	type = BOTTLE,
	run = function(use)
		local player, cask = use.player, use.target
		if not cask or not cask:is_item() or cask:type() ~= CASK or not use.item:become(FILLED) then
			return false
		end
		if player:quest(QUEST) == 1 then
			player:set_quest(QUEST, 2)
		end
		player:say("GULP, GULP, GULP", use.at)
		world.effect(use.at, "yellow sound")
	end,
})
