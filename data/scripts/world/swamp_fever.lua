-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Swamp fever in the poor house of Venore: now and then sick citizens walk its
-- streets, less often on a day that Ottokar got enough medicine.
-- ASSUMED(15.40): how many pouches are enough, how many come and where, and what
-- the guides say of it. The times are those told on TibiaWiki.
local changes = include("world_changes")
local gathering = include("events/gathering")
local at = world.position

local ENOUGH, HALF_AN_HOUR = 20, 30 * 60
local COME, STAY = 3, 20 * 60 -- those who are not killed go home, seconds
local STREETS = { at(32940, 32076, 7), at(32958, 32058, 7), at(32958, 32098, 7), at(32928, 32100, 7) }

local pouches = changes.counter("swamp_fever.pouches")
local times = 0

changes.daily("swamp_fever", {
	judge = function()
		pouches.set(0)
	end,
	apply = function() end,
})

on.every(HALF_AN_HOUR, function()
	times = times + 1
	if pouches.get() >= ENOUGH and times % 2 == 0 then
		return
	end
	local sick = gathering.monsters("Feverish Citizen", STREETS[math.random(#STREETS)], COME, 8)
	after(STAY * 1000, gathering.disperse, sick)
end)

changes.tell("Swamp Fever", function()
	if pouches.get() >= ENOUGH then
		return "Ottokar in Venore has received enough medicine today to keep the swamp fever at bay."
	end
	return "The swamp fever is spreading among the poor of Venore. Ottokar needs medicine pouches to fight it."
end)
