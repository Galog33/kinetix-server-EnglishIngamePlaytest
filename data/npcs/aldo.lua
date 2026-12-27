local npcHandler = npc("Aldo", {
	outfit = { look = 128, head = 40, body = 37, legs = 116, feet = 95 },
	shop = {
		{ "brass helmet", buy = 120, sell = 30 },
		{ "brass legs", buy = 195, sell = 49 },
		{ "chain helmet", buy = 52, sell = 17 },
		{ "chain legs", buy = 80, sell = 25 },
		{ "iron helmet", buy = 390, sell = 150 },
		{ "leather boots", buy = 10, sell = 2 },
		{ "leather helmet", buy = 12, sell = 4 },
		{ "leather legs", buy = 10, sell = 9 },
		{ "legion helmet", sell = 22 },
		{ "plate legs", sell = 115 },
		{ "sandals", buy = 2 },
		{ "small axe", sell = 5 },
		{ "soldier helmet", buy = 110, sell = 16 },
		{ "steel helmet", buy = 580, sell = 293 },
		{ "studded helmet", buy = 63, sell = 20 },
		{ "studded legs", buy = 50, sell = 15 },
		{ "viking helmet", buy = 265, sell = 66 },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if table.contains({ "soft boots", "repair", "soft", "boots" }, message) then
		npcHandler:say("Do you want to repair your worn soft boots for 10000 gold coins?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		if player:getItemCount(6530) == 0 then
			npcHandler:say("Sorry, you don't have the item.", npc, creature)
			return true
		end

		if not player:removeMoneyBank(10000) then
			npcHandler:say("Sorry, you don't have enough gold.", npc, creature)
			return true
		end

		player:removeItem(6530, 1)
		player:addItem(6529, 1)
		npcHandler:say("Here you are.", npc, creature)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Ok then.", npc, creature)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
