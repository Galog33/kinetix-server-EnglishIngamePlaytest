local npcHandler = npc("Myra", {
	job = "trader",
	outfit = { look = 138, head = 58, body = 19, feet = 132, addons = 3 },
	messages = {
		greet = "Greetings, |PLAYERNAME|. If you are looking for sorcerer {spells} don't hesitate to ask.",
		farewell = "Farewell, |PLAYERNAME|.",
		walkaway = "Farewell.",
	},
	answers = {
		{ teaches = "summon sorcerer familiar", cost = 50000, premium = true },
		{ teaches = "restoration", cost = 500000, premium = true },
		{ teaches = "expose weakness", cost = 400000, premium = true },
		{ teaches = "sap strength", cost = 200000, premium = true },
		{ teaches = "strong energy strike", cost = 7500, premium = true },
		{ teaches = "strong flame strike", cost = 6000, premium = true },
		{ teaches = "strong haste", cost = 1300, premium = true },
		{ teaches = "great energy beam", cost = 1800 },
		{ teaches = "great fire wave", cost = 25000, premium = true },
		{ teaches = "great fireball rune", cost = 1200 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "ultimate light", cost = 1600, premium = true },
		{ teaches = "ultimate healing", cost = 1000 },
		{ teaches = "intense healing", cost = 350 },
		{ teaches = "light magic missile rune", cost = 500 },
		{ teaches = "heavy magic missile rune", cost = 1500 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "cancel magic shield", cost = 450, premium = true },
		{ teaches = "magic wall rune", cost = 2100, premium = true },
		{ teaches = "magic shield", cost = 450, premium = true },
		{ teaches = "magic rope", cost = 200 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "summon creature", cost = 2000 },
		{ teaches = "energy bomb rune", cost = 2300, premium = true },
		{ teaches = "energy wall rune", cost = 2500 },
		{ teaches = "energy field rune", cost = 700 },
		{ teaches = "energy wave", cost = 2500 },
		{ teaches = "energy beam", cost = 1000 },
		{ teaches = "energy strike", cost = 800 },
		{ teaches = "fire bomb rune", cost = 1500 },
		{ teaches = "fire wall rune", cost = 2000 },
		{ teaches = "fire field rune", cost = 500 },
		{ teaches = "fire wave", cost = 850 },
		{ teaches = "fireball rune", cost = 1600, premium = true },
		{ teaches = "flame strike", cost = 800 },
		{ teaches = "poison wall rune", cost = 1600 },
		{ teaches = "poison field rune", cost = 300 },
		{ teaches = "soulfire rune", cost = 1800, premium = true },
		{ teaches = "stalagmite rune", cost = 1400 },
		{ teaches = "thunderstorm rune", cost = 1100, premium = true },
		{ teaches = "explosion rune", cost = 1800 },
		{ teaches = "disintegrate rune", cost = 900 },
		{ teaches = "destroy field rune", cost = 700 },
		{ teaches = "animate dead rune", cost = 1200, premium = true, text = "Would you like to learn {animate dead} magic spell for 1200 gold?" },
		{ teaches = "creature illusion", cost = 1000 },
		{ teaches = "curse", cost = 6000, premium = true },
		{ teaches = "death strike", cost = 800 },
		{ teaches = "electrify", cost = 2500, premium = true },
		{ teaches = "ice strike", cost = 800 },
		{ teaches = "ignite", cost = 1500, premium = true },
		{ teaches = "Invisible", cost = 2000, premium = true },
		{ teaches = "lightning", cost = 5000, premium = true },
		{ teaches = "sudden death rune", cost = 3000, premium = true },
		{ teaches = "terra strike", cost = 800 },
		{ teaches = "apprentice's strike", cost = 0 },
		{ teaches = "buzz", cost = 0 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "haste", cost = 600 },
		{ teaches = "levitate", cost = 500 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "light", cost = 0 },
		{ teaches = "scorch", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells, {support} spells and spells for {runes}. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells are: {Apprentice's Strike}, {Buzz}, {Creature Illusion}, {Curse}, {Death Strike}, {Electrify}, {Energy Beam}, {Energy Strike}, {Energy Wave}, {Fire Wave}, {Flame Strike}, {Great Energy Beam}, {Great Fire Wave}, {Ice Strike}, {Ignite}, {Invisible}, {Lightning}, {Scorch}, {Strong Energy Strike}, {Strong Flame Strike} and {Terra Strike}." },
		{ "healing", text = "My healing spells are: {Cure Poison}, {Intense Healing}, {Light Healing}, {Magic Patch}, {Restoration} and {Ultimate Healing}." },
		{ "support", text = "My support spells are: {Animate Dead}, {Cancel Magic Shield}, {Find Fiend}, {Find Person}, {Great Light}, {Haste}, {Levitate}, {Light}, {Magic Rope}, {Magic Shield}, {Strong Haste}, {Summon Creature}, {Summon Sorcerer Familiar} and {Ultimate Light}." },
		{ "runes", text = "My rune spells are: {Destroy Field} Rune, {Disintegrate} Rune, {Energy Bomb} Rune, {Energy Field} Rune, {Energy Wall} Rune, {Explosion} Rune, {Fire Bomb} Rune, {Fire Field} Rune, {Fire Wall} Rune, {Fireball} Rune, {Great Fireball} Rune, {Heavy Magic Missile} Rune, {Light Magic Missile} Rune, {Poison Field} Rune, {Poison Wall} Rune, {Soulfire} Rune, {Stalagmite} Rune, {Sudden Death} Rune and {Thunderstorm} Rune." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {9}, {10}, {12}, {13}, {14}, {15}, {16}, {17}, {18}, {20}, {21}, {23}, {24}, {25}, {26}, {27}, {28}, {29}, {30}, {31}, {32}, {33}, {34}, {35}, {37}, {38}, {41}, {45}, {55}, {70}, {75}, {80}, {175}, {200}, {275} and {300}.",
			answers = {
				{ "300", text = "For level 300 I have {Restoration} for 500000 gold." },
				{ "275", text = "For level 275 I have {Expose Weakness} for 400000 gold." },
				{ "200", text = "For level 200 I have {Summon Sorcerer Familiar} for 50000 gold." },
				{ "175", text = "For level 175 I have {Sap Strength} for 200000 gold." },
				{ "80", text = "For level 80 I have {Strong Energy Strike} for 7500 gold." },
				{ "75", text = "For level 75 I have {Curse} for 6000 gold." },
				{ "70", text = "For level 70 I have {Strong Flame Strike} for 6000 gold." },
				{ "55", text = "For level 55 I have {Lightning} for 5000 gold." },
				{ "45", text = "For level 45 I have {Sudden Death} Rune for 3000 gold." },
				{ "41", text = "For level 41 I have {Energy Wall} Rune for 2500 gold." },
				{ "38", text = "For level 38 I have {Energy Wave} for 2500 gold and {Great Fire Wave} for 25000 gold." },
				{ "37", text = "For level 37 I have {Energy Bomb} Rune for 2300 gold." },
				{ "35", text = "For level 35 I have {Invisible} for 2000 gold." },
				{ "34", text = "For level 34 I have {Electrify} for 2500 gold." },
				{ "33", text = "For level 33 I have {Fire Wall} Rune for 2000 gold." },
				{ "32", text = "For level 32 I have {Magic Wall} Rune for 2100 gold." },
				{ "31", text = "For level 31 I have {Explosion} Rune for 1800 gold." },
				{ "30", text = "For level 30 I have {Great Fireball} Rune for 1200 gold and {Ultimate Healing} for 1000 gold." },
				{ "29", text = "For level 29 I have {Great Energy Beam} for 1800 gold and {Poison Wall} Rune for 1600 gold." },
				{ "28", text = "For level 28 I have {Thunderstorm} Rune for 1100 gold." },
				{ "27", text = "For level 27 I have {Animate Dead} for 1200 gold, {Fire Bomb} Rune for 1500 gold, {Fireball} Rune for 1600 gold and {Soulfire} Rune for 1800 gold." },
				{ "26", text = "For level 26 I have {Ignite} for 1500 gold and {Ultimate Light} for 1600 gold." },
				{ "25", text = "For level 25 I have {Find Fiend} for 1000 gold, {Heavy Magic Missile} Rune for 1500 gold and {Summon Creature} for 2000 gold." },
				{ "24", text = "For level 24 I have {Stalagmite} Rune for 1400 gold." },
				{ "23", text = "For level 23 I have {Creature Illusion} for 1000 gold and {Energy Beam} for 1000 gold." },
				{ "21", text = "For level 21 I have {Disintegrate} Rune for 900 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold and {Strong Haste} for 1300 gold." },
				{ "18", text = "For level 18 I have {Energy Field} Rune for 700 gold and {Fire Wave} for 850 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "16", text = "For level 16 I have {Death Strike} for 800 gold." },
				{ "15", text = "For level 15 I have {Fire Field} Rune for 500 gold, {Ice Strike} for 800 gold and {Light Magic Missile} Rune for 500 gold." },
				{ "14", text = "For level 14 I have {Cancel Magic Shield} for 450 gold, {Flame Strike} for 800 gold, {Haste} for 600 gold, {Magic Shield} for 450 gold and {Poison Field} Rune for 300 gold." },
				{ "13", text = "For level 13 I have {Great Light} for 500 gold and {Terra Strike} for 800 gold." },
				{ "12", text = "For level 12 I have {Energy Strike} for 800 gold and {Levitate} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "9", text = "For level 9 I have {Magic Rope} for 200 gold." },
				{ "8", text = "For level 8 I have {Apprentice's Strike} for free, {Find Person} for 80 gold, {Light} for free and {Light Healing} for free." },
				{ "1", text = "For level 1 I have {Buzz} for free, {Magic Patch} for free and {Scorch} for free." },
			},
		},
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "outfit") then
		npcHandler:say("This Tiara is an award by the academy of Edron in recognition of my service here.", npc, creature)
		npcHandler:setTopic(playerId, 100)
	elseif MsgContains(message, "tiara") and player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) < 1 then
		if npcHandler:getTopic(playerId) ~= 100 then
			npcHandler:say("Please ask about the 'outfit' first.", npc, creature)
		else
			local storageValue = player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak)
			if storageValue == -1 then
				npcHandler:say("Well... maybe, if you help me a little, I could convince the academy of Edron that you are a valuable help here and deserve an award too. How about it?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			elseif storageValue > 0 and storageValue < 10 then
				npcHandler:say("Before I can nominate you for an award, please complete your task.", npc, creature)
			elseif storageValue == 10 then
				npcHandler:say("Go to the academy in Edron and tell Zoltan that I sent you, |PLAYERNAME|.", npc, creature)
			elseif storageValue == 11 then
				npcHandler:say("I don't have any tasks for you right now, |PLAYERNAME|. You were of great help.", npc, creature)
			end
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			npcHandler:say({
				"Okay, great! You see, I need a few magical ingredients which I've run out of. First of all, please bring me 70 bat wings. ...",
				"Then, I urgently need a lot of red cloth. I think 20 pieces should suffice. ...",
				"Oh, and also, I could use a whole load of ape fur. Please bring me 40 pieces. ...",
				"After that, um, let me think... I'd like to have some holy orchids. Or no, many holy orchids, to be safe. Like 35. ...",
				"Then, 10 spools of spider silk yarn, 60 lizard scales and 40 red dragon scales. ...",
				"I know I'm forgetting something.. wait... ah yes, 15 ounces of magic sulphur and 30 ounces of vampire dust. ...",
				"That's it already! Easy task, isn't it? I'm sure you could get all of that within a short time. ...",
				"Did you understand everything I told you and are willing to handle this task?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif MsgContains(message, "no") then
			npcHandler:say("That's a pity.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			npcHandler:say("Fine! Let's start with the 70 bat wings. I really feel uncomfortable out there in the jungle.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 1)
			player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 1)
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "task") then
		local tasks = {
			[1] = "Your current task is to bring me 70 bat wings, |PLAYERNAME|.",
			[2] = "Your current task is to bring me 20 pieces of red cloth, |PLAYERNAME|.",
			[3] = "Your current task is to bring me 40 pieces of ape fur, |PLAYERNAME|.",
			[4] = "Your current task is to bring me 35 holy orchids, |PLAYERNAME|.",
			[5] = "Your current task is to bring me 10 spools of spider silk yarn, |PLAYERNAME|.",
			[6] = "Your current task is to bring me 60 lizard scales, |PLAYERNAME|.",
			[7] = "Your current task is to bring me 40 red dragon scales, |PLAYERNAME|.",
			[8] = "Your current task is to bring me 15 ounces of magic sulphur, |PLAYERNAME|.",
			[9] = "Your current task is to bring me 30 ounces of vampire dust, |PLAYERNAME|.",
			[10] = "Go to the academy in Edron and tell Zoltan that I sent you, |PLAYERNAME|.",
			[11] = "I don't have any tasks for you right now, |PLAYERNAME|. You were of great help.",
		}
		local taskMessage = tasks[player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak)]
		if taskMessage then
			npcHandler:say(taskMessage, npc, creature)
		end
	elseif MsgContains(message, "bat wing") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 1 then
			npcHandler:say("Oh, did you bring the 70 bat wings for me?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		end
	elseif MsgContains(message, "red cloth") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 2 then
			npcHandler:say("Have you found 20 pieces of red cloth?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		end
	elseif MsgContains(message, "ape fur") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 3 then
			npcHandler:say("Were you able to retrieve 40 pieces of ape fur?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		end
	elseif MsgContains(message, "holy orchid") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 4 then
			npcHandler:say("Did you convince the elves to give you 35 holy orchids?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		end
	elseif MsgContains(message, "spider silk") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 5 then
			npcHandler:say("Oh, did you bring 10 spools of spider silk yarn for me?", npc, creature)
			npcHandler:setTopic(playerId, 7)
		end
	elseif MsgContains(message, "lizard scale") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 6 then
			npcHandler:say("Have you found 60 lizard scales?", npc, creature)
			npcHandler:setTopic(playerId, 8)
		end
	elseif MsgContains(message, "red dragon scale") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 7 then
			npcHandler:say("Were you able to get all 40 red dragon scales?", npc, creature)
			npcHandler:setTopic(playerId, 9)
		end
	elseif MsgContains(message, "magic sulphur") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 8 then
			npcHandler:say("Have you collected 15 ounces of magic sulphur?", npc, creature)
			npcHandler:setTopic(playerId, 10)
		end
	elseif MsgContains(message, "vampire dust") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 9 then
			npcHandler:say("Have you gathered 30 ounces of vampire dust?", npc, creature)
			npcHandler:setTopic(playerId, 11)
		end
	elseif npcHandler:getTopic(playerId) == 3 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5894) < 70 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("Thank you! I really needed them for my anti-wrinkle lotion. Now, please bring me 20 pieces of red cloth.", npc, creature)
				player:removeItem(5894, 70)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 2)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 2)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 4 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5911) < 20 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("Great! This should be enough for my new dress. Don't forget to bring me 40 pieces of ape fur next!", npc, creature)
				player:removeItem(5911, 20)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 3)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 3)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 5 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5883) < 40 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("Nice job, player. You see, I'm testing a new depilation cream. I guess if it works on ape fur it's good quality. Next, please bring me 35 holy orchids.", npc, creature)
				player:removeItem(5883, 40)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 4)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 4)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 6 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5922) < 35 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("Thank god! The scent of holy orchids is simply the only possible solution against the horrible stench from the tavern latrine. Now, please bring me 10 rolls of spider silk yarn.", npc, creature)
				player:removeItem(5922, 35)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 5)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 5)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 7 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5886) < 10 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("I appreciate it. My pet doggie manages to bite through all sorts of leashes, which is why he is always gone. I'm sure this strong yarn will keep him. Now, go for the 60 lizard scales!", npc, creature)
				player:removeItem(5886, 10)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 6)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 6)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 8 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5881) < 60 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("Good job. They will look almost like sequins on my new dress. Please go for the 40 red dragon scales now.", npc, creature)
				player:removeItem(5881, 60)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 7)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 7)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 9 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5882) < 40 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("Thanks! They make a pretty decoration, don't you think? Please bring me 15 ounces of magic sulphur now!", npc, creature)
				player:removeItem(5882, 40)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 8)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 8)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 10 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5904) < 15 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("Ah, that's enough magic sulphur for my new peeling. You should try it once, your skin gets incredibly smooth. Now, the only thing I need is vampire dust. 30 ounces will suffice.", npc, creature)
				player:removeItem(5904, 15)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 9)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 9)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 11 then
		if MsgContains(message, "yes") then
			if player:getItemCount(5905) < 30 then
				npcHandler:say("No, no. That's not enough, I fear.", npc, creature)
			else
				npcHandler:say("Ah, great. Now I can finally finish the potion which the academy of Edron asked me to. I guess, now you want your reward, don't you?", npc, creature)
				player:removeItem(5905, 30)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak, 10)
				player:setStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.MissionHatCloak, 10)
			end
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "addon") then
		if player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 10 then
			npcHandler:say("This Tiara is an award by the academy of Edron in recognition of my service here.", npc, creature)
			npcHandler:setTopic(playerId, 12)
		end
	elseif npcHandler:getTopic(playerId) == 12 then
		if MsgContains(message, "tiara") and player:getStorageValue(Storage.Quest.U7_8.MageAndSummonerOutfits.AddonHatCloak) == 10 then
			npcHandler:say("Go to the academy in Edron and tell Zoltan that I sent you, |PLAYERNAME|.", npc, creature)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
