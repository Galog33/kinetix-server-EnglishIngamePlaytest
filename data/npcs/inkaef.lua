local items = {
	[VOCATION.BASE_ID.SORCERER] = 3074,
	[VOCATION.BASE_ID.DRUID] = 3066,
}

local npcHandler = npc("Inkaef", {
	outfit = { look = 146, head = 114, body = 86, feet = 86 },
	still = true,
	shop = {
		{ "amphora", id = 2893, buy = 4 },
		{ "armor rack", buy = 90 },
		{ "bamboo wall lamp", id = 32902, buy = 20 },
		{ "barrel", id = 2523, buy = 12 },
		{ "big table", id = 2314, buy = 30 },
		{ "birdcage", id = 2976, buy = 50 },
		{ "blue footboard", id = 32482, buy = 40 },
		{ "blue headboard", id = 32473, buy = 40 },
		{ "blue pillow", buy = 25 },
		{ "blue tapestry", id = 2659, buy = 25 },
		{ "bookcase", id = 6370, buy = 70 },
		{ "box", id = 2469, buy = 10 },
		{ "canopy footboard", id = 32490, buy = 100 },
		{ "canopy headboard", id = 32481, buy = 100 },
		{ "chest", buy = 10 },
		{ "chest of drawers", id = 2433, buy = 18 },
		{ "chimney", id = 7861, buy = 200 },
		{ "coal basin", id = 3510, buy = 25 },
		{ "cot footboard", id = 32486, buy = 20 },
		{ "cot headboard", id = 32477, buy = 20 },
		{ "crate", id = 2471, buy = 10 },
		{ "cuckoo clock", id = 2664, buy = 40 },
		{ "dresser", buy = 25 },
		{ "empty goldfish bowl", buy = 50 },
		{ "flower bowl", buy = 6 },
		{ "globe", buy = 50 },
		{ "goblin statue", buy = 50 },
		{ "god flowers", buy = 5 },
		{ "green cushioned chair", id = 2378, buy = 40 },
		{ "green footboard", id = 32483, buy = 40 },
		{ "green headboard", id = 32474, buy = 40 },
		{ "green pillow", buy = 25 },
		{ "green tapestry", id = 2647, buy = 25 },
		{ "hammock foot section", id = 32487, buy = 25 },
		{ "hammock head section", id = 32478, buy = 25 },
		{ "harp", buy = 50 },
		{ "heart pillow", buy = 30 },
		{ "honey flower", buy = 5 },
		{ "indoor plant", buy = 8 },
		{ "knight statue", id = 2025, buy = 50 },
		{ "large amphora", buy = 50 },
		{ "large trunk", buy = 10 },
		{ "locker", buy = 30 },
		{ "minotaur statue", buy = 50 },
		{ "orange tapestry", id = 2653, buy = 25 },
		{ "oven", id = 6355, buy = 80 },
		{ "pendulum clock", buy = 75 },
		{ "piano", buy = 200 },
		{ "picture", id = 2639, buy = 50 },
		{ "picture", id = 2640, buy = 50 },
		{ "picture", id = 2641, buy = 50 },
		{ "potted flower", buy = 5 },
		{ "purple tapestry", id = 2644, buy = 25 },
		{ "red cushioned chair", buy = 40 },
		{ "red footboard", id = 32484, buy = 40 },
		{ "red headboard", id = 32475, buy = 40 },
		{ "red pillow", buy = 25 },
		{ "red tapestry", id = 2656, buy = 25 },
		{ "rocking chair", buy = 25 },
		{ "rocking horse", id = 2998, buy = 30 },
		{ "round blue pillow", buy = 25 },
		{ "round purple pillow", buy = 25 },
		{ "round red pillow", buy = 25 },
		{ "round turquoise pillow", buy = 25 },
		{ "simple footboard", id = 32488, buy = 20 },
		{ "simple headboard", id = 32479, buy = 20 },
		{ "small blue pillow", buy = 20 },
		{ "small green pillow", buy = 20 },
		{ "small orange pillow", buy = 20 },
		{ "small purple pillow", buy = 20 },
		{ "small red pillow", buy = 20 },
		{ "small round table", buy = 25 },
		{ "small table", buy = 20 },
		{ "small turquoise pillow", buy = 20 },
		{ "small white pillow", buy = 20 },
		{ "sofa chair", buy = 55 },
		{ "square table", buy = 25 },
		{ "straw bed foot section", id = 32489, buy = 10 },
		{ "straw mat head section", id = 32480, buy = 10 },
		{ "table lamp", id = 2935, buy = 35 },
		{ "telescope", id = 3485, buy = 70 },
		{ "torch bearer", id = 32901, buy = 10 },
		{ "treasure quest", id = 2478, buy = 1000 },
		{ "trophy stand", buy = 50 },
		{ "trough", buy = 7 },
		{ "vase", buy = 3 },
		{ "venorean cabinet", id = 18015, buy = 90 },
		{ "venorean drawer", id = 18019, buy = 40 },
		{ "venorean wardrobe", id = 18017, buy = 50 },
		{ "wall candle", id = 32904, buy = 20 },
		{ "wall lamp", id = 32897, buy = 10 },
		{ "wall mirror", id = 2638, buy = 40 },
		{ "wall mirror", id = 2632, buy = 40 },
		{ "wall mirror", id = 2635, buy = 40 },
		{ "water pipe", buy = 40 },
		{ "weapon rack", id = 6109, buy = 90 },
		{ "white tapestry", id = 2667, buy = 25 },
		{ "wooden chair", id = 2360, buy = 15 },
		{ "yellow footboard", id = 32485, buy = 40 },
		{ "yellow headboard", id = 32476, buy = 40 },
		{ "yellow pillow", id = 2397, buy = 25 },
		{ "yellow tapestry", id = 2650, buy = 25 },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local itemId = items[player:getVocation():getBaseId()]
	if MsgContains(message, "first rod") or MsgContains(message, "first wand") then
		if player:isMage() then
			if player:getStorageValue(Storage.FirstMageWeapon) == -1 then
				npcHandler:say("So you ask me for a {" .. ItemType(itemId):getName() .. "} to begin your adventure?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			else
				npcHandler:say("What? I have already gave you one {" .. ItemType(itemId):getName() .. "}!", npc, creature)
			end
		else
			npcHandler:say("Sorry, you aren't a druid either a sorcerer.", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			player:addItem(itemId, 1)
			npcHandler:say("Here you are young adept, take care yourself.", npc, creature)
			player:setStorageValue(Storage.FirstMageWeapon, 1)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and npcHandler:getTopic(playerId) == 1 then
		npcHandler:say("Ok then.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
