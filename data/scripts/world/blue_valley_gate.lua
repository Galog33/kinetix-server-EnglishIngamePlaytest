-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The gate of the Blue Valley lets only monks through, and its two guardians
-- greet who comes in.
local at = world.position

local MONK, OUTSIDE = 9, at(33603, 31461, 6)
local NORTH, SOUTH = 31458, 31459
local greetings = { ["Saih The Guardian"] = "Welcome", ["Chesa The Guardian"] = "Greetings" }

local gate = world.between(at(33602, NORTH, 6), at(33606, NORTH, 6))
for _, place in ipairs(world.between(at(33601, SOUTH, 6), at(33605, SOUTH, 6))) do
	gate[#gate + 1] = place
end

on.step_in({
	position = gate,
	run = function(step)
		local player, from, here = step.creature, step.from, step.position
		if not player:is_player() then
			return
		elseif world.vocation(player:vocation()).base ~= MONK then
			return player:teleport(OUTSIDE)
		end
		if here.y == NORTH and from.y < NORTH or here.y == SOUTH and from.y > SOUTH then
			for name, words in pairs(greetings) do
				for _, guardian in ipairs(world.creatures_named(name)) do
					guardian:say(words)
				end
			end
		end
	end,
})
