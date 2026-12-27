local HiddenThreats = Storage.Quest.U11_50.HiddenThreats

local npcHandler = npc("Corym Worker (2)", {
	name = "Corym Worker",
	outfit = { look = 533, legs = 115 },
	messages = {
		farewell = "Good bye, |PLAYERNAME|.",
	},
})

local function greetCallback(npc, creature, message)
	local player = Player(creature)

	if player:getStorageValue(HiddenThreats.CorymRescued03) < 0 then
		npcHandler:setMessage(MESSAGE_GREET, {
			"Every man is the architect of his own fortune. The times of {repression} are finally over.",
		})
	else
		npcHandler:setMessage(MESSAGE_GREET, "We need weapons to overcome our situation.")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "repression") then
		npcHandler:say({
			"We need weapons to overcome our situation.",
		}, npc, creature)
		if player:getStorageValue(HiddenThreats.CorymRescued03) < 0 then
			player:setStorageValue(HiddenThreats.CorymRescueMission, player:getStorageValue(HiddenThreats.CorymRescueMission) + 1)
			player:setStorageValue(HiddenThreats.CorymRescued03, 1)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
