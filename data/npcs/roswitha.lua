local npcHandler = npc("Roswitha", {
	outfit = { look = 138, head = 114, body = 118, legs = 113, feet = 3 },
	messages = {
		greet = "Hello, my lad. Sit down, have a drink, why don't you?",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "Harsin") then
		if player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission13) == 1 and player:getStorageValue(Storage.Quest.U10_50.DarkTrails.Mission14) < 1 then
			npcHandler:say("I'm sorry, but Harsin no longer lives here. He ordered a local named Quandon to transport all his stuff somewhere. I don't know where he moved, but Quandon should be able to help you with this information.", npc, creature)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.Mission14, 1)
			player:setStorageValue(Storage.Quest.U10_50.DarkTrails.DoorQuandon, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
