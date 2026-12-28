-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The way to Chief Grarkharok: under the mountain with a helmet to breathe in
-- the water, and over a gap with boots of haste and a run-up.
local at = world.position
local HEAD, FEET = 1, 8
local HELMETS, BOOTS_OF_HASTE = { [5460] = true, [11585] = true, [13995] = true }, 3079
local RUN = 2 -- seconds from where the run begins to the gap

local function wears(player, slot, kinds)
	local item = player:worn(slot)
	return item ~= nil and kinds[item:type()] == true
end

for _, dive in ipairs({
	{ from = { at(33234, 31748, 7), at(33234, 31749, 7) }, to = at(33247, 31771, 8) },
	{ from = { at(33241, 31772, 8) }, to = at(33228, 31771, 9) },
}) do
	on.step_in({
		position = dive.from,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			elseif wears(player, HEAD, HELMETS) then
				player:teleport(dive.to)
				world.effect(dive.to, "water splash")
			else
				player:teleport(step.from)
				world.effect(step.from, "teleport")
			end
		end,
	})
end

------------------------------------------------------------------- the gap

local NORTH, SOUTH = at(33231, 31759, 2), at(33231, 31763, 2)
local ran = {} -- when someone began to run, by its number

on.step_in({
	position = at(33231, 31765, 2),
	run = function(step)
		if step.creature:is_player() then
			ran[step.creature:number()] = time()
		end
	end,
})

local function gap(edge, to, needs_a_run)
	on.step_in({
		position = edge,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			end
			local began = ran[player:number()]
			ran[player:number()] = nil
			if not wears(player, FEET, { [BOOTS_OF_HASTE] = true }) or needs_a_run and (not began or time() - began > RUN) then
				player:teleport(step.from)
				player:say("You don't dare jump over the gap.")
				return
			end
			player:teleport(to)
			for y = 31760, 31762 do
				world.effect(at(33231, y, 2), "poff")
			end
		end,
	})
end

gap(at(33231, 31762, 2), NORTH, true)
gap(at(33231, 31760, 2), SOUTH, false)
