local npcHandler = npc("Zebron", {
	job = "banker",
	outfit = { look = 128, head = 114, body = 18, legs = 71, feet = 128 },
	says = { "Hey mate, up for a game of dice?" },
	messages = {
		greet = "Greetings, high roller. So you care for a game, |PLAYERNAME|?",
		walkaway = "Hey, you can't leave. Luck is smiling on you. I can feel it!",
		farewell = "Hey, you can't leave, |PLAYERNAME|. Luck is smiling on you. I can feel it!",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 0 then
			npcHandler:say("Hmmm, would you like to play for {money} or for a chance to win your own {dice}?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 4 then
			if not player:removeMoneyBank(100) then
				npcHandler:say("I am sorry, but you don't have so much money.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				return false
			end

			npc:getPosition():sendMagicEffect(CONST_ME_CRAPS)
			local realRoll = math.random(30)
			local roll = math.random(5)
			if realRoll < 30 then
				npcHandler:say("Ok, here we go ... " .. roll .. "! You have lost. Bad luck. One more game?", npc, creature)
			else
				npcHandler:say("Ok, here we go ... 6! You have won a dice, congratulations. One more game?", npc, creature)
				player:addItem(5792, 1)
			end
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "game") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("So you care for a civilized game of dice?", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "money") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("I thought so. Okay, I will roll a dice. If it shows 6, you will get five times your bet. How much do you want to bet?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "dice") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Hehe, good choice. Okay, the price for this game is 100 gold pieces. I will roll a dice. If I roll a 6, you can have my dice. Agreed?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif tonumber(message) then
		local amount = tonumber(message)
		if amount < 1 or amount > 99 then
			npcHandler:say("I am sorry, but I accept only bets between 1 and 99 gold. I don't want to ruin you after all. How much do you want to bet?", npc, creature)
			npcHandler:setTopic(playerId, 3)
			return false
		end

		if not player:removeMoneyBank(amount) then
			npcHandler:say("I am sorry, but you don't have so much money.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return false
		end

		npc:getPosition():sendMagicEffect(CONST_ME_CRAPS)
		local roll = math.random(6)
		if roll < 6 then
			npcHandler:say("Ok, here we go ... " .. roll .. "! You have lost. Bad luck. One more game?", npc, creature)
		else
			npcHandler:say("Ok, here we go ... 6! You have won " .. amount * 5 .. ", congratulations. One more game?", npc, creature)
			player:addMoney(amount * 5)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") then
		npcHandler:say("Oh come on, don't be a child.", npc, creature)
		npcHandler:setTopic(playerId, 1)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
