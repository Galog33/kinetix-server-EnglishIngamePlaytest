local HiddenThreats = Storage.Quest.U11_50.HiddenThreats

local npcHandler = npc("Corym Worker (4)", {
	name = "Corym Worker",
	outfit = { look = 533, legs = 115 },
	messages = {
		farewell = "Good bye, |PLAYERNAME|.",
	},
})

local function greetCallback(npc, creature, message)
	local player = Player(creature)

	if player:getStorageValue(HiddenThreats.CorymRescued06) < 0 then
		npcHandler:setMessage(MESSAGE_GREET, {
			"Every man is the architect of his own fortune. I want to see the daylight again! Just smell fresh air.",
		})
		player:setStorageValue(HiddenThreats.CorymRescueMission, player:getStorageValue(HiddenThreats.CorymRescueMission) + 1)
		player:setStorageValue(HiddenThreats.CorymRescued06, 1)
	else
		npcHandler:setMessage(MESSAGE_GREET, "Every man is the architect of his own fortune. I want to see the daylight again! Just smell fresh air.")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	--local player = Player(creature)

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
