-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A spiked squelcher may open the mysterious ornate chest at Telas' house.
local quests = include("tools/quests")

local SQUELCHER, CHEST, GOLEM_WRENCH = 7452, 19068, 16251
local FIREWORKS, SMOKE = 199, 242
-- ASSUMED(15.40): the chance, from Canary.
local OPENS = 10

quests.want("weapon", {
	position = world.position(33276, 31797, 6),
	run = function(use, chest, tile)
		if use.item:type() ~= SQUELCHER or not chest or chest:type() ~= CHEST then
			return false
		elseif not use.item:remove(1) then
			return false
		end
		if math.random(100) <= OPENS then
			use.player:hand(GOLEM_WRENCH)
			world.effect(tile.position, FIREWORKS)
			-- ASSUMED(15.40): "grench" of Canary is a slip for the wrench.
			use.player:say("Success! Within the chest, you discover the fabled golem wrench.")
		else
			world.effect(tile.position, SMOKE)
			use.player:say("The spiked squelcher vanishes into the chest's abyss.")
		end
	end,
})
