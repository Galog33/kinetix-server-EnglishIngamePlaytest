-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Primal Ordeal: what is kept of its bosses, and the wagons of Gnomprona.
-- The fights are in `../fights/primal_ordeal.lua` and `magma_bubble.lua`.
local hunts = include("quests/hunts")

local at = world.position
local BOSSES = "U12_90.PrimalOrdeal.Bosses."

hunts.each({
	monster = "Magma Bubble",
	run = function(player)
		if player:quest(BOSSES .. "MagmaBubbleKilled") < 1 then
			player:receive_outfits("Fire-Fighter", 0)
			player:message("Congratulations you received the Fire-Fighter Outfit.")
			player:set_quest(BOSSES .. "MagmaBubbleKilled", 1) -- opens the way to The Primal Menace
		end
	end,
})

hunts.each({
	monster = "The Primal Menace",
	run = function(player) player:set_quest(BOSSES .. "ThePrimalMenaceKilled", 1) end,
})

for _, wagon in ipairs({
	{ at(33543, 32912, 15), at(33637, 32841, 15) },
	{ at(33637, 32840, 15), at(33543, 32913, 15) },
	{ at(33546, 32911, 15), at(33765, 32909, 15) },
	{ at(33765, 32908, 15), at(33546, 32912, 15) },
	{ at(33549, 32912, 15), at(33563, 32862, 15) },
	{ at(33562, 32862, 15), at(33549, 32913, 15) },
	{ at(33571, 32868, 15), at(33592, 32909, 15) },
	{ at(33591, 32909, 15), at(33571, 32869, 15) },
	{ at(33597, 32914, 15), at(33662, 32976, 15) },
	{ at(33661, 32976, 15), at(33597, 32913, 15) },
}) do
	on.use({
		position = wagon[1],
		run = function(use)
			use.player:teleport(wagon[2])
			world.effect(wagon[2], "teleport")
		end,
	})
end
