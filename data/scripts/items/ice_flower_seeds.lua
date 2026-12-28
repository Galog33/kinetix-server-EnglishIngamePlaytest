-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Seeds of the ice flowers of the Thawing: a grown plant that gets one never
-- needs water again.
local pots = include("items/flower_pots")

on.use({
	type = 13844,
	run = function(use)
		local pot = use.target
		local into = pot and pot:is_item() and pots.everlasting[pot:type()]
		if not into then
			return false
		elseif use.item:remove(1) and pot:become(into) then
			world.effect(use.player:position(), "ice attack")
			use.player:achieve("Preservationist")
		end
	end,
})
