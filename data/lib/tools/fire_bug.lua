-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Sets fire to webs, sugar cane and empty coal basins, if the bug feels like it.
local tools = include("tools/common")

local burns = { [2114] = 2113, [182] = 188, [183] = 189, [5465] = 5464 }

return function(use)
	local target = tools.item_of(use)
	local into = target and burns[target:type()]
	if not into then
		return false
	end
	if tools.strikes_fire(use) then
		world.effect(target:position(), into == 5464 and "fire area" or "burning")
		target:become(into)
		target:start_fading()
	end
end
