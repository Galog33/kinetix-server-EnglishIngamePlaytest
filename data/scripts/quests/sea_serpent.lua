-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- The Hunt for the Sea Serpent: a bait on the crane, a telescope on the
-- lookout and a captain who steers where the player tells.
local passages = include("quests/passages")
local at = world.position

local HUNT = "U8_2.TheHuntForTheSeaSerpent."
local QUESTLINE, BAIT = HUNT .. "QuestLine", HUNT .. "Bait"
-- Where the last shadow went, and whether the captain was told right.
local DIRECTION, ON_COURSE = HUNT .. "Direction", HUNT .. "SuccessSwitch"

local BAIT_ITEM, CRANE, TELESCOPE = 939, 3496, 938

on.use({
	type = BAIT_ITEM,
	run = function(use)
		local player, crane = use.player, use.target
		if player:quest(QUESTLINE) ~= 1 or not crane or not crane:is_item() or crane:type() ~= CRANE then
			return false
		elseif player:quest(BAIT) == 1 then
			player:say("The bait is already set. Go up to the lookout and check the telescope!")
		elseif use.item:remove(1) then
			world.effect(use.at, "water splash")
			player:set_quest(BAIT, 1)
		end
	end,
})

local shadows = { "dot", "a dot", "a shadow", "a huge shadow" }
local sides = { " straight ahead of you", ". It is to the starboard side", ". It is on the larboard side" }
local GETS_AWAY = 4 -- the direction that asks for speed

-- One look in ten finds it, only for who is on course. Half of the shadows
-- take the bait.
local NOTHING, SHADOW, AWAY, FOUND = 4, 8, 9, 10

on.use({
	type = TELESCOPE,
	run = function(use)
		local player = use.player
		if player:quest(QUESTLINE) ~= 1 then
			return false
		elseif player:quest(BAIT) < 1 then
			player:message("You should set a new bait first.")
			return
		elseif player:quest(DIRECTION) > 0 then
			player:message("Oops! You lost it.")
			player:set_quest(ON_COURSE, 0)
			player:set_quest(DIRECTION, 0)
			return
		end
		local seen = math.random(player:quest(ON_COURSE) == 1 and FOUND or AWAY)
		if seen <= NOTHING then
			player:message("You see water as far as the eye can reach. No sea serpent in sight.")
			return
		elseif seen == FOUND then
			player:message("There are multiple shadows under the surface. This has to be the right location.")
			world.effect(at(31933, 31037, 7), "water creature")
			player:set_quest(QUESTLINE, 2)
			player:set_quest(HUNT .. "Access", 1)
			return
		elseif seen <= SHADOW then
			local side = math.random(#sides)
			player:message(("You see %s under the surface%s."):format(shadows[math.random(#shadows)], sides[side]))
			player:set_quest(DIRECTION, side)
		else
			player:message("It's getting away! You should tell the captain to gain speed!")
			player:set_quest(DIRECTION, GETS_AWAY)
		end
		if math.random(2) == 2 then
			player:set_quest(BAIT, 0)
		end
	end,
})

passages.open({ position = at(31943, 31046, 7), to = at(31943, 31045, 2) })
passages.open({ position = at(31943, 31046, 2), to = at(31943, 31044, 7) })

-- The dive.
local HEAD, helmets = 1, { [5460] = true, [11585] = true, [13995] = true }

local function may_dive(player)
	if player:quest(QUESTLINE) ~= 2 then
		return false, "You are not yet at the right spot."
	end
	local helmet = player:worn(HEAD)
	return helmet ~= nil and helmets[helmet:type()] == true, "You have to wear a helmet of the deep."
end

passages.open({ position = at(31938, 31041, 6), to = at(31938, 31041, 8), may = may_dive })
passages.open({ position = at(31939, 31050, 6), to = at(31912, 31187, 9), may = may_dive })
