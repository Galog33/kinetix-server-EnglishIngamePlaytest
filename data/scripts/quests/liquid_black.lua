-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Liquid Black: the machine under the beach, the way below the sea, the keys of
-- the Drowned Library and the anchor that leads to the navigator. What changes
-- in the world down there is in deeplings.lua.
local findings, passages, quests = include("quests/findings"), include("quests/passages"), include("tools/quests")
local at = world.position
local VISITOR = "U9_4.LiquidBlackQuest.Visitor"
local CAN_DIVE, KNOWS_THE_WAY = 4, 5

local NOTES, IVORY_TOWERS = 14176, at(33269, 31832, 1)

findings.add({
	position = at(33519, 31308, 8), quest = VISITOR, from = 1, gives = { { NOTES, 1 } },
	found = "You have found notes and coordinates.", empty = "The chest is empty.",
})

on.use({
	type = NOTES,
	run = function(use)
		use.player:message("The scribblings seem to describe an underground machine. There are also some cryptic coordinates written on it.")
	end,
})

on.use({
	position = at(33517, 31306, 8),
	run = function(use)
		local player = use.player
		if player:quest(VISITOR) ~= 2 then
			return false
		end
		player:set_quest(VISITOR, 3)
		player:teleport(IVORY_TOWERS)
		world.effect(IVORY_TOWERS, "teleport")
		player:message("At least the instructions of the portable teleporter of this machine were readable in the strange notes you found!")
	end,
})

------------------------------------------------------------- under the sea

local function can_dive(player)
	return player:quest(VISITOR) >= CAN_DIVE, "The stream is too strong. You would never survive it without help."
end

on.step_in({
	action_id = 57745,
	run = function(step)
		local player = step.creature
		if not player:is_player() then
			return
		end
		local dives, reason = can_dive(player)
		if not dives then
			player:teleport(step.from)
			player:message(reason)
		end
		world.effect(player:position(), "water splash")
	end,
})

-- Who once left by the short way may also come by it.
passages.open({
	action_id = 57746, to = at(33478, 31314, 7), may = can_dive,
	passed = function(player)
		if player:quest(VISITOR) < KNOWS_THE_WAY then
			player:set_quest(VISITOR, KNOWS_THE_WAY)
		end
	end,
})
passages.open({
	action_id = 57747, to = at(33446, 31288, 14),
	may = function(player)
		return player:quest(VISITOR) >= KNOWS_THE_WAY, "You have to find this way from below first."
	end,
})

-------------------------------------------------------- the Drowned Library

local KEY, BOOKCASE, BOOKS = 14009, 14066, { 14173, 14174, 14175 }
local FINDS_ONE = 15 -- ASSUMED(15.40): of a hundred; players need about twenty keys for the three

quests.use_on(KEY, {
	type = BOOKCASE,
	run = function(use)
		local player = use.player
		if math.random(100) <= FINDS_ONE then
			local book, reason = player:give(BOOKS[math.random(#BOOKS)])
			if not book then
				player:refuse(reason)
				return
			end
			player:message("A hidden stash appears the very moment you turn the key. Unfortunately the key breaks as you attempt to remove it from the lock.")
		else
			player:message("You turn the key in the small lock at the side of the shelf and... the key breaks. Other than that absolutely nothing happens.")
		end
		use.item:remove(1)
	end,
})

----------------------------------------------------------------- the anchor

local SMALL_ANCHOR, NAVIGATOR = 14019, at(33640, 31379, 9)

quests.use_on(SMALL_ANCHOR, {
	type = { 13941, 13942 },
	run = function(use)
		use.player:teleport(NAVIGATOR)
		world.effect(NAVIGATOR, "teleport")
	end,
})
