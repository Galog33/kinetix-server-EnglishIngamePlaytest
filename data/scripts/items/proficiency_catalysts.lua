-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What teaches a weapon how it is used: the experience each one gives.
local items = include("items")

local catalysts = { [51588] = 25000, [51589] = 100000, [54266] = 5000 }

on.use({
	type = items.types(catalysts),
	run = function(use)
		local player, target = use.player, use.target
		if not target or not target:is_item() then
			return false
		elseif not player:study_weapon(catalysts[use.item:type()], target:type()) then
			return player:refuse("This weapon has nothing more to learn.")
		end
		use.item:remove(1)
		world.effect(player:position(), "green magic")
	end,
})
