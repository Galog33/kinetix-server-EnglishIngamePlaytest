-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- A sandstorm leads to the Nightmare Isles, from another place of Darama each
-- day.
local mini_changes = include("mini_changes")
local at = world.position

local MAPS = "world/world_changes/nightmare_isle/"
local WAYS_IN, WAY_OUT = { 64001, 64002, 64003 }, 35020 -- unique ids
local ISLES = at(33497, 32616, 8)

mini_changes.add("nightmare_isle", {
	choices = {
		{
			name = "north of Ankrahmun", map = "ankrahmun-north", outside = at(33255, 32678, 7),
			board = "A sandstorm travels through Darama, leading to isles full of deadly creatures inside a nightmare. Avoid the Ankhramun tar pits!",
			cry = "In Ankrahmun's desert, a storm has revealed the entry to a nightmare that can't be sealed. Horrible creatures there spell instant death to all young adventurers who dare take a breath!",
		},
		{
			name = "north of Darashia", map = "darashia-north", outside = at(33215, 32273, 7),
			board = "A sandstorm travels through Darama, leading to isles full of deadly creatures inside a nightmare. Avoid the northernmost coast!",
			cry = "Near Darashia's coast, a storm has revealed the entry to a nightmare that can't be sealed. Horrible creatures there spell instant death to all young adventurers who dare take a breath!",
		},
		{
			name = "west of Darashia", map = "darashia-west", outside = at(33032, 32400, 7),
			board = "A sandstorm travels through Darama, leading to isles full of deadly creatures inside a nightmare. Avoid the river near Drefia!",
			cry = "Near Drefia's mountains, a storm has revealed the entry to a nightmare that can't be sealed. Horrible creatures there spell instant death to all young adventurers who dare take a breath!",
		},
	},
	opens = function(isle) world.lay_map(MAPS .. isle.map .. ".otbm") end,
})

local function go(player, to)
	world.effect(player:position(), "teleport")
	player:teleport(to)
	world.effect(to, "teleport")
end

on.step_in({
	unique_id = WAYS_IN,
	run = function(step)
		if step.creature:is_player() then
			go(step.creature, ISLES)
		end
	end,
})

on.step_in({
	unique_id = WAY_OUT,
	run = function(step)
		if step.creature:is_player() then
			local isle = mini_changes.now("nightmare_isle")
			go(step.creature, isle and isle.outside or step.creature:temple())
		end
	end,
})

-- From one part of the isles to another, by action id.
local PASSAGES = {
	[64103] = at(33475, 32641, 10), [64104] = at(33473, 32647, 9), [64105] = at(33463, 32585, 8),
	[64106] = at(33457, 32580, 8), [64107] = at(33422, 32582, 8), [64108] = at(33430, 32600, 10),
	[64109] = at(33420, 32604, 10), [64120] = at(33446, 32616, 11), [64121] = at(33460, 32632, 10),
	[64122] = at(33429, 32626, 10), [64123] = at(33425, 32633, 8), [64124] = at(33435, 32631, 8),
	[64125] = at(33478, 32621, 10), [64126] = at(33484, 32629, 8), [64127] = at(33452, 32617, 11),
	[64128] = at(33419, 32589, 10),
}
for action_id, to in pairs(PASSAGES) do
	on.step_in({
		action_id = action_id,
		run = function(step)
			if step.creature:is_player() then
				go(step.creature, to)
			end
		end,
	})
end
