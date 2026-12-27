local npcHandler = npc("Sarina", {
	job = "banker",
	outfit = { look = 136, head = 41, body = 72, legs = 95, feet = 96 },
	says = { "General equipment and all sorts of goods. Visit my store!" },
	shop = {
		{ "basket", buy = 6 },
		{ "bottle", buy = 3 },
		{ "bucket", buy = 4 },
		{ "candelaburm", id = 2911, buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", buy = 280, sell = 75 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "cup", buy = 3 },
		{ "document", id = 2818, buy = 12 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "hand auger", buy = 25 },
		{ "machete", buy = 35, sell = 6 },
		{ "net", id = 31489, buy = 50 },
		{ "parchment", id = 2817, buy = 8 },
		{ "pick", buy = 50, sell = 15 },
		{ "plate", buy = 6 },
		{ "present", id = 3218, buy = 10 },
		{ "purple backpack", buy = 20 },
		{ "purple bag", buy = 5 },
		{ "rope", buy = 50, sell = 15 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shovel", buy = 50, sell = 8 },
		{ "torch", buy = 2 },
		{ "vial of oil", id = 2874, buy = 20, count = 7 },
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
