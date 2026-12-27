-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Who has to change its name stays in the temple, with the store open, until
-- it buys a new one, which is free. The command that asks for it is in
-- base/scripts/talkactions/gm/namelock.lua.
local LOCK = "namelock" -- the reason, kept with the character
local FIRST, AGAIN = 1000, 30000 -- milliseconds

local waiting = {} -- timers, by the number of the character

local function insist(player)
	local reason, temple = player:data(LOCK), player:temple()
	player:hold(true)
	if temple then
		player:teleport(temple)
	end
	player:message(("Your name has been locked for the following reason: %s."):format(tostring(reason)), "administrator")
	player:ask_new_name()
end

local function check(player, delay)
	local character = player:character()
	if waiting[character] then
		cancel(waiting[character])
	end
	waiting[character] = after(delay, function()
		waiting[character] = nil
		if player:exists() and player:data(LOCK) then
			insist(player)
			check(player, AGAIN)
		end
	end)
end

on.login(function(player)
	if player:data(LOCK) then
		check(player, FIRST)
	end
end)

on.kept(LOCK, function(player, reason)
	if reason then
		check(player, FIRST)
	else
		player:hold(false)
	end
end)
