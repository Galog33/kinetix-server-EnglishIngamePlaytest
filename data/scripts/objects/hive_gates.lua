-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Gates of the Hive that are closed. Who smells of its pheromone goes through
-- those within the towers, and everyone may leave. Those of the towers open
-- with the stages of the war against it.
local hive = include("quests/hive")
local at = world.position

local upright = { 13290, 13291, 13292, 13293, 13294 } -- crossed east and west
local lying = { 13278, 13279, 13280, 13281, 13282, 13283 } -- north and south

-- By the number on the floor of each: which side one gets into, 1 for greater
-- numbers east or south of it, and whether it is one of a tower.
local ways = {}
local function way(x0, y0, x1, y1, z, into, tower)
	for _, place in ipairs(world.between(at(x0, y0, z), at(x1, y1, z))) do
		ways[("%d,%d,%d"):format(place.x, place.y, z)] = { into = into, tower = tower }
	end
end
way(33495, 31197, 33495, 31199, 1, -1)
way(33598, 31227, 33598, 31229, 1, 1)
way(33491, 31192, 33491, 31194, 2, -1)
way(33577, 31220, 33577, 31222, 2, -1)
way(33492, 31198, 33492, 31200, 3, -1)
way(33563, 31225, 33565, 31225, 3, -1)
way(33492, 31200, 33492, 31202, 4, -1)
way(33582, 31220, 33584, 31220, 4, -1)
way(33534, 31204, 33534, 31206, 5, 1)
way(33599, 31226, 33599, 31228, 5, 1)
way(33513, 31183, 33515, 31183, 6, -1)
way(33562, 31228, 33564, 31228, 6, -1)
way(33484, 31204, 33484, 31206, 7, -1)
way(33588, 31238, 33590, 31238, 7, 1)
way(33505, 31209, 33507, 31209, 8, 1)
way(33539, 31198, 33539, 31200, 8, 1)

way(33557, 31224, 33557, 31227, 7, 1, true)
way(33566, 31242, 33569, 31242, 7, -1, true)
way(33529, 31230, 33533, 31230, 7, -1, true)

local function gate(types, axis)
	on.use({
		type = types,
		run = function(use)
			local player, here = use.player, use.item:position()
			local from = player:position()[axis] - here[axis]
			if from == 0 then
				return false
			end
			local step = from > 0 and -1 or 1
			local rule = ways[("%d,%d,%d"):format(here.x, here.y, here.z)]
			-- ASSUMED(15.40): the words.
			if rule and rule.into == step then
				if rule.tower then
					return player:refuse("This gate is closed.")
				elseif not hive.smells_of_it(player) then
					return player:refuse("The gate does not react to you. You need the pheromone of the hive.")
				end
			end
			local beyond = here:offset(axis == "x" and step or 0, axis == "y" and step or 0)
			if not player:teleport(beyond) then
				return player:refuse("Sorry, not possible.")
			end
			world.effect(beyond, "teleport")
		end,
	})
end

gate(upright, "x")
gate(lying, "y")
