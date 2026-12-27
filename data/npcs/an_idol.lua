local npcHandler = npc("An Idol", {
	outfit = { item = 15894 },
	still = true,
	trades = false,
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "VBOX") then
		npcHandler:say("J-T B^C J^BXT°", npc, creature)
		player:teleportTo(Position(32366, 32531, 8), false)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
