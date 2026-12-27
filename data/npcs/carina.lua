local npcHandler = npc("Carina", {
	job = "banker",
	outfit = { look = 138, head = 97, body = 70, legs = 94, feet = 76 },
	shop = {
		{ "bounty talisman", buy = 5000 },
		{ "golden amulet", buy = 6600 },
		{ "precious necklace", buy = 5000 },
		{ "ruby necklace", buy = 3560 },
		{ "wedding ring", buy = 990, sell = 100 },
	},
	messages = {
		greet = "Welcome, |PLAYERNAME|. I am looking forward to trade with you.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "precious necklace") then
		if player:getItemCount(7940) > 0 then
			npcHandler:say("Would you like to buy my precious necklace for 5000 gold?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "mouse") then
		npcHandler:say("Wha ... What??? Are you saying you've seen a mouse here??", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeMoneyBank(5000) then
				player:removeItem(7940, 1)
				player:addItem(7939, 1)
				npcHandler:say("Here you go kind sir.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 2 then
			if not player:removeItem(123, 1) then
				npcHandler:say("There is no mouse here! Stop talking foolish things about serious issues!", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return true
			end

			player:setStorageValue(Storage.Quest.U8_1.WhatAFoolishQuest.ScaredCarina, 1)
			npcHandler:say("IIIEEEEEK!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Thank goodness!", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
