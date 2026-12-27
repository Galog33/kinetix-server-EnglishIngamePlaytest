local npcHandler = npc("Bertram", {
	job = "trader",
	outfit = { look = 132, head = 57, body = 114, feet = 114 },
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "key") then
		if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission06) == 1 and player:getSex() == PLAYERSEX_FEMALE then
			local headItem = player:getSlotItem(CONST_SLOT_HEAD)
			if headItem and headItem.itemid == 3576 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Rank) == 5 then
				player:addItem(7934, 1)
				player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission06, 2)
				npcHandler:say(
					"Oh my! You look so great in your uniform! \z
				You archpostwomen are not only daring but also beautiful. \z
				Here take it, that's the key you wanted. Just promise to visit me now and then!",
					npc,
					creature
				)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
