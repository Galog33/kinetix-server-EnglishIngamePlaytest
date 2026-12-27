-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Claw of 'The Noxious Spawn': cures poison, and sometimes curses.
local CLAW, TIRED, CURSED = 9392, 9394, 9395
local FINGER = 9

on.use({
	type = CLAW,
	run = function(use)
		local player = use.player
		if player:worn(FINGER) ~= use.item then
			return false
		elseif math.random(100) > 5 then
			if use.item:become(TIRED) then
				player:cure("poison")
				world.effect(player:position(), "green magic")
			end
		elseif use.item:become(CURSED) then
			player:sicken({ ill = "curse", total = { 800, 1200 }, first = 1, every = 4 })
			player:message("You are cursed by The Noxious Spawn!")
			world.effect(player:position(), "red magic")
			player:achieve("Cursed!")
		end
	end,
})
