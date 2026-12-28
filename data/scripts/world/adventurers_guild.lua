-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The magic doors of the Adventurers' Guild: one is on its island, the other
-- in Thais, and who came through the first may go back through the second.
local at = world.position

local CAME = "U9_80.AdventurersGuild.MagicDoor"
local ISLAND, THAIS = at(32199, 32311, 7), at(32294, 32293, 7)
local BEFORE_ISLAND = at(32199, 32309, 7)
local INSIDE, OUTSIDE = at(32292, 32293, 7), at(32297, 32293, 7)

local function go(player, to)
	world.effect(player:position(), "teleport")
	if player:teleport(to) then
		world.effect(to, "teleport")
	end
end

on.use({
	position = ISLAND,
	run = function(use)
		if use.item:is_movable() then
			return false
		end
		use.player:set_quest(CAME, 1)
		go(use.player, INSIDE)
	end,
})

on.use({
	position = THAIS,
	run = function(use)
		local player = use.player
		if use.item:is_movable() then
			return false
		elseif player:quest(CAME) == 1 then
			player:forget_quest(CAME)
			go(player, BEFORE_ISLAND)
		else
			go(player, player:position().x < THAIS.x and OUTSIDE or INSIDE)
		end
	end,
})
