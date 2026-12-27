local npcHandler = npc("Pemaret", {
	job = "sailor",
	outfit = { look = 128, head = 79, body = 10, legs = 126, feet = 126 },
	shop = {
		{ "fish", buy = 5 },
		{ "green perch", sell = 100 },
		{ "marlin", sell = 800 },
		{ "northern pike", sell = 100 },
		{ "rainbow trout", sell = 100 },
		{ "shimmer swimmer", sell = 3000 },
	},
	messages = {
		greet = "Greetings, young man. Looking for a passage or some fish, |PLAYERNAME|?",
		farewell = "Good bye, |PLAYERNAME|.",
		walkaway = "Good bye.",
	},
	answers = {
		{
			"edron",
			text = "Do you seek a passage to Edron for |TRAVELCOST|?",
			cost = 20,
			discount = "postman",
			yes = { travel = Position(33176, 31764, 6) },
			no = "Maybe later.",
		},
		{
			"eremo",
			text = "Do you seek a passage to Eremo for |TRAVELCOST|?",
			cost = 0,
			discount = "postman",
			yes = { travel = Position(33314, 31883, 7) },
			no = "Maybe later.",
		},
		-- Kick
		{ "kick", kicks = { Position(33293, 31957, 6), Position(33294, 31955, 6), Position(33294, 31958, 6) } },
		{ "job", text = "I'm a fisherman and I take along people to Edron. You can also buy some fresh fish." },
		{ "captain", text = "I'm a fisherman and I take along people to Edron. You can also buy some fresh fish." },
		{ "fish", text = "My fish is of the finest quality you could find. Ask me for a trade to check for yourself." },
		{ "cormaya", text = "It's a lovely and peaceful isle. Did you already visit the nice sandy beach?" },
		{ "name", text = "My name is Pemaret, the fisherman." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "marlin") then
		if player:getStorageValue(Storage.Quest.U7_8.MarlinTrophy) < 1 then
			if player:getItemCount(901) > 0 then
				npcHandler:say("WOW! You have a marlin!! I could make a nice decoration for your wall from it. May I have it?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			end
		end
	elseif MsgContains(message, "yes") and npcHandler:getTopic(playerId) == 1 and player:getStorageValue(Storage.Quest.U7_8.MarlinTrophy) < 1 then
		if player:removeItem(901, 1) then
			npcHandler:say("Yeah! Now let's see... <fumble fumble> There you go, I hope you like it!", npc, creature)
			player:addItem(902, 1)
			player:setStorageValue(Storage.Quest.U7_8.MarlinTrophy, 1)
		else
			npcHandler:say("You don't have the fish.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	if MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Then no.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
