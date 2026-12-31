-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Newhaven: the goblins of Gustavo and the book of Viola.
local findings, hunts, newhaven = include("quests/findings"), include("quests/hunts"), include("newhaven")
local at = world.position

hunts.each({
	monster = { "Muglex Clan Footman", "Muglex Clan Assassin" },
	party = true,
	run = function(player)
		if player:quest(newhaven.GOBLINS) ~= 1 then
			return
		end
		local killed = player:quest(newhaven.KILLED) + 1
		player:set_quest(newhaven.KILLED, killed)
		if killed >= newhaven.WANTED then
			player:set_quest(newhaven.GOBLINS, 2)
		end
	end,
})

-- The book lies there again after a while, for who lost it.
local BOOK_OF_WISDOM, AGAIN_AFTER, TAKEN_AT = 51977, 5 * 60, "newhaven.book"

findings.add({
	position = at(32614, 32419, 7),
	may = function(player)
		return player:quest(newhaven.BOOK) == 1 and time() - (player:data(TAKEN_AT) or 0) >= AGAIN_AFTER
	end,
	gives = { { BOOK_OF_WISDOM, 1 } },
	found = "You have found a book of wisdom.",
	empty = "The chest is empty.",
	taken = function(player)
		player:set_data(TAKEN_AT, time())
	end,
})
