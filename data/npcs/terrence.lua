local npcHandler = npc("Terrence", {
	outfit = { look = 131, head = 57, body = 28, legs = 28, feet = 51, addons = 1 },
	messages = {
		greet = " Hey there, you are surely interested in helping the Rathleton city guard, right? Right - especially now since the dreaded minotaurs gain more ground every day.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "manway") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission16) == 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission17) < 1 then
			npcHandler:say("I'm not allowed to let just anyone pass. If you have proven your willingness and effort to participate in the fighting, I'm allowed to let you pass.", npc, creature)
			npcHandler:setTopic(playerId, 1)
		else
			npcHandler:say("Ahhhhhhhh! ", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "effort") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("You fought hard enough against the minotaurs. Since you've shown so much effort in our war, I'll let you pass through the gate.", npc, creature)
		player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission17, 1)
		player:setStorageValue(Storage.Quest.U10_50.DarkTrails.DoorHideout, 1)
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
