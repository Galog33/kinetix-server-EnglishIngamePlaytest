-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Tainted Soul: fresh star herb makes a talisman out of an antler.
local STAR_HERB, ANTLERS, TALISMAN = 3736, 10297, 22008

on.use({
	type = STAR_HERB,
	run = function(use)
		local antlers = use.target
		if not antlers or not antlers:is_item() or antlers:type() ~= ANTLERS or not use.item:remove(1) then
			return false
		end
		antlers:become(TALISMAN)
		use.player:message("You entwine the antler with fresh star herb.")
		world.effect(use.player:position(), "green magic")
	end,
})
