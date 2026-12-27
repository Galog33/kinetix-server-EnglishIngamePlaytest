-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Who breaks the rules leaves the game and stays out. A ban is of the whole
-- account, as in the official game, and the days of several add up. Nobody
-- decides about someone of the same rank or above. The answer to the one who
-- decides comes from the server, once it is written down.
local LONGEST = 3650 -- days
local LONGEST_ADDRESS = 365 -- an address may belong to someone else later
local LETTERS = 200

on.say({
	words = "/ban",
	access = "gamemaster",
	about = "Bans the account of a character, here or away. 0 days are for good.",
	takes = {
		{ "name", "text", longest = 30 },
		{ "days", "number", most = LONGEST },
		{ "reason", "text", longest = LETTERS },
	},
	run = function(player, given)
		player:ban({ name = given.name, days = given.days, reason = given.reason })
	end,
})

on.say({
	words = "/ipban",
	access = "community manager",
	about = "Bans the account of a player and where it plays from.",
	takes = {
		{ "player", "player", below = true },
		{ "days", "number", least = 1, most = LONGEST_ADDRESS },
		{ "reason", "text", longest = LETTERS },
	},
	run = function(player, given)
		player:ban({ name = given.player:name(), days = given.days, reason = given.reason, address = true })
	end,
})

on.say({
	words = "/unban",
	access = "gamemaster",
	about = "Ends the ban of an account, and of where it played from.",
	takes = { { "name", "text", longest = 30 } },
	run = function(player, given)
		player:pardon(given.name)
	end,
})

on.say({
	words = "/kick",
	access = "gamemaster",
	about = "Sends a player out of the game. It may come back.",
	takes = { { "player", "player", below = true } },
	run = function(player, given)
		local name = given.player:name()
		given.player:send_away()
		player:message(name .. " was sent out of the game.", "administrator")
	end,
})
