local function onTradeRequest(npc, creature)
	local player = Player(creature)
	if not player then
		return false
	end
	local playerId = player:getId()

	if player:getStorageValue(Storage.Quest.U10_80.TheLostBrotherQuest) ~= 3 then
		return false
	end

	return true
end

local npcHandler = npc("Tarun", {
	outfit = { look = 146, body = 67, feet = 67, addons = 2 },
	shop = {
		{ "colourful feather", sell = 110 },
		{ "empty potion flask", sell = 5 },
		{ "empty potion flask", id = 284, sell = 5 },
		{ "empty potion flask", id = 285, sell = 5 },
		{ "golden lotus brooch", sell = 270 },
		{ "great health potion", buy = 225 },
		{ "great mana potion", buy = 158 },
		{ "pyrophyte seed pod", sell = 720 },
		{ "superior mana potion", buy = 254 },
		{ "distilled superior mana potion", buy = 381 },
		{ "distilled ultimate mana potion", buy = 732 },
		{ "great spirit potion", buy = 254 },
		{ "health potion", buy = 50 },
		{ "hellspawn tail", sell = 475 },
		{ "mammoth tusk", sell = 100 },
		{ "mana potion", buy = 56 },
		{ "orc tusk", sell = 700 },
		{ "peacock feather fan", sell = 350 },
		{ "sabretooth", sell = 400 },
		{ "spider silk", sell = 100 },
		{ "strong health potion", buy = 115 },
		{ "strong mana potion", buy = 108 },
		{ "supreme health potion", buy = 650 },
		{ "tusk", sell = 100 },
		{ "ultimate health potion", buy = 379 },
		{ "ultimate mana potion", buy = 488 },
		{ "ultimate spirit potion", buy = 488 },
		{ "vial", sell = 5 },
	},
	messages = {
		greet = "Greetings!",
		farewell = "Farewell.",
		trade = "Of course, just have a look.",
		walkaway = "Farewell.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	if not player then
		return false
	end
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local theLostBrotherStorage = player:getStorageValue(Storage.Quest.U10_80.TheLostBrotherQuest)
	if MsgContains(message, "mission") then
		if theLostBrotherStorage < 1 then
			npcHandler:say({
				"My brother is missing. I fear, he went to this evil palace north of here. A place of great beauty, certainly filled with riches and luxury. But in truth it is a threshold to hell and demonesses are after his blood. ...",
				"He is my brother, and I am deeply ashamed to admit but I don't dare to go there. Perhaps your heart is more courageous than mine. Would you go to see this place and search for my brother?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif theLostBrotherStorage == 1 then
			npcHandler:say("I hope you will find my brother.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif theLostBrotherStorage == 2 then
			npcHandler:say({
				"So, he is dead as I feared. I warned him not to go with this woman, but he gave in to temptation. My heart darkens and moans. But you have my sincere thanks. ...",
				"Without your help I would have stayed in the dark about his fate. Please, take this as a little recompense.",
			}, npc, creature)
			player:addItem(3039, 1)
			player:addExperience(3000, true)
			player:setStorageValue(Storage.Quest.U10_80.TheLostBrotherQuest, 3)
			player:own():collect_toward("Lost Palace Raider", "lost brother", 2)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			npcHandler:say("I thank you! This is more than I could hope!", npc, creature)
			if theLostBrotherStorage < 1 then
				player:setStorageValue(Storage.Quest.U9_80.AdventurersGuild.QuestLine, 1)
			end
			player:setStorageValue(Storage.Quest.U10_80.TheLostBrotherQuest, 1)
		elseif MsgContains(message, "no") then
			npcHandler:say("As you wish.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_ON_TRADE_REQUEST, onTradeRequest)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
