local npcHandler = npc("Shiantis", {
	job = "banker",
	outfit = { look = 136, body = 36, legs = 13, feet = 76 },
	says = { "Containers, decoration and general goods, all here!" },
	shop = {
		{ "basket", buy = 6 },
		{ "birdcage kit", id = 2976, buy = 50 },
		{ "black book", id = 2838, buy = 15 },
		{ "blue book", id = 2844, sell = 20 },
		{ "bottle", buy = 3 },
		{ "brown book", id = 2837, buy = 15 },
		{ "bucket", buy = 4 },
		{ "candelabrum", buy = 8 },
		{ "candlestick", buy = 2 },
		{ "chimney kit", id = 7861, buy = 200 },
		{ "closed trap", buy = 280, sell = 75 },
		{ "coal basin kit", id = 3510, buy = 25 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "cuckoo clock", id = 2664, buy = 40 },
		{ "document", id = 2834, buy = 12 },
		{ "empty goldfish bowl", buy = 50 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "gemmed book", id = 2842, sell = 100 },
		{ "globe kit", id = 2979, buy = 50 },
		{ "green book", id = 2846, sell = 15 },
		{ "greeting card", buy = 30 },
		{ "grey small book", id = 2839, buy = 15 },
		{ "hand auger", buy = 25 },
		{ "inkwell", buy = 10, sell = 8 },
		{ "machete", buy = 35, sell = 6 },
		{ "net", id = 31489, buy = 50 },
		{ "orange book", id = 2843, sell = 30 },
		{ "oven kit", id = 6355, buy = 80 },
		{ "parchment", id = 2814, buy = 8, sell = 5 },
		{ "parchment", id = 2835, buy = 8 },
		{ "pendulum clock kit", id = 2445, buy = 75 },
		{ "pick", buy = 50, sell = 15 },
		{ "picture", id = 2639, buy = 50 },
		{ "picture", id = 2640, buy = 50 },
		{ "picture", id = 2641, buy = 50 },
		{ "present", id = 2856, buy = 10 },
		{ "red backpack", buy = 20 },
		{ "red bag", buy = 5 },
		{ "rocking horse kit", id = 2998, buy = 30 },
		{ "rope", buy = 50, sell = 15 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shovel", buy = 50, sell = 8 },
		{ "table lamp kit", id = 2935, buy = 35 },
		{ "telescope kit", id = 3485, buy = 70 },
		{ "torch", buy = 2 },
		{ "valentine's card", buy = 30 },
		{ "vial", sell = 5 },
		{ "vial of oil", id = 2874, buy = 20, count = 7 },
		{ "wall mirror", id = 2638, buy = 40 },
		{ "wall mirror", id = 2632, buy = 40 },
		{ "wall mirror", id = 2635, buy = 40 },
		{ "watch", buy = 20, sell = 6 },
		{ "water pipe", buy = 40 },
		{ "wooden hammer", sell = 15 },
		{ "worm", buy = 1 },
	},
	messages = {
		greet = "Oh, please come in, |PLAYERNAME|. What can I do for you? If you need adventure equipment, ask me for a {trade}.",
		farewell = "Good bye, |PLAYERNAME|.",
		walkaway = "Good bye, |PLAYERNAME|.",
		trade = "Of course, just browse through my wares.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "football") then
		npcHandler:say("Do you want to buy a football for 111 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local player = Player(creature)
			if player:getMoney() + player:getBankBalance() >= 111 then
				npcHandler:say("Here it is.", npc, creature)
				player:addItem(2990, 1)
				player:removeMoneyBank(111)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
