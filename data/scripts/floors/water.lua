-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Water to swim in, deep water where nobody breathes, and the bath tub.

---------------------------------------------------------------------- swimming

local SURFACE = { 629, 630, 631, 632, 633, 634, 4809, 4810, 4811, 4812, 4813, 4814 }
local SWIMMER = 267 -- look

on.step_in({
	type = SURFACE,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		player:cure(
			"poison", "fire", "energy", "paralysis", "drunkenness", "drowning", "freezing", "dazzle", "curse", "bleeding",
			"roots", "fear"
		)
		-- Nobody hides in the water, by a spell or by a ring.
		player:reveal()
		player:disguise_as(SWIMMER)
		player:count_toward("Waverider", 100000)
	end,
})

on.step_out({
	type = SURFACE,
	run = function(step)
		if step.creature:is_player() then
			step.creature:end_disguise()
		end
	end,
})

-------------------------------------------------------------------- deep water

local DEEP = { 5404, 5405, 5406, 5407, 5408, 5409, 5743, 5764, 8755, 8756, 8757, 9291 }
local HEAD = 1
local breathes = { [5460] = true, [11585] = true, [13995] = true } -- helmets
local FASTER = 260
local HITS = { 20, 20, 20, 20, 20 } -- without a helmet
local EVERY = 4 -- seconds
local SLOT = 5404 -- of the haste, so that leaving does not end that of a spell

local DIVER, STEPS = "Deep Sea Diver", 1000000

local is_deep = {}
for _, kind in ipairs(DEEP) do
	is_deep[kind] = true
end

on.step_in({
	type = DEEP,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		player:count_toward(DIVER, STEPS)
		local helmet = player:worn(HEAD)
		if helmet and breathes[helmet:type()] then
			if player:wait_left("coconut-shrimp-bake") > 0 then
				player:hasten({ plus = FASTER, slot = SLOT })
			end
			player:cure("drowning")
			return
		end
		if math.random(10) == 1 then
			world.effect(step.position, "bubbles")
		end
		-- It hurts who stands still, and each step begins anew.
		-- ASSUMED(15.40): the wiki tells the five hits and the four seconds, and
		-- players that it stops after them until one moves.
		player:cure("drowning")
		player:sicken({ ill = "drowning", hits = HITS, every = EVERY })
	end,
})

on.step_out({
	type = DEEP,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local tile = world.tile(player:position())
		if not (tile and is_deep[tile:types()[1]]) then
			player:cure("drowning")
			player:end_haste(SLOT)
		end
	end,
})

---------------------------------------------------------------------- bath tub

local FILLED, TAKEN, BATHING = 26077, 26100, 26087

on.step_in({
	type = FILLED,
	run = function(step)
		if step.creature:is_player() then
			step.item:become(TAKEN)
			step.creature:disguise_as_item(BATHING)
			world.effect(step.position, "water splash")
		end
	end,
})

on.step_out({
	type = TAKEN,
	run = function(step)
		if step.creature:is_player() then
			step.item:become(FILLED)
			step.creature:end_disguise()
		end
	end,
})

-- Ground of the sea where everybody breathes, as in the city of the deeplings.
local SEABED = {}
for _, row in ipairs({ { 5426, 5437 }, { 21575, 21580 }, { 21586, 21598 }, { 21968, 21968 } }) do
	for type = row[1], row[2] do
		SEABED[#SEABED + 1] = type
	end
end

on.step_in({
	type = SEABED,
	run = function(step)
		if step.creature:is_player() then
			step.creature:count_toward(DIVER, STEPS)
		end
	end,
})
