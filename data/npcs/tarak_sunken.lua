local npcHandler = npc("Tarak (Sunken)", {
	name = "Tarak",
	job = "sailor",
	outfit = { look = 153, head = 115, body = 31, legs = 66, feet = 97 },
	messages = {
		greet = "Want to go back to Yalahar? Just ask me for a free {passage}.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "passage") then
		npcHandler:say("Do you want to go back to {Yalahar}?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			local destination = Position(32916, 31199, 7)
			Player(creature):teleportTo(destination)
			destination:sendMagicEffect(CONST_ME_TELEPORT)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
