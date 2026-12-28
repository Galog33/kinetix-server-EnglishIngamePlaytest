-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Dreamer's Challenge. For now only the way that a fire bug opens; the rest is
-- still in data/global.
local places, quests = include("quests/places"), include("tools/quests")

local at = world.position
local ASHES, PORTAL, STAYS = 3134, 1949, 5 * 60 * 1000
local heap = at(32849, 32233, 9)
local sigil = {
	at(32848, 32230, 9), at(32849, 32230, 9), at(32847, 32231, 9), at(32848, 32231, 9),
	at(32849, 32231, 9), at(32850, 32231, 9), at(32848, 32232, 9), at(32849, 32232, 9),
}

quests.want("fire_bug", {
	position = heap,
	run = function()
		if not places.change(ASHES, PORTAL, heap) then
			return false
		end
		for _, spot in ipairs(sigil) do
			world.effect(spot, "yellow rings")
		end
		after(STAYS, function() places.change(PORTAL, ASHES, heap) end)
	end,
})

on.step_in({
	position = heap,
	run = function(step)
		if step.creature:is_player() and places.change(PORTAL, ASHES, heap) then
			step.creature:teleport(at(32857, 32234, 11))
			world.effect(step.creature:position(), "teleport")
		end
	end,
})
