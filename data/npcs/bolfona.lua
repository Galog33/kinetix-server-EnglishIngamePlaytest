local npcHandler = npc("Bolfona", {
	outfit = { look = 160, head = 37, body = 16, legs = 54, feet = 114 },
	shop = {
		{ "bread", buy = 4 },
		{ "cheese", buy = 4 },
		{ "ham", buy = 8 },
		{ "meat", buy = 5 },
		{ "mug of beer", id = 2880, buy = 2, count = 3 },
	},
	messages = {
		walkaway = "See you my friend.",
		farewell = "See you my friend.",
		greet = "Are you talking to me? Well, go on chatting but don't expect an answer.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "chocolate cake") then
		if player:getStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.SweetAsChocolateCake) == 1 and player:getItemCount(8019) >= 1 then
			npcHandler:say("Is that for me?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.SweetAsChocolateCake) == 2 then
			npcHandler:say("So did you tell her that the cake came from me?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(8019, 1) then
				npcHandler:say("Err, thanks. I doubt it's from you. Who sent it?", npc, creature)
				npcHandler:setTopic(playerId, 2)
				player:setStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.SweetAsChocolateCake, 2)
			else
				npcHandler:say("Oh, I thought you have one.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "Frafnar") then
			npcHandler:say("Oh, Frafnar. That's so nice of him. I gotta invite him for a beer.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("Never heard that name. Well, I don't mind, thanks for the cake.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
