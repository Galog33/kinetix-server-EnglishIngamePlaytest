-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What happens to items laid on something.

local OVENS = { 2535, 2537, 2539, 2541 }
local baked = { [3604] = 3600, [6276] = 6277 } -- dough into bread and cake

on.laid({
	type = OVENS,
	run = function(event)
		local into = baked[event.moved:type()]
		if into then
			event.moved:become(into)
			world.effect(event.position, "burning")
		end
	end,
})

local CANDLE, PLAIN_CAKE, DECORATED_CAKE = 2918, 6278, 6279

on.laid({
	type = PLAIN_CAKE,
	run = function(event)
		if event.moved:type() == CANDLE then
			event.moved:remove(1)
			event.item:become(DECORATED_CAKE)
			world.effect(event.position, "red magic")
		end
	end,
})

-- What is laid on the altar appears beside it.
local ALTAR, BESIDE = world.position(33148, 32864, 7), world.position(33147, 32864, 7)

on.laid({
	position = ALTAR,
	run = function(event)
		world.effect(ALTAR, "green magic")
		if event.moved:move_to(BESIDE) then
			world.effect(BESIDE, "green magic")
		end
	end,
})
