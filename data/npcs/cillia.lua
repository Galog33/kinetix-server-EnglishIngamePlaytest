local npcHandler = npc("Cillia", {
	job = "banker",
	outfit = { look = 137, head = 115, body = 94, legs = 78, feet = 114 },
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "yes") then
		local player = Player(creature)
		if not player:removeMoneyBank(50) then
			npcHandler:say("The exhibition is not for free. You have to pay 50 Gold to get in. Next please!", npc, creature)
			return true
		end

		npcHandler:say("And here we go!", npc, creature)
		player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
		local exhibitionPosition = Position(32390, 32195, 8)
		player:teleportTo(exhibitionPosition)
		exhibitionPosition:sendMagicEffect(CONST_ME_TELEPORT)
	else
		npcHandler:say("Then not.", npc, creature)
	end
	npcHandler:removeInteraction(npc, creature)
	npcHandler:resetNpc(npc, creature)
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
