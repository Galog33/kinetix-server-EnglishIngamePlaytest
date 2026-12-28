-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A Pirate's Tail: what the cheesy key gives and the short way to Rascacoon.
-- Not done: the raids of the pirats and what the island asks for. Until then
-- the level stands for the trust of its people.
local at = world.position

local CHEESY_KEY = 35508
-- By vocation, promoted or not.
local FAMILIARS = {
	"Bladespark", "Mossmasher", "Sandscourge", "Snowbash", "Bladespark", "Mossmasher", "Sandscourge", "Snowbash",
	"Moonhunter", "Moonhunter",
}

on.use({
	type = CHEESY_KEY,
	run = function(use)
		local player = use.player
		local familiar = FAMILIARS[player:vocation()]
		if not familiar then
			return false
		elseif player:has_familiar(familiar) then
			player:message(("You already have the %s familiar."):format(familiar))
		elseif use.item:remove() then
			player:give_familiar(familiar)
			player:message(("You obtained the %s familiar."):format(familiar))
		end
	end,
})

-- ASSUMED(15.40): the level, which is that of Canary.
local LEVEL = 200
for _, way in ipairs({
	{ at(32941, 32030, 7), at(33774, 31347, 7) },
	{ at(33774, 31348, 7), at(32941, 32031, 7) },
}) do
	on.use({
		position = way[1],
		run = function(use)
			if use.player:level() < LEVEL then
				use.player:message(("You need at least level %d to enter."):format(LEVEL))
				return
			end
			use.player:teleport(way[2])
			world.effect(way[2], "teleport")
		end,
	})
end
