local function endConversationWithDelay(npcHandler, npc, creature)
	addEvent(function()
		npcHandler:unGreet(npc, creature)
	end, 1000)
end

local npcHandler = npc("Maryza", {
	job = "banker",
	outfit = { look = 160, head = 41, body = 51, legs = 70, feet = 95 },
	shop = {
		{ "bread", buy = 4 },
		{ "brown bread", buy = 3 },
		{ "cheese", buy = 6 },
		{ "cookie", buy = 2 },
		{ "ham", buy = 8 },
		{ "meat", buy = 5 },
		{ "roll", buy = 2 },
	},
	messages = {
		farewell = "Good bye!",
	},
})

local function greetCallback(npc, creature, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not MsgContains(message, "hi maryza") then
		endConversationWithDelay(npcHandler, npc, creature)
		return false
	end

	npcHandler:say("Welcome to the Jolly Axeman, |PLAYERNAME|. Have a good time and eat some food!", npc, creature)
	npcHandler:setInteraction(npc, creature)

	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "cookbook") then
		if player:getStorageValue(Storage.MaryzaCookbook) ~= 1 then
			npcHandler:say("The cookbook of the famous dwarven kitchen. You're lucky. I have a few copies on sale. Do you like one for 150 gold?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("I'm sorry but I sell only one copy to each customer. Otherwise they would have been sold out a long time ago.", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			if not player:removeMoneyBank(150) then
				npcHandler:say("No gold, no sale, that's it.", npc, creature)
				return true
			end

			npcHandler:say("Here you are. Happy cooking!", npc, creature)
			player:setStorageValue(Storage.MaryzaCookbook, 1)
			player:addItem(3234, 1)
		elseif MsgContains(message, "no") then
			npcHandler:say("I have but a few copies, anyway.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:answers({
	-- Greeting
	{ "hi maryza", run = greetCallback },
})
