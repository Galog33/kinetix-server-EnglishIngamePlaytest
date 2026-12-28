-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Places that take whoever steps on them somewhere else.
--
--     passages.open({
--         position = world.position(100, 100, 7), -- or an action_id or unique_id
--         to = world.position(120, 100, 8),
--         may = function(player)
--             return player:level() >= 50, "You are too weak."
--         end,
--     })
--
-- to      where it leads, or a function that gives it
-- effect  what is seen there; "teleport" if it does not say, false for none
-- may     whether a player may pass and, if not, what to tell. Who may not
--         goes back to where they came from
-- passed  run(player), after someone went through
local passages = {}

local known = { position = 1, action_id = 1, unique_id = 1, to = 1, effect = 1, may = 1, passed = 1 }

function passages.open(given)
	for option in pairs(given) do
		if not known[option] then
			error(("a passage has no option '%s'"):format(tostring(option)), 2)
		end
	end
	local effect = given.effect == nil and "teleport" or given.effect
	on.step_in({
		position = given.position,
		action_id = given.action_id,
		unique_id = given.unique_id,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			end
			local passes, reason = true, nil
			if given.may then
				passes, reason = given.may(player)
			end
			local to = step.from
			if passes then
				to = given.to
				if type(to) == "function" then
					to = to(player)
				end
			elseif reason then
				player:message(reason)
			end
			player:teleport(to)
			if effect then
				world.effect(player:position(), effect)
			end
			if passes and given.passed then
				given.passed(player)
			end
		end,
	})
end

return passages
