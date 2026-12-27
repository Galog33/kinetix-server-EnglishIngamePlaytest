local npcHandler = npc("Altar", {
	outfit = { item = 43845 },
	still = true,
	messages = {
		greet = "Kneel before the all-devouring power of blooded decay.",
		walkaway = "Bye.",
		farewell = "Bye, |PLAYERNAME|.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	message = message:lower()
	if MsgContains(message, "kneel") then
		npcHandler:say("Prepare your offer and cling to the sanctitity of this place.", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "offer") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Five tainted hearts and five darklight hearts drowned in a worldly wealth of 50000000 gold pieces for the righteous. Are you prepared?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 2 then
		npcHandler:setTopic(playerId, 0)
		if player:getItemCount(43855) < 5 or player:getItemCount(43854) < 5 then
			npcHandler:say("Sorry, you don't have all items.", npc, creature)
			return true
		end

		if not player:removeMoneyBank(50000000) then
			npcHandler:say("Sorry, you don't have enough gold.", npc, creature)
			return true
		end

		if player:removeItem(43855, 5) and player:removeItem(43854, 5) then
			player:addItem(BAG_YOU_COVET, 1)
			npcHandler:say("Your sacrifice has been accepted, mortal. Embrace your reward!", npc, creature)
		end
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		npcHandler:say("Ok then not.", npc, creature)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
