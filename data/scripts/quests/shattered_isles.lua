-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Shattered Isles.
local findings, places, quests = include("quests/findings"), include("quests/places"), include("tools/quests")
local at = world.position

local ISLES = "U7_8.TheShatteredIsles."

-- The three plans of the pirates in the tavern of Nargor.
for _, plan in ipairs({
	{ at(31978, 32828, 2), "TavernMap1", "You have sucessfully read plan A." },
	{ at(31982, 32844, 2), "TavernMap2", "You have sucessfully read plan B." },
	{ at(31992, 32847, 2), "TavernMap3", "You have sucessfully read plan C." },
}) do
	on.use({
		position = plan[1],
		run = function(use)
			local player = use.player
			if player:quest(ISLES .. "RaysMission3") == 1 and player:quest(ISLES .. plan[2]) < 1 then
				player:set_quest(ISLES .. plan[2], 1)
				player:say(plan[3])
			end
			return false
		end,
	})
end

-- An egg a day from the nest of Nargor.
local NEXT_EGG, ONCE_EVERY = ISLES .. "TortoiseEggNargorTime", 24 * 60 * 60

findings.add({
	position = at(31938, 32837, 7),
	may = function(player)
		return player:quest(NEXT_EGG) < time()
	end,
	gives = { { 6125, 1 } },
	found = "You found a tortoise egg from Nargor.",
	empty = "There is no egg here now.",
	taken = function(player)
		player:set_quest(NEXT_EGG, time() + ONCE_EVERY)
	end,
})

-- The barrier of Goroma, for those who cast the counterspell.
on.step_in({
	position = { at(32091, 32575, 8), at(32091, 32576, 8), at(32091, 32577, 8) },
	run = function(step)
		if step.creature:is_player() and step.creature:quest(ISLES .. "TheCounterspell") < 4 then
			world.effect(step.position, "energy hit")
			step.creature:teleport(step.position:offset(2, 0))
		end
	end,
})

-- The portal wants a mushroom in each of its four basins.
local basins = {
	{ 3723, at(31918, 32598, 10) },
	{ 3725, at(31918, 32599, 10) },
	{ 3732, at(31920, 32598, 10) },
	{ 3728, at(31920, 32599, 10) },
}

on.step_in({
	position = at(31919, 32600, 10),
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		for _, basin in ipairs(basins) do
			if not places.find(basin[1], basin[2]) then
				world.effect(step.position, "energy hit")
				player:teleport(at(31919, 32596, 10))
				world.effect(player:position(), "energy hit")
				return
			end
		end
		for _, basin in ipairs(basins) do
			places.take(basin[1], basin[2])
			world.effect(basin[2], "burning")
		end
		world.effect(step.position, "burning")
		player:teleport(at(31916, 32607, 10))
		world.effect(player:position(), "burning")
	end,
})

-- Setting the catapults of Nargor on fire for Raymond Striker.
include("tools/quests").want("fire_bug", {
	unique_id = 2273,
	run = function(use, _, tile)
		local player = use.player
		if player:quest(ISLES .. "RaysMission2") ~= 1 or player:quest(ISLES .. "ReputationInSabrehaven") ~= 15 then
			return false
		end
		player:set_quest(ISLES .. "RaysMission2", 2)
		player:set_quest(ISLES .. "ReputationInSabrehaven", 16)
		world.effect(tile.position, "burning")
	end,
})

-- The ring of the daughter of the governor, which a parrot took to its tree.
local TREE, RING, DAUGHTER = 6094, 6093, ISLES .. "TheGovernorDaughter"

quests.want("rake", {
	type = TREE,
	run = function(use, _, tile)
		local player = use.player
		if player:quest(DAUGHTER) ~= 1 then
			return false
		elseif world.create(RING, 1, tile.position:offset(1, 0)) then
			player:set_quest(DAUGHTER, 2)
			world.effect(tile.position, "poff")
			player:say("You have found a ring.")
		end
	end,
})
