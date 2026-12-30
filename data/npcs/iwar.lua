local npcHandler = npc("Iwar", {
	job = "banker",
	outfit = { look = 160, head = 115, body = 127, legs = 123, feet = 76 },
	shop = {
		{ "amphora", buy = 4 },
		{ "armor rack kit", id = 6111, buy = 90 },
		{ "bamboo wall lamp", id = 32902, buy = 20 },
		{ "barrel kit", id = 2523, buy = 12 },
		{ "big table kit", id = 2314, buy = 30 },
		{ "birdcage kit", id = 2976, buy = 50 },
		{ "blue footboard", buy = 40 },
		{ "blue headboard", buy = 40 },
		{ "blue pillow", buy = 25 },
		{ "blue tapestry", id = 2659, buy = 25 },
		{ "bookcase kit", id = 6370, buy = 70 },
		{ "box", id = 2469, buy = 10 },
		{ "canopy footboard", buy = 100 },
		{ "canopy headboard", buy = 100 },
		{ "chest", buy = 10 },
		{ "chimney kit", id = 7861, buy = 200 },
		{ "coal basin kit", id = 3510, buy = 25 },
		{ "cot footboard", buy = 20 },
		{ "cot headboard", buy = 20 },
		{ "crate", id = 2471, buy = 10 },
		{ "cuckoo clock", id = 2664, buy = 40 },
		{ "drawer kit", id = 2433, buy = 18 },
		{ "dresser kit", id = 2441, buy = 25 },
		{ "empty goldfish bowl", buy = 50 },
		{ "flower bowl", buy = 6 },
		{ "globe kit", id = 2979, buy = 50 },
		{ "goblin statue kit", id = 2030, buy = 50 },
		{ "god flowers", buy = 5 },
		{ "green cushioned chair kit", id = 2378, buy = 40 },
		{ "green footboard", buy = 40 },
		{ "green headboard", buy = 40 },
		{ "green pillow", buy = 25 },
		{ "green tapestry", id = 2647, buy = 25 },
		{ "hammock foot section", buy = 25 },
		{ "hammock head section", buy = 25 },
		{ "harp kit", id = 2963, buy = 50 },
		{ "heart pillow", buy = 30 },
		{ "honey flower", buy = 5 },
		{ "indoor plant kit", id = 2982, buy = 8 },
		{ "knight statue kit", id = 2025, buy = 50 },
		{ "large amphora kit", id = 2904, buy = 50 },
		{ "locker kit", id = 2449, buy = 30 },
		{ "minotaur statue kit", id = 2029, buy = 50 },
		{ "orange tapestry", id = 2653, buy = 25 },
		{ "oven kit", id = 6355, buy = 80 },
		{ "pendulum clock kit", id = 2445, buy = 75 },
		{ "piano kit", id = 2959, buy = 200 },
		{ "picture", id = 2639, buy = 50 },
		{ "picture", id = 2640, buy = 50 },
		{ "picture", id = 2641, buy = 50 },
		{ "potted flower", buy = 5 },
		{ "purple tapestry", id = 2644, buy = 25 },
		{ "red cushioned chair kit", id = 2374, buy = 40 },
		{ "red footboard", buy = 40 },
		{ "red headboard", buy = 40 },
		{ "red pillow", buy = 25 },
		{ "red tapestry", id = 2656, buy = 25 },
		{ "rocking chair kit", id = 2382, buy = 25 },
		{ "rocking horse kit", id = 2998, buy = 30 },
		{ "round blue pillow", buy = 25 },
		{ "round purple pillow", buy = 25 },
		{ "round red pillow", buy = 25 },
		{ "round table kit", id = 2316, buy = 25 },
		{ "round turquoise pillow", buy = 25 },
		{ "simple footboard", buy = 20 },
		{ "simple headboard", buy = 20 },
		{ "small blue pillow", buy = 20 },
		{ "small green pillow", buy = 20 },
		{ "small orange pillow", buy = 20 },
		{ "small purple pillow", buy = 20 },
		{ "small red pillow", buy = 20 },
		{ "small table kit", id = 2319, buy = 20 },
		{ "small turquoise pillow", buy = 20 },
		{ "small white pillow", buy = 20 },
		{ "sofa chair kit", id = 2366, buy = 55 },
		{ "square table kit", id = 2315, buy = 25 },
		{ "straw mat foot section", id = 32489, buy = 10 },
		{ "straw mat head section", buy = 10 },
		{ "table lamp kit", id = 2935, buy = 35 },
		{ "telescope kit", id = 3485, buy = 70 },
		{ "torch bearer", id = 32901, buy = 10 },
		{ "treasure chest", buy = 1000 },
		{ "trophy stand", buy = 50 },
		{ "trough kit", id = 2524, buy = 7 },
		{ "trunk kit", id = 2483, buy = 10 },
		{ "vase", buy = 3 },
		{ "venorean cabinet kit", id = 18015, buy = 90 },
		{ "venorean drawer kit", id = 18019, buy = 40 },
		{ "venorean wardrobe kit", id = 18017, buy = 50 },
		{ "wall candle", id = 32904, buy = 20 },
		{ "wall lamp", id = 32897, buy = 10 },
		{ "wall mirror", id = 2638, buy = 40 },
		{ "wall mirror", id = 2632, buy = 40 },
		{ "wall mirror", id = 2635, buy = 40 },
		{ "water pipe", id = 2974, buy = 40 },
		{ "weapon rack kit", id = 6109, buy = 90 },
		{ "white tapestry", id = 2667, buy = 25 },
		{ "wooden chair kit", id = 2360, buy = 15 },
		{ "yellow footboard", buy = 40 },
		{ "yellow headboard", buy = 40 },
		{ "yellow pillow", id = 2397, buy = 25 },
		{ "yellow tapestry", id = 2650, buy = 25 },
	},
	messages = {
		greet = "Hiho Storm Killer! Welcome to Kazordoon furniture store.",
		walkaway = "Well, bye then.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local valuePicture = 10000

	if MsgContains(message, "has the cat got your tongue?") and player:getStorageValue(Storage.Quest.U11_40.CultsOfTibia.MotA.Mission) == 4 then
		npcHandler:say("Nice. You like your picture, haa? Give me 10,000 gold and I will deliver it to the museum. Do you {pay}?", npc, creature)
		npcHandler:setTopic(playerId, 2)
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "pay") or MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 2 then
			if (player:getMoney() + player:getBankBalance()) >= valuePicture then
				npcHandler:say("Well done. The picture will be delivered to the museum as last as possible.", npc, creature)
				npcHandler:setTopic(playerId, 0)
				npcHandler:setTopic(playerId, 0)
				player:removeMoneyBank(valuePicture)
				player:setStorageValue(Storage.Quest.U11_40.CultsOfTibia.MotA.Mission, 5)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
				npcHandler:setTopic(playerId, 1)
				npcHandler:setTopic(playerId, 1)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_SET_INTERACTION, onAddFocus)

npcHandler:setCallback(CALLBACK_REMOVE_INTERACTION, onReleaseFocus)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
