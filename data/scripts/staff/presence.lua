-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- How the staff shows itself.
local REMINDS_EVERY = 5 -- seconds

on.say({
	words = "/b",
	access = "gamemaster",
	about = "Tells everyone something.",
	takes = { { "message", "text" } },
	run = function(_, given)
		world.announce(given.message)
	end,
})

-- Where each one who is away was when it said so.
local away = {}

on.say({
	words = "/ghost",
	access = "gamemaster",
	about = "Hides you from players, or shows you again.",
	run = function(player)
		local hides = not player:is_hidden()
		player:set_hidden(hides)
		away[player:character()] = nil
		world.effect(player:position(), hides and "yalahari ghost" or "smoke", hides and player or nil)
		player:message(hides and "You are now invisible." or "You are visible again.", "hotkey")
	end,
})

local function remind(player)
	player:say("AFK !", player:position())
end

on.say({
	words = "/afk",
	access = "gamemaster",
	about = "Shows that you are away, until you walk.",
	takes = { { "on", "choice", of = { "on", "off" } } },
	run = function(player, given)
		local who = player:character()
		if given.on == "off" then
			away[who] = nil
			return player:message("You are no longer AFK!")
		end
		player:set_hidden(false)
		away[who] = { player = player, at = player:position() }
		player:message("You are now AFK!")
		world.effect(player:position(), "red smoke")
		remind(player)
	end,
})

on.every(REMINDS_EVERY, function()
	for who, it in pairs(away) do
		if not it.player:exists() then
			away[who] = nil
		elseif it.player:position() ~= it.at then
			away[who] = nil
			it.player:message("You are no longer AFK!")
		else
			remind(it.player)
		end
	end
end)
