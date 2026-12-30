local npcHandler = npc("Bertha", {
	job = "banker",
	outfit = { look = 140, head = 57, body = 97, legs = 116, feet = 99 },
	says = { "Hey there, need some general goods or paperware?" },
	shop = {
		{ "basket", buy = 6 },
		{ "black book", id = 2838, buy = 15 },
		{ "blue book", id = 2844, sell = 20 },
		{ "bottle", buy = 3 },
		{ "brown book", id = 2837, buy = 15 },
		{ "bucket", buy = 4 },
		{ "candelabrum", buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", buy = 280, sell = 75 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "cup", id = 2881, buy = 2 },
		{ "document", id = 2834, buy = 12 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "fur backpack", buy = 20 },
		{ "fur bag", buy = 5 },
		{ "gemmed book", id = 2842, sell = 100 },
		{ "green book", id = 2846, sell = 15 },
		{ "greeting card", buy = 30 },
		{ "grey small book", id = 2839, buy = 15 },
		{ "hand auger", buy = 25 },
		{ "inkwell", buy = 10, sell = 8 },
		{ "jug", id = 2882, buy = 10 },
		{ "machete", buy = 35, sell = 6 },
		{ "mug", buy = 4 },
		{ "net", id = 31489, buy = 50 },
		{ "orange book", id = 2843, sell = 30 },
		{ "parchment", id = 2814, buy = 8, sell = 5 },
		{ "parchment", id = 2835, buy = 8 },
		{ "pick", buy = 50, sell = 15 },
		{ "plate", buy = 6 },
		{ "present", id = 2856, buy = 10 },
		{ "rope", buy = 50, sell = 15 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shovel", buy = 50, sell = 8 },
		{ "torch", buy = 2 },
		{ "valentine's card", buy = 30 },
		{ "watch", buy = 20, sell = 6 },
		{ "wooden hammer", sell = 15 },
		{ "worm", buy = 1 },
	},
	messages = {
		greet = "Oh, please come in, |PLAYERNAME|. What can I do for you? If you need adventure equipment, ask me for a {trade}.",
		farewell = "Good bye, |PLAYERNAME|.",
		walkaway = "Good bye, |PLAYERNAME|.",
		trade = "Of course, just browse through my wares. {Footballs} have to be purchased separately.",
	},
	answers = {
		{ "equipment", text = "I sell equipment for your adventure! Just ask me for a {trade} to see my wares." },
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
