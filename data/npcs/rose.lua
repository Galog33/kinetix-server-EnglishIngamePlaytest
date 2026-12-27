local npcHandler = npc("Rose", {
	job = "banker",
	outfit = { look = 136, head = 79, body = 77, legs = 112, feet = 116 },
	shop = {
		{ "exotic flowers", buy = 300 },
		{ "flower bowl", buy = 6 },
		{ "god flowers", buy = 5 },
		{ "honey flower", buy = 5 },
		{ "indoor plant kit", id = 2982, buy = 8 },
		{ "potted flower", buy = 5 },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "Hydra Tongue") then
		npcHandler:say("Do you want to buy a Hydra Tongue for 100 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:getMoney() + player:getBankBalance() >= 100 then
				player:removeMoneyBank(100)
				npcHandler:say("Here you are. A Hydra Tongue!", npc, creature)
				player:addItem(7250, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Then not.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
