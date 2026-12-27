local npcHandler = npc("Nor", {
	job = "trader",
	outfit = { look = 143, head = 77, body = 113, legs = 19, feet = 116 },
	messages = {
		greet = "Psst, not that {loud}.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "crystal") then
		if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission08) == 2 then
			npcHandler:say("Here, take the memory crystal and leave immediately.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			player:addItem(7281, 1)
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission08, 3) -- Questlog The Ice Islands Quest, The Contact
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
