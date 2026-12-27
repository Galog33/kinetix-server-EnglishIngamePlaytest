local npcHandler = npc("Gnomux", {
	outfit = { look = 493, head = 12, body = 82, legs = 39, feet = 114 },
	shop = {
		{ id = 19214, buy = 250 },
		{ id = 19205, buy = 150 },
		{ id = 19219, buy = 100 },
		{ id = 19207, buy = 250 },
		{ id = 19203, buy = 150 },
		{ id = 19206, buy = 500 },
		{ id = 19204, buy = 150 },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "job") then
		npcHandler:say("I'm responsible for resupplying foolish adventurers with equipment that they may have lost. If you're one of them, just ask me about a {trade}. ", npc, creature)
	end

	if MsgContains(message, "gnome") then
		npcHandler:say("What could I say about gnomes that anyone would not know? I mean, we're interesting if not fascinating, after all.", npc, creature)
	end

	if MsgContains(message, "spike") then
		npcHandler:say({ "I came here as a crystal farmer and know the Spike all the way back to when it was a little baby crystal. I admit I feel a little fatherly pride in how big and healthy it has become.", "When most other crystal experts left for new assignments, I decided to stay and help here a bit." }, npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
