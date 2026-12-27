local npcHandler = npc("Eva", {
	job = "banker",
	outfit = { look = 136, head = 96, body = 98, legs = 95 },
	still = true,
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "name", text = "I am Eva." },
		{ "job", text = "I work in this bank. I can change money for you and help you with your bank account." },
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
