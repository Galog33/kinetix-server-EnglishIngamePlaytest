-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The ways of The Order of the Lion: the boats of Bounac, its lift and its
-- stairs. The skirmish is in `../fights/order_of_the_lion.lua`.
local passages = include("quests/passages")

local at = world.position
local LEAST_LEVEL = 250

local function sail(action, to, level)
	on.use({
		action_id = action,
		run = function(use)
			if use.player:level() < (level or 0) then
				world.effect(use.item:position(), "poff")
				return use.player:refuse(("You need at least level %d."):format(level))
			end
			world.effect(use.item:position(), "water splash")
			use.player:teleport(to)
			world.effect(to, "water splash")
		end,
	})
end

sail(59602, at(32423, 32448, 7), LEAST_LEVEL)
sail(59603, at(33183, 31756, 7))

-- The lift takes who stands on it.
local LIFT, ABOVE = at(32371, 32496, 7), at(32374, 32497, 3)

on.use({
	action_id = 59604,
	run = function(use)
		if use.player:position() == LIFT then
			use.player:teleport(ABOVE)
			world.effect(ABOVE, "poff")
		else
			world.effect(LIFT, "poff")
		end
	end,
})
passages.open({ action_id = 59605, to = at(32371, 32497, 7), effect = "poff" })

passages.open({ position = at(32475, 32498, 7), to = at(32475, 32496, 6) })
passages.open({ position = at(32475, 32497, 6), to = at(32475, 32499, 7) })
