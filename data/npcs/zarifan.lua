local npcHandler = npc("Zarifan", {
	outfit = { look = 560 },
	says = {
		"<sigh> lost... word...",
		"<sigh> ohhhh.... memories...",
		"The secrets... too many... sleep...",
		"Loneliness...",
	},
	messages = {
		greet = "... ... hello...magic... words?",
	},
	answers = {
		{ "mission", text = "..what about {magic}.." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "magic") and player:getStorageValue(Storage.Quest.U10_10.TheGravediggerOfDrefia.Mission70) == 1 and player:getStorageValue(Storage.Quest.U10_10.TheGravediggerOfDrefia.Mission71) < 1 then
		npcHandler:say("...Tell me...the first... magic word.", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif npcHandler:getTopic(playerId) == 1 and MsgContains(message, "friendship") then
		npcHandler:say("Yes... YES... friendship... now... second word?", npc, creature)
		npcHandler:setTopic(playerId, 2)
	elseif npcHandler:getTopic(playerId) == 2 and MsgContains(message, "lives") then
		npcHandler:say("Yes... YES... friendship... lives... now third word?", npc, creature)
		npcHandler:setTopic(playerId, 3)
	elseif npcHandler:getTopic(playerId) == 3 and MsgContains(message, "forever") then
		npcHandler:say({
			"Yes... YES... friendship... lives... FOREVER. ...",
			"What you seek.... is buried. Beneath the sand. No graves. ...",
			"Between a triangle of big stones you must dig... in the eastern caves. ...",
			"And say hello... to... my old friend... Omrabas.",
		}, npc, creature)
		player:setStorageValue(Storage.Quest.U10_10.TheGravediggerOfDrefia.Mission71, 1)
	else
		npcHandler:say("...continue with your mission...", npc, creature)
	end
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
