local npcHandler = npc("Shauna", {
	job = "trader",
	outfit = { look = 139, head = 78, body = 95, legs = 38, feet = 58 },
	messages = {
		greet = "Howdy, |PLAYERNAME|!",
		farewell = "LONG LIVE THE QUEEN!",
		walkaway = "LONG LIVE THE QUEEN!",
	},
	answers = {
		{ "news", text = "No news are good news." },
		{ "queen", text = "HAIL TO QUEEN ELOISE!" },
		{ "leader", text = "HAIL TO QUEEN ELOISE!" },
		{ "how", "are", "you", text = "Just fine." },
		{ "sell", text = "Would you like to buy the general key to the town?" },
		{ "yes", text = "Yeah, I bet you'd like to do that! HO, HO, HO!" },
		{ "army", text = "If they make trouble, I'll put them behind bars like all others." },
		{ "guard", text = "If they make trouble, I'll put them behind bars like all others." },
		{ "general", text = "The Bonecrusher family is ideally suited for military jobs." },
		{ "bonecrusher", text = "The Bonecrusher family is ideally suited for military jobs." },
		{ "enemies", text = "If you have a crime to report and clues, then do it, but don't waste my time." },
		{ "enemy", text = "If you have a crime to report and clues, then do it, but don't waste my time." },
		{ "criminal", text = "If you have a crime to report and clues, then do it, but don't waste my time." },
		{ "murderer", text = "If you have a crime to report and clues, then do it, but don't waste my time." },
		{ "castle", text = "The castle is one of the safest places in Carlin." },
		{ "subject", text = "Our people are fine and peaceful." },
		{ "tbi", text = "I bet they spy on us... not my business, however." },
		{ "todd", text = "I scared this bigmouth so much that he left the town by night. HO, HO, HO!" },
		{ "city", text = "The city is is a peaceful place, and it's up to me to keep it this way." },
		{ "hain", text = "He is the guy responsible to keep the sewers working. Someone has to do such kind of jobs. I can't handle all the garbage of the city myself." },
		{ "rowenna", text = "Rowenna is one of our local smiths. When you look for weapons, look for Rowenna." },
		{ "weapon", text = "Rowenna is one of our local smiths. When you look for weapons, look for Rowenna." },
		{ "cornelia", text = "Cornelia is one of our local smiths. When you look for armor, look for Cornelia." },
		{ "armor", text = "Cornelia is one of our local smiths. When you look for armor, look for Cornelia." },
		{ "legola", text = "She has the sharpest eye in the region, I'd say." },
		{ "padreia", text = "Her peacefulness is sometimes near stupidity." },
		{ "god", text = "I worship Banor of course." },
		{ "banor", text = "For me, he's the god of justice." },
		{ "zathroth", text = "His cult is forbidden in our town." },
		{ "brog", text = "Wouldn't wonder if some males worship him secretly. HO, HO, HO!" },
		{ "monster", text = "I deal more with the human mosters, you know? HO, HO, HO!" },
		{ "excalibug", text = "Would certainly make a good butterknife. HO, HO, HO!" },
		{ "rebellion", text = "The only thing that rebels here now and then is the stomach of a male after trying to make illegal alcohol. HO, HO, HO!" },
		{ "alcohol", text = "For obvious reasons it's forbidden in our city." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Mission 1 - The Supply Thief
	if MsgContains(message, "job") then
		if Player(creature):getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission01) == 2 then
			npcHandler:say("What do you think? I am the sheriff of Carlin.", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "water pipe") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Oh, there's a waterpipe in one of my cells? ...",
				"I guess my last {prisoner} forgot it there.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "prisoner") then
		if npcHandler:getTopic(playerId) == 2 then
			npcHandler:say({
				"My last prisoner? Hmm. ...",
				"I think he was some guy from Darama. Can't remember his name. ...",
				"He was here just for one night, because he got drunk and annoyed our citizens. ...",
				"Obviously he wasn't pleased with this place, because he headed for Thais the next day. ...",
				"Something tells me that he won't stay out of trouble for too long.",
			}, npc, creature)
			Player(creature):setStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission01, 3)
			npcHandler:setTopic(playerId, 0)
		end
	end
	-- Mission 1 - The Supply Thief
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
