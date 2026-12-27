local npcHandler, _, npcType = npc("Doctor Gnomedix", {
	outfit = { look = 493, head = 85, body = 85, legs = 85, feet = 85 },
	still = true,
})

npcType.onSay = function(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U9_60.BigfootsBurden.QuestLine) == 5 then
		npcHandler:setMessage(MESSAGE_GREET, "Stand still on the examination platform |PLAYERNAME|.")
		player:setStorageValue(Storage.Quest.U9_60.BigfootsBurden.QuestLine, 6)
	end
	npcHandler:onSay(npc, creature, type, message)
end
