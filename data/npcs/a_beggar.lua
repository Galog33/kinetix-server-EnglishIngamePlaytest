local npcHandler = npc("A Beggar", {
	outfit = { look = 153, head = 39, body = 39, legs = 39, feet = 76 },
	messages = {
		greet = "Hi! What is it, what d'ye {want}?",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if MsgContains(message, "want") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission01) == 1 then
			npcHandler:setTopic(playerId, 1)
		end
		npcHandler:say("The guys from the magistrate sent you here, didn't they?", npc, creature)
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Thought so. You'll have to talk to the king though. The beggar king that is. The king does not grant an audience to just everyone. You know how those kings are, don't you? ... ",
				"However, to get an audience with the king, you'll have to help his subjects a bit. ... ",
				"His subjects that would be us, the poor, you know? ... ",
				"So why don't you show your dedication to the poor? Go and help Chavis at the poor house. He's collecting food for people like us. ... ",
				"If you brought enough of the stuff you'll see that the king will grant you entrance in his {palace}.",
			}, npc, creature, 100)
			npcHandler:setTopic(playerId, 0)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission01, 2) -- Mission 1 end
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission02, 1) -- Mission 2 start
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
