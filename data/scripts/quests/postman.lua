-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Postman Missions.
local quests, findings = include("tools/quests"), include("quests/findings")

local POSTMAN = "U7_24.ThePostmanMissions."

-- Mission 2: the jammed mailbox on Folda.
local MISSION = POSTMAN .. "Mission02"

quests.want("crowbar", {
	position = world.position(32013, 31562, 4),
	run = function(use, _, tile)
		if use.player:quest(MISSION) ~= 1 then
			return false
		end
		use.player:set_quest(MISSION, 2)
		world.effect(tile.position, "blue magic")
	end,
})

-- A present that is not for who carries it.
on.use({
	type = 3218,
	run = function(use)
		if use.item:remove(1) then
			world.effect(use.player:position(), "poff")
			use.player:say("You open the present.")
		end
	end,
})

-- Mission 8: Waldo's posthorn.
findings.add({
	position = world.position(32514, 32248, 8),
	quest = POSTMAN .. "Mission08", from = 1, to = 2,
	gives = { { 3219, 1 } },
	found = "You found Waldo's posthorn.",
	empty = "The dead human is empty.",
})

-- Mission 9: the letters for Santa Claus.
local LETTERBAG, EMPTY_BAG, mailbox = 3217, 2859, world.position(31948, 31711, 6)

on.use({
	type = LETTERBAG,
	run = function(use)
		local player = use.player
		if use.at ~= mailbox or player:quest(POSTMAN .. "Mission09") ~= 2 or not use.item:become(EMPTY_BAG) then
			return false
		end
		player:set_quest(POSTMAN .. "Mission09", 3)
		world.effect(mailbox, "green magic")
	end,
})
