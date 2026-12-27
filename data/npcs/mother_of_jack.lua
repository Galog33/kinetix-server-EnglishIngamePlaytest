local npcHandler = npc("Mother Of Jack", {
	outfit = { look = 140, head = 57, body = 60, legs = 117, feet = 115 },
	says = {
		"JAAAAACK? EVERYTHING ALRIGHT DOWN THERE?",
		"Oh dear, I can't find anything in here!",
		"There is still some dust on the drawer over there. What where you thinking, Jane?",
		"Jane!",
	},
	messages = {
		greet = "I demand an explanation of you entering our house without any invitation.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "jack") then
		if player:getStorageValue(Storage.Quest.U8_7.JackFutureQuest.QuestLine) == 5 then
			if player:getStorageValue(Storage.Quest.U8_7.JackFutureQuest.Mother) < 1 then
				npcHandler:say("What about him? He's downstairs as he always has been. He never went away from home any further than into the forest nearby. He rarely ever took a walk to Edron, did he?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			end
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Thought so. Of course he wouldn't do anything wrong. And he went where? Edron. Hm. I can see nothing wrong with that. But... he wasn't there often, was he?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("What...? But he wasn't up to something, was he?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 3 then
			npcHandler:say({
				"Oh my... he did what? Why was he there? Edron Academy? ...",
				"I see... this cannot be. Spectrofuss? Who? Jack! When? How? But why did he do that? Jack!! JACK!! When I find him he owes me an EXPLANATION. Thanks for telling me what he is actually doing in his FREE TIME. ...",
				"JAAAAACK!",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
			player:setStorageValue(Storage.Quest.U8_7.JackFutureQuest.Mother, 1)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
