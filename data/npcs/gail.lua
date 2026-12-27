local npcHandler = npc("Gail", {
	outfit = { look = 140, head = 77, body = 82, legs = 71, feet = 114 },
	shop = {
		{ "bounty talisman", buy = 5000 },
		{ "amber with a bug", sell = 41000 },
		{ "amber with a dragonfly", sell = 56000 },
		{ "amber", sell = 20000 },
		{ "ancient coin", sell = 350 },
		{ "black pearl", buy = 560, sell = 280 },
		{ "blue crystal shard", sell = 1500 },
		{ "blue crystal splinter", sell = 400 },
		{ "bronze goblet", buy = 2000 },
		{ "brown crystal splinter", sell = 400 },
		{ "brown giant shimmering pearl", id = 282, sell = 3000 },
		{ "coral brooch", sell = 750 },
		{ "crunor idol", id = 30055, sell = 30000 },
		{ "cyan crystal fragment", sell = 800 },
		{ "dragon figurine", sell = 45000 },
		{ "gemmed figurine", sell = 3500 },
		{ "giant amethyst", sell = 60000 },
		{ "giant emerald", sell = 90000 },
		{ "giant ruby", sell = 70000 },
		{ "giant sapphire", sell = 50000 },
		{ "giant topaz", sell = 80000 },
		{ "gold ingot", sell = 5000 },
		{ "gold nugget", sell = 850 },
		{ "golden amulet", buy = 6600 },
		{ "golden goblet", buy = 5000 },
		{ "greater guardian gem", sell = 10000 },
		{ "greater marksman gem", sell = 10000 },
		{ "greater mystic gem", sell = 10000 },
		{ "greater sage gem", sell = 10000 },
		{ "green crystal fragment", sell = 800 },
		{ "green crystal shard", sell = 1500 },
		{ "green crystal splinter", sell = 400 },
		{ "green giant shimmering pearl", id = 281, sell = 3000 },
		{ "guardian gem", sell = 5000 },
		{ "lesser guardian gem", sell = 1000 },
		{ "lesser marksman gem", sell = 1000 },
		{ "lesser mystic gem", sell = 1000 },
		{ "lesser sage gem", sell = 1000 },
		{ "lion figurine", sell = 10000 },
		{ "marksman gem", sell = 5000 },
		{ "mystic gem", sell = 5000 },
		{ "onyx chip", sell = 400 },
		{ "opal", sell = 500 },
		{ "ornate locket", sell = 18000 },
		{ "prismatic quartz", sell = 450 },
		{ "red crystal fragment", sell = 800 },
		{ "ruby necklace", buy = 3560 },
		{ "sage gem", sell = 5000 },
		{ "silver goblet", buy = 3000 },
		{ "skull coin", sell = 12000 },
		{ "small amethyst", buy = 400, sell = 200 },
		{ "small diamond", buy = 600, sell = 300 },
		{ "small emerald", buy = 500, sell = 250 },
		{ "small enchanted amethyst", sell = 200 },
		{ "small enchanted emerald", sell = 250 },
		{ "small enchanted ruby", sell = 250 },
		{ "small enchanted sapphire", sell = 250 },
		{ "small ruby", buy = 500, sell = 250 },
		{ "small sapphire", buy = 500, sell = 250 },
		{ "small topaz", sell = 200 },
		{ "tiger eye", sell = 350 },
		{ "unicorn figurine", sell = 50000 },
		{ "violet crystal shard", sell = 1500 },
		{ "wedding ring", buy = 990 },
		{ "white pearl", buy = 320, sell = 160 },
		{ "white silk flower", sell = 9000 },
	},
	messages = {
		walkaway = "Well, bye then.",
	},
})

local function greetCallback(npc, creature)
	local player = Player(creature)
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U12_20.KilmareshQuest.First.Access) < 1 then
		npcHandler:setMessage(MESSAGE_GREET, "How could I help you?") -- It needs to be revised, it's not the same as the global
		npcHandler:setTopic(playerId, 1)
	elseif (player:getStorageValue(Storage.Quest.U12_20.KilmareshQuest.First.JamesfrancisTask) >= 0 and player:getStorageValue(Storage.Quest.U12_20.KilmareshQuest.First.JamesfrancisTask) <= 50) and player:getStorageValue(Storage.Quest.U12_20.KilmareshQuest.First.Mission) < 3 then
		npcHandler:setMessage(MESSAGE_GREET, "How could I help you?") -- It needs to be revised, it's not the same as the global
		npcHandler:setTopic(playerId, 15)
	elseif player:getStorageValue(Storage.Quest.U12_20.KilmareshQuest.First.Mission) == 4 then
		npcHandler:setMessage(MESSAGE_GREET, "How could I help you?") -- It needs to be revised, it's not the same as the global
		player:setStorageValue(Storage.Quest.U12_20.KilmareshQuest.First.Mission, 5)
		npcHandler:setTopic(playerId, 20)
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "daughter") and player:getStorageValue(Storage.Quest.U11_80.TheSecretLibrary.Asuras.Questline) == 3 then
		npcHandler:say("I always feared that I lost her. And yet, all those years, I still had a gleam of hope. I'm devastated to learn about her fate - but at least I have certainty now. Thank you for telling me.", npc, creature)
		player:setStorageValue(Storage.Quest.U11_80.TheSecretLibrary.Asuras.Questline, 4)
		npcHandler:setTopic(playerId, 1)
	end

	return true
end

npcHandler:setCallback(CALLBACK_SET_INTERACTION, onAddFocus)

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
