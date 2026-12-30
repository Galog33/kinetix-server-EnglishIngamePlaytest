-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- What a new character starts with, by its vocation: what it `wears`, and what
-- is in its `bag`. Each line is a type and how many.
local BACKPACK = 2854

local starts = {
	none = {
		wears = {},
		bag = {
			{ 3003, 1 }, -- rope
			{ 3457, 1 }, -- shovel
		},
	},

	sorcerer = {
		wears = {
			{ 3059, 1 }, -- spellbook
			{ 3074, 1 }, -- wand of vortex
			{ 7991, 1 }, -- magician's robe
			{ 7992, 1 }, -- mage hat
			{ 3362, 1 }, -- studded legs
			{ 3552, 1 }, -- leather boots
			{ 3572, 1 }, -- scarf
		},
		bag = {
			{ 3003, 1 }, -- rope
			{ 5710, 1 }, -- light shovel
			{ 268, 10 }, -- mana potion
		},
	},

	druid = {
		wears = {
			{ 3059, 1 }, -- spellbook
			{ 3066, 1 }, -- snakebite rod
			{ 7991, 1 }, -- magician's robe
			{ 7992, 1 }, -- mage hat
			{ 3362, 1 }, -- studded legs
			{ 3552, 1 }, -- leather boots
			{ 3572, 1 }, -- scarf
		},
		bag = {
			{ 3003, 1 }, -- rope
			{ 5710, 1 }, -- light shovel
			{ 268, 10 }, -- mana potion
		},
	},

	paladin = {
		wears = {
			{ 3425, 1 }, -- dwarven shield
			{ 3277, 1 }, -- spear
			{ 3571, 1 }, -- ranger's cloak
			{ 8095, 1 }, -- ranger legs
			{ 3552, 1 }, -- leather boots
			{ 3572, 1 }, -- scarf
			{ 3374, 1 }, -- legion helmet
		},
		bag = {
			{ 3003, 1 }, -- rope
			{ 5710, 1 }, -- light shovel
			{ 266, 10 }, -- health potion
			{ 3350, 1 }, -- bow
			{ 35562, 1 }, -- quiver
			{ 3447, 50 }, -- arrow
		},
	},

	knight = {
		wears = {
			{ 3425, 1 }, -- dwarven shield
			{ 7773, 1 }, -- steel axe
			{ 3359, 1 }, -- brass armor
			{ 3354, 1 }, -- brass helmet
			{ 3372, 1 }, -- brass legs
			{ 3552, 1 }, -- leather boots
			{ 3572, 1 }, -- scarf
		},
		bag = {
			{ 7774, 1 }, -- jagged sword
			{ 3327, 1 }, -- daramanian mace
			{ 3003, 1 }, -- rope
			{ 5710, 1 }, -- light shovel
			{ 266, 10 }, -- health potion
		},
	},

	monk = {
		wears = {
			{ 50171, 1 }, -- jo staff
			{ 3359, 1 }, -- brass armor
			{ 3354, 1 }, -- brass helmet
			{ 3372, 1 }, -- brass legs
			{ 3552, 1 }, -- leather boots
			{ 3572, 1 }, -- scarf
		},
		bag = {
			{ 3425, 1 }, -- dwarven shield
			{ 3003, 1 }, -- rope
			{ 5710, 1 }, -- light shovel
			{ 266, 10 }, -- health potion
		},
	},
}

local vocations = { [0] = "none", "sorcerer", "druid", "paladin", "knight", [9] = "monk" }

on.login(function(player)
	local start = starts[vocations[player:vocation()]]
	if not start or player:last_login() ~= 0 then
		return
	end
	-- Each goes where it is worn, and what follows goes into the backpack.
	for _, list in ipairs({ start.wears, { { BACKPACK, 1 } }, start.bag }) do
		for _, item in ipairs(list) do
			local given, reason = player:give({ item })
			if not given then
				log.error(("%s did not get %d of its first items: %s"):format(player:name(), item[1], tostring(reason)))
			end
		end
	end
end)
