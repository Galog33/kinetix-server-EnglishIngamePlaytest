local npcHandler = npc("Skjaar", {
	job = "banker",
	outfit = { look = 9 },
	messages = {
		greet = "Another creature who believes thinks physical strength is more important than wisdom! Why are you disturbing me?",
		farewell = "Farewell, |PLAYERNAME|!",
		walkaway = "Run away, unworthy |PLAYERNAME|!",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "mountain", text = "Hundreds of years my master's castle stood on the top of this mountain. Now there is a volcano." },
		{ "volcano", text = "I can still feel the magical energy in the volcano." },
		{ "master", text = "If you are one of his followers, you need not ask about him, for you will know. And if you aren't, you are not worthy anyway!" },
		{ "castle", text = "The castle was destroyed when my master tried to summon a nameless creature. All that is left is this volcano." },
		{ "crypt", text = "Here lies my master. Only his closest followers may enter." },
		{ "name", text = "I am Skjaar the Mage, master of all spells." },
		{ "time", text = "To those who have lived for a thousand years time holds no more terror." },
		{ "door", text = "This door seals a crypt." },
		{ "job", text = "Once I was the master of all mages, but now I only protect this crypt." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "key") then
		npcHandler:say("I will give the key to the crypt only to the closest followers of my master. Would you like me to test you?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Before we start I must ask you for a small donation of 1000 gold coins. Are you willing to pay 1000 gold coins for the test?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 2 then
		if player:removeMoneyBank(1000) then
			npcHandler:say("All right then. Here comes the first question. What was the name of Dago's favourite pet?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		else
			npcHandler:say("You don't have enough money", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "redips") and npcHandler:getTopic(playerId) == 3 then
		npcHandler:say("Perhaps you knew him after all. Tell me - how many fingers did he have when he died?", npc, creature)
		npcHandler:setTopic(playerId, 4)
	elseif MsgContains(message, "7") and npcHandler:getTopic(playerId) == 4 then
		npcHandler:say("Also true. But can you also tell me the colour of the deamons in which master specialized?", npc, creature)
		npcHandler:setTopic(playerId, 5)
	elseif MsgContains(message, "black") and npcHandler:getTopic(playerId) == 5 then
		npcHandler:say("It seems you are worthy after all. Do you want the key to the crypt?", npc, creature)
		npcHandler:setTopic(playerId, 6)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 6 then
		npcHandler:say("Here you are", npc, creature)
		local key = player:addItem(2970, 1)
		if key then
			key:setActionId(3142)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
