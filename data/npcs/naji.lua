local npcHandler = npc("Naji", {
	job = "banker",
	outfit = { look = 129, head = 57, body = 113, legs = 95, feet = 113 },
	says = { "It's a wise idea to store your money in your bank account." },
	messages = {
		greet = "Welcome to the Tibian bank, |PLAYERNAME|! What can I do for you?",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Parse bank
	npc:parseBank(message, npc, creature, npcHandler)
	-- Parse guild bank
	npc:parseGuildBank(message, npc, creature, playerId, npcHandler)
	-- Normal messages
	npc:parseBankMessages(message, npc, creature, npcHandler)
	return true
end

npcHandler:setCallback(CALLBACK_GREET, NpcBankGreetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
