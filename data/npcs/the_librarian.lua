local npcHandler = npc("The Librarian", {
	outfit = { look = 1065 },
	still = true,
	says = {
		"I really have to find this scroll. Where did I put it?",
		"Too much dust here. I should tidy up on occasion.",
		"Someone opened the Grimoire of Flames without permission. Egregious!",
	},
	shop = {
		{ "book", id = 2840, buy = 30 },
		{ "book", id = 2841, buy = 30 },
		{ "book", id = 2845, buy = 30 },
		{ "book", id = 2847, buy = 30 },
		{ "book", id = 51759, buy = 100 },
		{ "Inkwell black", id = 28568, sell = 720 },
		{ "black book", id = 2838, buy = 20 },
		{ "blue book", id = 2844, sell = 40 },
		{ "book page", sell = 640 },
		{ "brown book", id = 2837, buy = 20 },
		{ "bunch of reed", sell = 25 },
		{ "document", id = 2834, buy = 20 },
		{ "gemmed book", id = 2842, sell = 150 },
		{ "glowing rune", sell = 350 },
		{ "book", id = 2846, sell = 30 },
		{ "greeting card", buy = 40 },
		{ "grey small book", id = 2839, buy = 20 },
		{ "inkwell", buy = 20, sell = 9 },
		{ "orange book", id = 2843, sell = 60 },
		{ "parchment", id = 2814, buy = 15, sell = 6 },
		{ "parchment", id = 2835, buy = 15 },
		{ "quill", sell = 1100 },
		{ "scroll", id = 2815, buy = 10 },
		{ "silken bookmark", sell = 1300 },
		{ "valentine's card", buy = 40 },
	},
	messages = {
		greet = "Greetings, dear guest. If you are interested in paperware such as books or scrolls, ask me for a trade.",
		walkaway = "Well, bye then.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "ring") then
		if player:getStorageValue(Storage.Quest.U12_20.KilmareshQuest.Fourth.Moe) == 5 then
			npcHandler:say({
				"To extract memories from the ring, you have to enter a trance-like state with the help of a hallucinogen. Like this you can see all memories that are stored in the ring. Ask Faloriel for a respective potion. ...",
				"Drink it while wearing the ring in the Temple of Bastesh and say: 'Sa Katesa Tarsani na'. If the legends are true you will be able to take memories with you in the form of memory shards.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U12_20.KilmareshQuest.Fifth.Memories, 1)
			player:setStorageValue(Storage.Quest.U12_20.KilmareshQuest.Fifth.MemoriesShards, 0)
			player:setStorageValue(Storage.Quest.U12_20.KilmareshQuest.Fourth.Moe, 6)
		else
			npcHandler:say("You don't need any instructions about the ring right now.", npc, creature)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
