-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The cellar of Armenius, where he sometimes takes who knows what he is.
local armenius = {}

armenius.KIND = "Armenius (Creature)"
armenius.CELLAR = world.region({ areas = { { 32855, 31320, 32862, 31327, 8 } } })
armenius.OUT = world.position(32864, 31324, 7)
local ARRIVES, WAITS = world.position(32857, 31322, 8), world.position(32859, 31325, 8)
local ONE_IN = 100 -- ASSUMED(15.40): players say "very rarely"

-- Takes the player there, if they are among the few; `sure` skips the draw.
function armenius.fetch(player, sure)
	if not sure and math.random(ONE_IN) > 1 then
		return false
	end
	if #armenius.CELLAR:players() > 0 then
		return false
	end
	if #armenius.CELLAR:monsters("Armenius") == 0 then
		world.monster(armenius.KIND, WAITS)
	end
	player:teleport(ARRIVES)
	world.effect(ARRIVES, "teleport")
	player:achieve("His True Face")
	return true
end

return armenius
