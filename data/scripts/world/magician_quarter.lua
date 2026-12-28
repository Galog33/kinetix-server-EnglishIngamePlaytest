-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Magician Quarter of Yalahar and the caves of its demons: who wants to
-- enter leaves an elemental soil.
local places = include("quests/places")
local at = world.position

local SOILS = { 940, 941, 944, 945 } -- natural, glimmering, iced and energy

--------------------------------------------- the walls of sparks and of flames

local function pay(player)
	for _, soil in ipairs(SOILS) do
		if player:take(soil, 1) then
			return true
		end
	end
	return false
end

-- By the row someone comes from: where it leads, and where who has no soil
-- lands. The room between the two walls lets everyone in.
local SPARKS, FLAMES = "energy hit", "burning"
local ways = {
	[31077] = { to = at(32908, 31081, 7), effect = SPARKS },
	[31080] = { to = at(32908, 31076, 7), effect = SPARKS, back = at(32908, 31081, 7) },
	[31081] = { to = at(32908, 31085, 7), effect = FLAMES, back = at(32906, 31080, 7) },
	[31084] = { to = at(32906, 31080, 7), effect = FLAMES },
}

on.step_in({
	position = {
		at(32908, 31078, 7), at(32909, 31078, 7), at(32908, 31079, 7), at(32909, 31079, 7),
		at(32908, 31082, 7), at(32909, 31082, 7), at(32908, 31083, 7), at(32909, 31083, 7),
	},
	run = function(step)
		local player, way = step.creature, ways[step.from.y]
		if not way or not player:is_player() then
			return
		end
		local to = way.to
		if way.back and not pay(player) then
			to = way.back
			player:say("You may not enter without a sacrifice of elemental soil.")
		end
		player:teleport(to)
		world.effect(to, way.effect)
	end,
})

------------------------------------------------------------ the mystic flames

-- The soil is laid on the basin beside the flame, for one to pass.
for _, flame in ipairs({
	{ at = at(32856, 31056, 9), basin = at(32859, 31056, 9), to = at(32860, 31061, 9), back = at(32856, 31054, 9) },
	{ at = at(32893, 31046, 9), basin = at(32894, 31044, 9), to = at(32888, 31044, 9), back = at(32895, 31046, 9) },
}) do
	on.step_in({
		position = flame.at,
		run = function(step)
			local player = step.creature
			if not player:is_player() then
				return
			end
			for _, soil in ipairs(SOILS) do
				if places.take(soil, flame.basin) then
					player:teleport(flame.to)
					for _, spot in ipairs({ flame.at, flame.basin, flame.to }) do
						world.effect(spot, FLAMES)
					end
					return
				end
			end
			player:teleport(flame.back)
			world.effect(flame.at, SPARKS)
			world.effect(flame.back, SPARKS)
		end,
	})
end
