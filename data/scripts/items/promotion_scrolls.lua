-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Scrolls with points for the Wheel of Destiny. The wheel knows how many each
-- gives by its name; here they are only told.
local items = include("items")

local LEVEL = 51

local scrolls = {
	[43946] = { "abridged", 3 },
	[43947] = { "basic", 5 },
	[43948] = { "revised", 9 },
	[43949] = { "extended", 13 },
	[43950] = { "advanced", 20 },
}

on.use({
	type = items.types(scrolls),
	run = function(use)
		local player, scroll = use.player, scrolls[use.item:type()]
		if player:level() < LEVEL then
			return player:message(("Only a hero of level %d or above can decipher this scroll."):format(LEVEL), "look")
		elseif not player:read_promotion_scroll(scroll[1]) then
			return player:message("You have already deciphered this scroll.", "look")
		end
		use.item:remove(1)
		player:message(("You have gained %d promotion points for the Wheel of Destiny by deciphering the %s promotion scroll."):format(scroll[2], scroll[1]), "look")
	end,
})
