local npcHandler = npc("Karl", {
	job = "banker",
	outfit = { look = 128, head = 58, body = 49, legs = 70, feet = 115 },
	shop = {
		{ "bottle of whisper beer", buy = 80 },
		{ "mug of beer", id = 2880, buy = 20, count = 3 },
		{ "vial of beer", id = 2874, buy = 20, count = 3 },
	},
	messages = {
		walkaway = "Please come back, but don't tell others.",
		farewell = "Please come back, but don't tell others.",
		greet = "Pshhhht! Not that loud ... but welcome.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "army", text = "Their army is the tool of opression. Hunting down every alcohol smuggler they can get." },
		{ "women", text = "Their army is the tool of opression. Hunting down every alcohol smuggler they can get." },
		{ "hard stuff", text = "Todd took all the money we could gather to buy us the best stuff on the whole continent." },
		{ "headquarters", text = "Well it's more a hidden tavern, so to say." },
		{ "hugo", text = "I think Todd mentioned a Hugo once." },
		{ "job", text = "I am the responsible for our ... uhm ... resistance." },
		{ "saloon", text = "I am the responsible for our ... uhm ... resistance." },
		{ "welcome", text = "I am the responsible for our ... uhm ... resistance." },
		{ "karl", text = "Who told you that???" },
		{ "king", text = "I'm sure if the king learns about our tragedy, he will support us with alcohol." },
		{ "thais", text = "I'm sure if the king learns about our tragedy, he will support us with alcohol." },
		{ "alcohol", text = "Those crazy women forbid us alcohol in the city! Imagine that!" },
		{ "laws", text = "Those crazy women forbid us alcohol in the city! Imagine that!" },
		{ "needs", text = "Those crazy women forbid us alcohol in the city! Imagine that!" },
		{ "opression", text = "Those crazy women forbid us alcohol in the city! Imagine that!" },
		{ "name", text = "I won't tell you my name." },
		{ "news", text = "Some travelers from Edron told about a great treasure guarded by cruel demons in the dungeons there." },
		{ "rumors", text = "Some travelers from Edron told about a great treasure guarded by cruel demons in the dungeons there." },
		{ "eloise", text = "Well, shes not that bad ... but some of her laws are." },
		{ "queen", text = "Well, shes not that bad ... but some of her laws are." },
		{ "resistance", text = "We fight the opression of the males and male needs by the women. This is our secret headquarters." },
		{ "smuggler", text = "We collected money and hired one of the best smuggler in the whole land. His name is Todd." },
		{ "special", text = "Carlin is known for its evergreen plants which the local druids have grown." },
		{ "tavern", text = "Our offers are limited but here a man can buy what a man needs." },
		{ "tim", text = "Ah, Tim was such a ladies' man in his youth. He has broken many hearts and the women fainted on account of his kisses. Today they faint on account of his breath." },
		{ "todd", text = "A true fighter for malehood. He will bring us all the hard stuff from Thais and even contact the king there to support us." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "barrel") then
		if player:getStorageValue(Storage.Quest.U8_1.SecretService.AVINMission03) == 2 then
			npcHandler:say("Do you bring me a barrel of beer??", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "whisper beer") then
		if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.ReputationInSabrehaven) == 4 then
			npcHandler:say("Do you want to buy a bottle of our finest whisper beer for 80 gold?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(404, 1) then
				player:setStorageValue(Storage.Quest.U8_1.SecretService.AVINMission03, 3)
				npcHandler:say("Three cheers for the noble |PLAYERNAME|.", npc, creature)
			else
				npcHandler:say("You don't have any barrel of beer!", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.ReputationInSabrehaven) == 4 then
				if player:removeMoneyBank(80) then
					npcHandler:say("Here. Don't take it into the city though.", npc, creature)
					player:setStorageValue(Storage.Quest.U7_8.TheShatteredIsles.ReputationInSabrehaven, 5)
					player:addItem(6106, 1)
					npcHandler:setTopic(playerId, 0)
				else
					npcHandler:say("You don't have enough money.", npc, creature)
				end
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
