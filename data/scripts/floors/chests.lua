-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Nobody stands on the chests of the quests nor on what Dawnport shows of the
-- vocations. The client lets one step on any chest, so it is for the server to
-- send whoever tries back. Those that belong to nobody are left alone.
local KINDS = {
	2431, 2432, 2433, 2434, 2469, 2472, 2473, 2478, 2480, 2481, 2482,
	21427, 21428, 21429, 21430, 21431, 21432, 21433, 21434,
}

local listed = {}
for _, chest in ipairs(system("quest-chests/chests").chests) do
	listed[table.concat(chest.at, ",")] = true
end

local function is_of_a_quest(item, at)
	return item:action_id() ~= 0 or item:unique_id() ~= 0
		or listed[("%d,%d,%d"):format(at.x, at.y, at.z)]
end

on.step_in({
	type = KINDS,
	run = function(step)
		local player = step.creature
		if not player:is_player() or not is_of_a_quest(step.item, step.position) then
			return
		end
		-- Who appeared right there has nowhere to go back to.
		local is_new = step.from == step.position
		player:teleport(is_new and player:temple() or step.from)
	end,
})
