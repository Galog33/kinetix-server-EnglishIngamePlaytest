-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Keeps a player from speaking: "/mute Name, 30" for half an hour and
-- "/unmute Name" to end it. It goes on where it was if the player leaves.
local USUAL, LONGEST = 10, 7 * 24 * 60 -- minutes

on.say({
	words = "/mute",
	access = "gamemaster",
	about = "Keeps a player from speaking for some minutes.",
	takes = { { "player", "player" }, { "minutes", "number", least = 1, most = LONGEST, otherwise = USUAL } },
	run = function(player, given)
		local other, minutes = given.player, given.minutes
		if not other:silence(minutes * 60) then
			return player:refuse("You cannot mute someone of the staff.")
		end
		local lasts = ("%d minute%s"):format(minutes, minutes > 1 and "s" or "")
		other:message(("You were muted for %s."):format(lasts), "look")
		player:message(("%s is muted for %s."):format(other:name(), lasts), "look")
	end,
})

on.say({
	words = "/unmute",
	access = "gamemaster",
	about = "Lets a player speak again.",
	takes = { { "player", "player" } },
	run = function(player, given)
		local other = given.player
		if other:silent_for() == 0 then
			return player:refuse("That player is not muted.")
		end
		other:silence(0)
		other:message("You may speak again.", "look")
		player:message(("%s may speak again."):format(other:name()), "look")
	end,
})
