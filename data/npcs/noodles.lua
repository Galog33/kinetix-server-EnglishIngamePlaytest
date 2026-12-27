local npcHandler = npc("Noodles", {
	outfit = { look = 32 },
	says = {
		"Grrrrrrr.",
		"<wiggles>",
		"<sniff>",
		"Woof! Woof!",
		"Wooof!",
	},
	messages = {
		greet = "<sniff> Woof! <sniff>",
		farewell = "Woof! <wiggle>",
		walkaway = "Woof! <wiggle>",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "sniff banana", text = "Woof!" },
		{ "sniff cheese", text = "Woof!" },
		{ "how are you", text = "Wooooof! <wiggle> <wiggle> <wiggle>" },
		{ "ferumbras", text = "Meeep! Meeep!" },
		{ "sniff fur", text = "Woof!" },
		{ "tibianus", text = "Wooooof! <wiggle> <wiggle> <wiggle>" },
		{ "kingsday", text = "Wooooof!" },
		{ "eloise", text = "GRRRRRRR! WOOOOOOF! WOOOOOF! WOOOOOF!" },
		{ "queen", text = "GRRRRRRR! WOOOOOOF! WOOOOOF! WOOOOOF!" },
		{ "king", text = "Wooooof! <wiggle> <wiggle> <wiggle>" },
		{ "cat", text = "GRRRRRRR! WOOOOOOF! WOOOOOF! WOOOOOF!" },
		{ "go", text = "Woof! Woof!" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "banana skin") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission06) == 7 then
			if player:getItemCount(3104) > 0 then
				npcHandler:say("<sniff><sniff>", npc, creature)
				npcHandler:setTopic(playerId, 1)
			end
		end
	elseif MsgContains(message, "dirty fur") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission06) == 8 then
			if player:getItemCount(3105) > 0 then
				npcHandler:say("<sniff><sniff>", npc, creature)
				npcHandler:setTopic(playerId, 2)
			end
		end
	elseif MsgContains(message, "mouldy cheese") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission06) == 9 then
			if player:getItemCount(3120) > 0 then
				npcHandler:say("<sniff><sniff>", npc, creature)
				npcHandler:setTopic(playerId, 3)
			end
		end
	elseif MsgContains(message, "like") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Woof!", npc, creature)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission06, 8)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Woof!", npc, creature)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission06, 9)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			npcHandler:say("Meeep! Grrrrr! <spits>", npc, creature)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission06, 10)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
