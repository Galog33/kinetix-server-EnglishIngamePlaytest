-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Gates of the Hive: whoever uses one goes to its other side.
local upright = { 13290, 13291, 13292, 13293, 13294 } -- crossed east and west
local lying = { 13278, 13279, 13280, 13281, 13282, 13283 } -- north and south

local function gate(types, axis)
	on.use({
		type = types,
		run = function(use)
			local player, at = use.player, use.item:position()
			local from = player:position()[axis] - at[axis]
			if from == 0 then
				return false
			end
			local step = from > 0 and -1 or 1
			local beyond = at:offset(axis == "x" and step or 0, axis == "y" and step or 0)
			if not player:teleport(beyond) then
				return player:refuse("Sorry, not possible.")
			end
			world.effect(beyond, "teleport")
		end,
	})
end

gate(upright, "x")
gate(lying, "y")
