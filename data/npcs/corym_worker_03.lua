local HiddenThreats = Storage.Quest.U11_50.HiddenThreats

local npcHandler = npc("Corym Worker (3)", {
	name = "Corym Worker",
	job = "trader",
	outfit = { look = 533, legs = 115 },
	messages = {
		farewell = "Good bye, |PLAYERNAME|.",
	},
})

local function greetCallback(npc, creature, message)
	local player = Player(creature)

	if player:getStorageValue(HiddenThreats.CorymRescued04) < 0 then
		npcHandler:setMessage(MESSAGE_GREET, {
			"My hero! A friend of mine sent you to liberate me? A true friend! I am poor but nevertheless I give you this as little reward.",
		})
		player:setStorageValue(HiddenThreats.CorymRescueMission, player:getStorageValue(HiddenThreats.CorymRescueMission) + 1)
		player:setStorageValue(HiddenThreats.CorymRescued04, 1)
		player:addItem(3032, 1)
	else
		npcHandler:setMessage(MESSAGE_GREET, "My hero! A friend of mine sent you to liberate me? A true friend!")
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
