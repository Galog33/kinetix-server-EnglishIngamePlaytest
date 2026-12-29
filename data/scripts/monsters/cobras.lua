-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The poison poured into the caldrons weakens the cobras for a while, as told
-- in items/mixing.lua. ASSUMED(15.40): by a quarter, as in Canary.
local WEAK_UNTIL, KEEPS = 30056, 0.75

on.born({
	monster = { "Cobra Assassin", "Cobra Scout", "Cobra Vizier" },
	run = function(cobra)
		if (world.storage(WEAK_UNTIL) or 0) >= time() then
			cobra:set_health(math.floor(cobra:max_health() * KEEPS))
			world.effect(cobra:position(), "green rings")
		end
	end,
})
