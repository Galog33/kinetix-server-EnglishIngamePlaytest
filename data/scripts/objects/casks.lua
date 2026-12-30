-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Casks and kegs of the store: they fill the empty flasks of who uses them,
-- one charge for each. The potions go to the inbox of the store and stay with
-- who filled them (tibia.com, June 2017, and what the store says of them).
local items = include("items")

local FLASKS = { 283, 284, 285 }

-- The potion in each cask and in the keg of the same.
local potions = {
	[25879] = 266, [25903] = 266, -- health
	[25880] = 236, [25904] = 236, -- strong health
	[25881] = 239, [25905] = 239, -- great health
	[25882] = 7643, [25906] = 7643, -- ultimate health
	[25883] = 23375, [25907] = 23375, -- supreme health
	[25889] = 268, [25908] = 268, -- mana
	[25890] = 237, [25909] = 237, -- strong mana
	[25891] = 238, [25910] = 238, -- great mana
	[25892] = 23373, [25911] = 23373, -- ultimate mana
	[25899] = 7642, [25913] = 7642, -- great spirit
	[25900] = 23374, [25914] = 23374, -- ultimate spirit
}

on.use({
	type = items.types(potions),
	run = function(use)
		local player, cask = use.player, use.item
		local charges, filled, flasks = cask:count(), 0, {}
		for _, flask in ipairs(FLASKS) do
			local count = math.min(player:carries(flask), charges - filled)
			if count > 0 then
				flasks[#flasks + 1] = { flask, count }
				filled = filled + count
			end
		end
		if filled == 0 then
			return player:message("You need flasks to carry all that.")
		end
		local potion = potions[cask:type()]
		if items.trade(player, { carried = flasks, gives = { { potion, filled } }, bound = true }) then
			player:message(("Charges remaining: %d"):format(cask:wear_out(filled)))
		end
	end,
})
