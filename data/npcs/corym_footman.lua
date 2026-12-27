local HiddenThreats = Storage.Quest.U11_50.HiddenThreats

local npcHandler = npc("Corym Footman", {
	outfit = { look = 533, legs = 115 },
	messages = {
		farewell = "Good bye, |PLAYERNAME|.",
	},
})

local function greetCallback(npc, creature, message)
	local player = Player(creature)

	if player:getStorageValue(HiddenThreats.CorymRescued08) < 0 then
		npcHandler:setMessage(MESSAGE_GREET, {
			"Every man is the architect of his own fortune. We have nearly died of {hunger}.",
		})
	else
		npcHandler:setMessage(MESSAGE_GREET, "What we get to eat is really ridiculous.")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "hunger") then
		npcHandler:say({
			"What we get to eat is really ridiculous. Particularly in view of the fact that we should dig up an insane amount of ores.",
		}, npc, creature)
		if player:getStorageValue(HiddenThreats.CorymRescued08) < 0 then
			player:setStorageValue(HiddenThreats.CorymRescueMission, player:getStorageValue(HiddenThreats.CorymRescueMission) + 1)
			player:setStorageValue(HiddenThreats.CorymRescued08, 1)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
