local npcHandler = npc("Beatrice", {
	job = "banker",
	outfit = { look = 136, head = 96, body = 103, legs = 69, feet = 95 },
	says = { "Selling general goods and paperware! Come to my shop!" },
	shop = {
		{ "basket", buy = 6 },
		{ "blue backpack", buy = 20 },
		{ "blue bag", buy = 5 },
		{ "bottle", buy = 3 },
		{ "bucket", buy = 4 },
		{ "candelabrum", buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", buy = 280, sell = 75 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "hand auger", buy = 25 },
		{ "inkwell", sell = 8 },
		{ "lamp", buy = 8 },
		{ "machete", buy = 35, sell = 6 },
		{ "mirror", sell = 10 },
		{ "net", id = 31489, buy = 50 },
		{ "pick", buy = 50, sell = 15 },
		{ "present", id = 2856, buy = 10 },
		{ "rope", buy = 50, sell = 15 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shovel", buy = 50, sell = 8 },
		{ "sickle", sell = 3 },
		{ "torch", buy = 2 },
		{ "watch", buy = 20, sell = 6 },
		{ "waterball", id = 893, buy = 222 },
		{ "wooden hammer", sell = 15 },
		{ "worm", buy = 1 },
	},
	messages = {
		farewell = "See you later, |PLAYERNAME|.",
		walkaway = "See you later, |PLAYERNAME|.",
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
