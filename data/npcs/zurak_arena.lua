local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

local npcHandler = npc("Zurak (Arena)", {
	name = "Zurak",
	job = "sailor",
	outfit = { look = 114 },
	still = true,
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "trip") or MsgContains(message, "passage") then
		if player:getStorageValue(TheNewFrontier.Questline) >= 24 then
			npcHandler:say("You want trip to Izzle of Zzao?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("You need permission to travel to.", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("It'zz done your travel to.", npc, creature)
			local destination = Position(33158, 31227, 7)
			player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
			player:teleportTo(destination)
			destination:sendMagicEffect(CONST_ME_TELEPORT)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Zzoftzzkinzz zzo full of fear.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "hurry") or MsgContains(message, "job") then
		npcHandler:say("Me zzimple ferryman. I arrange {trip} to Zzao.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
