local npcHandler = npc("Sister Of Jack", {
	outfit = { look = 136, head = 77, body = 128, legs = 110, feet = 115 },
	says = {
		"Where did I put my broom? Mother?",
		"Mother?! Oh no, now I have to do this all over again",
		"Mhmhmhmhm.",
		"Lalala...",
	},
	messages = {
		greet = "Mh hello there. What can I do for you?",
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
			if player:getStorageValue(Storage.Quest.U8_7.JackFutureQuest.Mother) == 1 and (player:getStorageValue(Storage.Quest.U8_7.JackFutureQuest.Sister)) < 1 then
				npcHandler:say("Why are you asking, he didn't get himself into something again did he?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			end
		end
	elseif MsgContains(message, "spectulus") then
		if npcHandler:getTopic(playerId) == 3 then
			npcHandler:say("Spelltolust?! That sounds awfully nasty! What was he doing there - are you telling me he lived an alternate life and he didn't even tell {mother}?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"I knew it! He likes taking extended walks outside, leaving all the cleaning to me - especially when he is working on this sculpture, this... 'thing' he tries to create. ...",
				"What did he do? Since you look like a guy from the city, I bet he went to Edron in secrecy or something like that, didn't he? And you are here because of that?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("What?! And what did he do there? Who did he visit there?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif npcHandler:getTopic(playerId) == 4 then
			npcHandler:say({
				"Yesss! So this time he will get it for a change! And he lived there...? He helped whom? Ha! He won't get away this time! What did he do there? I see... interesting! ...",
				"Wait till mother hears that! Oh he will be in for a surprise, I can tell you that. Ma!! Maaaaa!!",
			}, npc, creature)
			npcHandler:setTopic(playerId, 0)
			player:setStorageValue(Storage.Quest.U8_7.JackFutureQuest.Sister, 1)
			player:setStorageValue(Storage.Quest.U8_7.JackFutureQuest.QuestLine, 6)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
