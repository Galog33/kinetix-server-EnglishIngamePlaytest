local npcHandler = npc("Padreia", {
	job = "banker",
	outfit = { look = 138, body = 87, legs = 85, feet = 95 },
	messages = {
		greet = "Welcome to our humble guild, wanderer. May I be of any assistance to you?",
		farewell = "Farewell.",
		walkaway = "Farewell.",
	},
	answers = {
		{ teaches = "apprentice's strike", cost = 0 },
		{ teaches = "avalanche rune", cost = 1200 },
		{ teaches = "chameleon rune", cost = 1300 },
		{ teaches = "Convince Creature Rune", cost = 800, text = "Would you like to learn {convince creature} magic spell for 800 gold?" },
		{ teaches = "creature illusion", cost = 1000 },
		{ "cure poison rune", teaches = "cure poison rune", cost = 600 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "destroy field rune", cost = 700 },
		{ teaches = "energy wall rune", cost = 2500 },
		{ teaches = "energy field rune", cost = 700 },
		{ teaches = "explosion rune", cost = 1800 },
		{ teaches = "fire bomb rune", cost = 1500 },
		{ teaches = "fire wall rune", cost = 2000 },
		{ teaches = "fire field rune", cost = 500 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "heavy magic missile rune", cost = 1500 },
		{ teaches = "ice wave", cost = 850 },
		{ "intense healing rune", teaches = "intense healing rune", cost = 600 },
		{ teaches = "intense healing", cost = 350 },
		{ "invisibility", teaches = "Invisible", cost = 2000 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "light magic missile rune", cost = 500 },
		{ teaches = "light", cost = 0 },
		{ teaches = "magic shield", cost = 450 },
		{ teaches = "poison wall rune", cost = 1600 },
		{ teaches = "poison field rune", cost = 300 },
		{ teaches = "stalagmite rune", cost = 1400 },
		{ teaches = "summon creature", cost = 2000 },
		{ teaches = "terra wave", cost = 2500 },
		{ teaches = "ultimate healing rune", cost = 1500, text = "Would you like to learn {Ultimate Healing Rune} spell for 1500 gold?" },
		{ teaches = "ultimate healing", cost = 1000 },
		{ teaches = "chill out", cost = 0 },
		{ teaches = "food", cost = 300 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "mud attack", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells, {support} spells and spells for {runes}. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells are: {Apprentice's Strike}, {Chill Out}, {Creature Illusion}, {Ice Wave}, {Invisibility}, {Mud Attack} and {Terra Wave}." },
		{ "healing", text = "My healing spells are: {Cure Poison}, {Intense Healing}, {Light Healing}, {Magic Patch} and {Ultimate Healing}." },
		{ "support", text = "My support spells are: {Convince Creature}, {Find Fiend}, {Find Person}, {Food}, {Great Light}, {Light}, {Magic Shield} and {Summon Creature}." },
		{ "runes", text = "My rune spells are: {Avalanche} Rune, {Chameleon} Rune, {Cure Poison Rune}, {Destroy Field} Rune, {Energy Field} Rune, {Energy Wall} Rune, {Explosion} Rune, {Fire Bomb} Rune, {Fire Field} Rune, {Fire Wall} Rune, {Heavy Magic Missile} Rune, {Intense Healing Rune}, {Light Magic Missile} Rune, {Poison Field} Rune, {Poison Wall} Rune, {Stalagmite} Rune and {Ultimate Healing Rune}." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {10}, {13}, {14}, {15}, {16}, {17}, {18}, {20}, {23}, {24}, {25}, {27}, {29}, {30}, {31}, {33}, {35}, {38} and {41}.",
			answers = {
				{ "41", text = "For level 41 I have {Energy Wall} Rune for 2500 gold." },
				{ "38", text = "For level 38 I have {Terra Wave} for 2500 gold." },
				{ "35", text = "For level 35 I have {Invisibility} for 2000 gold." },
				{ "33", text = "For level 33 I have {Fire Wall} Rune for 2000 gold." },
				{ "31", text = "For level 31 I have {Explosion} Rune for 1800 gold." },
				{ "30", text = "For level 30 I have {Avalanche} Rune for 1200 gold and {Ultimate Healing} for 1000 gold." },
				{ "29", text = "For level 29 I have {Poison Wall} Rune for 1600 gold." },
				{ "27", text = "For level 27 I have {Chameleon} Rune for 1300 gold and {Fire Bomb} Rune for 1500 gold." },
				{ "25", text = "For level 25 I have {Find Fiend} for 1000 gold, {Heavy Magic Missile} Rune for 1500 gold and {Summon Creature} for 2000 gold." },
				{ "24", text = "For level 24 I have {Stalagmite} Rune for 1400 gold and {Ultimate Healing Rune} for 1500 gold." },
				{ "23", text = "For level 23 I have {Creature Illusion} for 1000 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold." },
				{ "18", text = "For level 18 I have {Energy Field} Rune for 700 gold and {Ice Wave} for 850 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "16", text = "For level 16 I have {Convince Creature} for 800 gold." },
				{ "15", text = "For level 15 I have {Cure Poison Rune} for 600 gold, {Fire Field} Rune for 500 gold, {Intense Healing Rune} for 600 gold and {Light Magic Missile} Rune for 500 gold." },
				{ "14", text = "For level 14 I have {Food} for 300 gold, {Magic Shield} for 450 gold and {Poison Field} Rune for 300 gold." },
				{ "13", text = "For level 13 I have {Great Light} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "8", text = "For level 8 I have {Apprentice's Strike} for free, {Find Person} for 80 gold, {Light} for free and {Light Healing} for free." },
				{ "1", text = "For level 1 I have {Chill Out} for free, {Magic Patch} for free and {Mud Attack} for free." },
			},
		},
		{ "job", text = "I am the grand druid of Carlin. I am responsible for the guild, the fields, and our citizens' health." },
		{ "magic", text = "Every druid is able to learn the numerous spells of our craft." },
		{ "name", text = "I am Padreia, grand druid of our fine city." },
		{ "time", text = "Time is just a crystal pillar - the centre of creation and life." },
		{ "druids", text = "We are druids, preservers of life. Our magic is about defence, healing, and nature." },
		{ "sorcerers", text = "Sorcerers are destructive. Their power lies in destruction and pain." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	-- Tibia tales quest
	if MsgContains(message, "cough syrup") then
		npcHandler:say("Do you want to buy a bottle of cough syrup for 50 gold?", npc, creature)
		npcHandler:setTopic(playerId, 1)
	elseif MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U8_1.TibiaTales.TheExterminator) == -1 then
			npcHandler:say({
				"Oh " .. player:getName() .. ", thank god you came to me. Last night, I had a vision about an upcoming plague here in Carlin. ...",
				"It will originate from slimes that will swarm out of the sewers and infect every citizen with a deadly disease. Are you willing to help me save Carlin?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif player:getStorageValue(Storage.Quest.U8_1.TibiaTales.TheExterminator) == 1 then
			npcHandler:say("You MUST find that slime pool immediately or life here in Carlin will not be the same anymore.", npc, creature)
		elseif player:getStorageValue(Storage.Quest.U8_1.TibiaTales.TheExterminator) == 2 then
			local itemId = { 3033, 3032, 3030, 3029 }
			for i = 1, #itemId do
				player:addItem(itemId[i], 1)
			end
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.TheExterminator, 3)
			npcHandler:say("You did it! Even if only few of the Carliners will ever know about that, you saved all of their lives. Here, take this as a reward. Farewell!", npc, creature)
		else
			npcHandler:say("Maybe the guards have something to do for you or know someone who could need some help.", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			if not player:removeMoneyBank(50) then
				npcHandler:say("You don't have enough money.", npc, creature)
				return true
			end

			npcHandler:say("Thank you. Here it is.", npc, creature)
			player:addItem(4828, 1)
		elseif npcHandler:getTopic(playerId) == 2 then
			player:addItem(135, 1)
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.TheExterminator, 1)
			npcHandler:say({
				"I knew I could count on you. Take this highly intensified vermin poison. In my vision, I saw some kind of 'pool' where these slimes came from. ...",
				"Pour the poison in the water to stop the demise of Carlin. Tell me about your mission after you fulfilled your task.",
			}, npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Then no.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Then the downfall of Carlin is inescapable. Please think about it. You know where to find me.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end

	-- The paradox tower quest
	if MsgContains(message, "crunor's caress") then
		npcHandler:say("Don't ask. They were only an unimportant footnote of history.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "footnote") then
		if player:getStorageValue(Storage.Quest.U7_24.TheParadoxTower.TheFearedHugo) == 2 then
			-- Questlog: The Feared Hugo (Lubo)
			player:setStorageValue(Storage.Quest.U7_24.TheParadoxTower.TheFearedHugo, 3)
		end
		npcHandler:say("They thought they had to bring Crunor to the people, if the people had not found Crunor on their own. To achieve this, they founded the inn called Crunor's Cottage, south of Mt. Sternum.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
