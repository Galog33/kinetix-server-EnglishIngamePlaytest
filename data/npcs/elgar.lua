local npcHandler = npc("Elgar", {
	job = "banker",
	outfit = { look = 160, head = 77, body = 113, legs = 116, feet = 95 },
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	shop = {
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "parcel", id = 3503, buy = 15 },
	},
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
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
