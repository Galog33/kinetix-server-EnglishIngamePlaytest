local npcHandler = npc("Liane", {
	outfit = { look = 136, head = 77, body = 98, legs = 79, feet = 114 },
	says = {
		"Welcome to the post office!",
		"Hey, send a letter to your friend now and then. Keep in touch, you know.",
		"If you need help with letters or parcels, just ask me. I can explain everything.",
		"No, no, no, there IS no parcel bug, I'm telling you!",
	},
	shop = {
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "letter", id = 3505, buy = 5, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 1 } },
		{ "parcel", id = 3503, buy = 15 },
		{ "parcel", id = 3503, buy = 10, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 1 } },
	},
	messages = {
		greet = "Hello. How may I help you |PLAYERNAME|? Ask me for a trade if you want to buy something. I can also explain the {mail} system.",
		farewell = "It was a pleasure to help you, |PLAYERNAME|.",
		walkaway = "It was a pleasure to help you, |PLAYERNAME|.",
		trade = "Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "measurements") then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 1 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsLiane) ~= 1 then
			npcHandler:say("I have more urgent problem to attend then that. Those hawks are hunting my carrier pigeons. Bring me 12 arrows and I'll see if I have the time for this nonsense. Do you have 12 arrows with you? ", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("...", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if player:removeItem(3447, 12) then
				npcHandler:say("Great! Now I'll teach them a lesson ... For those measurements ... <tells you her measurements> ", npc, creature)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
				player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsLiane, 1)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Oh, you don't have it.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
