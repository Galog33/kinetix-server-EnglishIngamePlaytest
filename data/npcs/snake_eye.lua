local npcHandler = npc("Snake Eye", {
	outfit = { look = 73, head = 20, body = 30, legs = 40, feet = 50, addons = 1 },
	shop = {
		{ "brown bread", buy = 4 },
		{ "fish", buy = 5 },
		{ "meat", buy = 6 },
		{ "mug of beer", id = 2880, buy = 5, count = 3 },
		{ "mug of wine", id = 2880, buy = 6, count = 2 },
		{ "vial of beer", id = 2874, buy = 5, count = 3 },
		{ "vial of wine", id = 2874, buy = 6, count = 2 },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "package for rashid") then
		if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) >= 1 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) < 3 then
			npcHandler:say("So you're the delivery boy? Go ahead, but I warn you, it's quite heavy. You can take it from the box over there.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02, 3)
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "documents") then
		if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04) == 1 then
			player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission04, 2)
			npcHandler:say("Funny thing that everyone thinks we have forgers for fake documents here. But no, we don't. The best forger is old Ahmet in Ankrahmun.", npc, creature)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
