-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Claw of 'The Noxious Spawn': cures poison, and sometimes curses. While it is
-- active it stabs who puts it on.
local ACTIVE = 9393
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

on.worn({
	type = ACTIVE,
	run = function(event)
		local player = event.player
		if event.slot ~= FINGER or world.tile(player:position()):is_protected() then
			return
		end
		player:wound({ from = 150, to = 200, effect = "blood" })
		player:message(math.random(2) == 1 and "It tightens around your wrist as you take it on."
			or "Ouch! The serpent claw stabbed you.")
	end,
})
