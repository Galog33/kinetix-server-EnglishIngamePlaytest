-- Kinetix Server - Copyright (C) 2026 Lucas Giovanni
-- SPDX-License-Identifier: GPL-2.0-only

-- Anniversary Calendar: opens the calendar and, in its last days, hands out the Anniversary Mounts. What they are and
-- when comes from data/systems/anniversary-calendar. global/scripts/world_changes/anniversary_calendar.lua brings him.
-- ASSUMED(15.40): the outfit and the texts, which no source shows; the place (depot of Thais) is from the official news
local npcHandler = npc("Desmond Cheers", {
	outfit = { look = 128, head = 77, body = 94, legs = 87, feet = 114 },
	walks = { squares = 1 },
	messages = {
		greet = "Cheers, |PLAYERNAME|! Are you here for the {calendar} or for your {mount}?",
		farewell = "Cheers!",
		walkaway = "Cheers!",
	},
})

local function choices(names, last)
	return "{" .. table.concat(names, "}" .. last .. "{") .. "}"
end

local function day(time)
	return (os.date("%B %d", time):gsub(" 0", " "))
end

-- What he says of the mounts, before anyone chooses.
local function about(player, mounts)
	local state, claims = player:getCalendarMount()
	if not mounts or state == "over" then
		return "I am sorry, the party animals are gone for this year."
	elseif state == "chosen" then
		return "You already have your party animal. One for each adventurer!"
	elseif state == "claims" then
		return ("You have claimed %d of the %d rewards of the {calendar} you need for a party animal."):format(claims, mounts.claims)
	elseif state == "waits" then
		return ("You have claimed enough rewards! Come back between %s and %s to choose your party animal."):format(day(mounts.from), day(mounts["until"]))
	end
	local names = {}
	for index, kind in ipairs(mounts.kinds) do
		names[index] = kind.name
	end
	return "You have earned a true party animal! Would you like a " .. choices(names, " or a ") .. "?"
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	message = message:lower()

	if MsgContains(message, "calendar") then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Here it is! One little present for each day.", npc, creature)
		player:openCalendar()
		return true
	end

	local mounts = Game.getCalendarMounts()
	for topic, kind in ipairs(mounts and mounts.kinds or {}) do
		if MsgContains(message, kind.name) then
			if player:getCalendarMount() == "ready" then
				npcHandler:setTopic(playerId, topic)
				npcHandler:say("A fine choice! Which colour should its party hat have: " .. choices(kind.colors, ", ") .. "?", npc, creature)
			else
				npcHandler:say(about(player, mounts), npc, creature)
			end
			return true
		end
	end

	local chosen = mounts and mounts.kinds[npcHandler:getTopic(playerId)]
	for _, color in ipairs(chosen and chosen.colors or {}) do
		if MsgContains(message, color) then
			npcHandler:setTopic(playerId, 0)
			if player:chooseCalendarMount(chosen.name, color) then
				npcHandler:say("There you go. Let's get this party started!", npc, creature)
			else
				npcHandler:say("Something went wrong. Please ask me again for your {mount}.", npc, creature)
			end
			return true
		end
	end

	if MsgContains(message, "mount") or MsgContains(message, "animal") then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say(about(player, mounts), npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
