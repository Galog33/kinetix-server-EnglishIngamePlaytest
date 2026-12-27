local npcHandler = npc("Gruffy", {
	-- ASSUMED(15.40): the sources do not show the clothes
	outfit = { look = 160, head = 96, body = 97, legs = 115, feet = 115 },
	walks = { squares = 1 },
	messages = {
		greet = "What? Oh, hello. Need {help} with the {vat}, or do you want to go back to {Thais}?",
		farewell = "Hmpf.",
		walkaway = "Hmpf.",
	},
})

-- ASSUMED(15.40): his words
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player or not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	local playerId = player:getId()
	if MsgContains(message, "thais") then
		npcHandler:say("Do you want to go back to Thais?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "vat") or MsgContains(message, "help") or MsgContains(message, "berr") then
		npcHandler:say("Use your berries on the moulds in the north. When the vat is full, tread them! Sometimes it needs sugar from the east side or water from the fountains in the west. " .. Vintage.quest:progress() .. " of " .. Vintage.config.needed .. " vats are done.", npc, creature)
	elseif npcHandler:getTopic(playerId) == 1 then
		npcHandler:setTopic(playerId, 0)
		if MsgContains(message, "yes") then
			player:teleportTo(Vintage.config.thais)
			Vintage.config.thais:sendMagicEffect(CONST_ME_TELEPORT)
		else
			npcHandler:say("Back to work, then!", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
