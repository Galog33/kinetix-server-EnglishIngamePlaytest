local npcHandler = npc("Kroox", {
	outfit = { look = 160, body = 120, legs = 82, feet = 95 },
	shop = {
		{ "battle shield", sell = 95 },
		{ "brass armor", buy = 450, sell = 150 },
		{ "brass helmet", buy = 120, sell = 30 },
		{ "brass legs", buy = 195, sell = 49 },
		{ "brass shield", buy = 65, sell = 25 },
		{ "carlin sword", buy = 473, sell = 118 },
		{ "chain armor", buy = 200, sell = 70 },
		{ "chain helmet", buy = 52, sell = 17 },
		{ "chain legs", buy = 80, sell = 25 },
		{ "coat", buy = 8, sell = 1 },
		{ "copper shield", sell = 50 },
		{ "devil helmet", sell = 450 },
		{ "doublet", buy = 16, sell = 3 },
		{ "dwarven shield", buy = 500, sell = 100 },
		{ "iron helmet", buy = 390, sell = 150 },
		{ "jacket", buy = 12, sell = 1 },
		{ "knight legs", sell = 375 },
		{ "leather armor", buy = 35, sell = 12 },
		{ "leather boots", buy = 10, sell = 2 },
		{ "leather helmet", buy = 12, sell = 4 },
		{ "leather legs", buy = 10, sell = 9 },
		{ "legion helmet", sell = 22 },
		{ "plate armor", buy = 1200, sell = 400 },
		{ "plate legs", sell = 115 },
		{ "plate shield", buy = 125, sell = 45 },
		{ "scale armor", buy = 260, sell = 75 },
		{ "small axe", sell = 5 },
		{ "soldier helmet", buy = 110, sell = 16 },
		{ "steel helmet", buy = 580, sell = 293 },
		{ "steel shield", buy = 240, sell = 80 },
		{ "studded armor", buy = 90, sell = 25 },
		{ "studded helmet", buy = 63, sell = 20 },
		{ "studded legs", buy = 50, sell = 15 },
		{ "studded shield", buy = 50, sell = 16 },
		{ "viking helmet", buy = 265, sell = 66 },
		{ "viking shield", buy = 260, sell = 85 },
		{ "warrior helmet", sell = 696 },
		{ "wooden shield", buy = 15, sell = 5 },
	},
	messages = {
		greet = "Welcome to Kroox Quality Armor, |PLAYERNAME|! Wanna take a look, ask me for a trade.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "sam sent me") or MsgContains(message, "sam send me") then
		if player:getStorageValue(Storage.Quest.U7_5.SamsOldBackpack.SamsOldBackpackNpc) == 1 then
			npcHandler:say({
				"Oh, so its you, he wrote me about? Sadly I have no dwarven armor in stock. But I give you the permission to retrive one from the mines. ...",
				"The problem is, some giant spiders made the tunnels where the storage is their new home. Good luck.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U7_5.SamsOldBackpack.SamsOldBackpackNpc, 2)
			player:setStorageValue(Storage.Quest.U7_5.SamsOldBackpack.SamsOldBackpackDoor, 1)
		end
	elseif message == "lokurs measurements" then
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 7 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsKroox) ~= 1 then
			npcHandler:say("Hm, well I guess its ok to tell you ... <tells you about Lokurs measurements> ", npc, creature)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsKroox, 1)
		else
			npcHandler:say("...", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
