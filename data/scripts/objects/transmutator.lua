-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The machine in the Alchemist Quarter of Yalahar: what lies on the counter
-- before its lever turns into a creature. Told by players (TibiaWiki).
local at = world.position

local LEVER, COUNTER = at(32707, 31147, 10), at(32707, 31146, 10)
-- ASSUMED(15.40): where the creature appears.
local APPEARS = at(32706, 31148, 10)

local made_of = {
	[3577] = { "Rotworm", "Hyaena", "Deer", "Lion", "Chicken" }, -- meat
	[3582] = { "Pig" }, -- ham
	[3605] = { "Blightwalker" }, -- bunch of wheat
	[3112] = { "Crypt Shambler" }, -- rotten meat
	[3583] = { "Dragon Hatchling" }, -- dragon ham
	[5876] = { "Lizard Snakecharmer" }, -- lizard leather
	[5878] = { "Minotaur" }, -- minotaur leather
	[5883] = { "Kongra" }, -- ape fur
	[5894] = { "Bat" }, -- bat wing
	[5896] = { "Bear" }, -- bear paw
	[5897] = { "Wolf" }, -- wolf paw
	[5899] = { "Tortoise" }, -- turtle shell
	[5902] = { "Wasp" }, -- honeycomb
	[5929] = { "Quara Predator" }, [7938] = { "Quara Predator" }, -- goldfish bowl
	[6499] = { "Diabolic Imp" }, -- demonic essence
	[7441] = { "Water Elemental" }, -- ice cube
	[647] = { "Carniphila" }, -- seeds
	[7786] = { "Orc" }, -- orc tusk
}
local CREATURES = 22

on.use({
	position = LEVER,
	run = function(use)
		local tile = world.tile(COUNTER)
		for _, item in ipairs(tile and tile:items() or {}) do
			local creatures = made_of[item:type()]
			if creatures then
				local name = creatures[math.random(#creatures)]
				if world.monster(name, APPEARS) and item:remove(1) then
					world.effect(COUNTER, "poff")
					world.effect(APPEARS, "energy area")
					use.player:collect_toward("Transmutator", name, CREATURES)
				end
				return
			end
		end
		world.effect(COUNTER, "poff")
	end,
})
