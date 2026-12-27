local npcHandler = npc("Shirith", {
	job = "banker",
	outfit = { look = 159, head = 59, body = 39, legs = 58, feet = 76 },
	messages = {
		greet = "Ashari |PLAYERNAME|.",
		walkaway = "Good bye!",
		farewell = "Good bye!",
	},
	answers = {
		{ "ashari", text = "Greetings, |PLAYERNAME|.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Good bye!.", parts = true },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "key") then
		npcHandler:say("Do you want to buy a key for 50 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local player = Player(creature)
			if player:getMoney() + player:getBankBalance() >= 50 then
				npcHandler:say("Here it is.", npc, creature)
				local key = player:addItem(2969, 1)
				if key then
					key:setActionId(3033)
				end
				player:removeMoneyBank(50)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
