local npcHandler = npc("Gregor", {
	job = "trader",
	outfit = { look = 131, head = 38, body = 38, legs = 38, feet = 38, addons = 3 },
	says = { "Gather around me, young knights! I'm going to teach you some spells!" },
	messages = {
		greet = "Greetings, |PLAYERNAME|. What do you want?",
		farewell = "Be careful on your journeys.",
		walkaway = "Be careful on your journeys.",
	},
	answers = {
		{ teaches = "lesser front sweep", cost = 0 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "bruise bane", cost = 0 },
		{ teaches = "wound cleansing", cost = 0 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "light", cost = 0 },
		{ "spells", text = "I can teach you {healing} spells and {support} spells. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "healing", text = "My healing spells are: {Bruise Bane}, {Cure Poison} and {Wound Cleansing}." },
		{ "support", text = "My support spells are: {Find Fiend}, {Find Person}, {Great Light}, {Lesser Front Sweep} and {Light}." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {10}, {13} and {25}.",
			answers = {
				{ "25", text = "For level 25 I have {Find Fiend} for 1000 gold." },
				{ "13", text = "For level 13 I have {Great Light} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "8", text = "For level 8 I have {Find Person} for 80 gold, {Light} for free and {Wound Cleansing} for free." },
				{ "1", text = "For level 1 I have {Bruise Bane} for free and {Lesser Front Sweep} for free." },
			},
		},
		{ "job", text = "I am the first knight. I trained some of the greatest heroes of Tibia." },
		{ "heroes", text = "Of course, you heard of them. Knights are the best fighters in Tibia." },
		{ "king", text = "Hail to our King!" },
		{ "name", text = "You are joking, eh? Of course, you know me. I am Gregor, the first knight." },
		{ "gregor", text = "A great name, isn't it?" },
		{ "tibia", text = "Beautiful Tibia. And with our help everyone is save." },
		{ "time", text = "It is time to join the Knights!" },
		{ "knights", text = "Knights are the warriors of Tibia. Without us, no one would be safe. Every brave and strong man or woman can join us." },
		{ "bozo", text = "Some day someone will make something happen to him..." },
		{ "elane", text = "A bow might be a fine weapon for someone not strong enough to wield a REAL weapon." },
		{ "frodo", text = "I and my students often share a cask of beer or wine at Frodo's hut." },
		{ "gorn", text = "Always concerned with his profit. What a loss! He was adventuring with baxter in the old days." },
		{ "baxter", text = "He was an adventurer once." },
		{ "lynda", text = "Before she became a priest she won the Miss Tibia contest three times in a row." },
		{ "mcronald", text = "Peaceful farmers." },
		{ "ferumbras", text = "A fine game to hunt. But be careful, he cheats!" },
		{ "muriel", text = "Bah, go away with these sorcerer tricks. Only cowards use tricks." },
		{ "oswald", text = "What an idiot." },
		{ "quentin", text = "I will never understand this peaceful monks and priests." },
		{ "sam", text = "He has the muscles, but lacks the guts." },
		{ "tibianus", text = "Hail to our King!" },
		{ "outfit", text = "Only the bravest warriors may wear adorned helmets. They are traditionally awarded after having completed a difficult task for our guild." },
		-- Dialogue keywords the NPC answers on the official server
		{ "harkath bloodblade", text = "One of Tibia's greatest warriors and strategists." },
		{ "the first dragon", text = "I heard he moved to a dungeon." },
		{ "spellbook", text = "In a spellbook, your spells are listed. There you will find the pronunciation of each spell. If you want to buy one, visit Muriel, the sorcerer." },
		{ "excalibug", text = "Many brave warriors died on the quest to find that fabled weapon." },
		{ "vocation", text = "Your vocation is your profession. There are four vocations in Tibia: Knights, paladins, sorcerers, and druids." },
		{ "eclesius", text = "Now what would I have to do with a sorcerer? I have no need to talk to sorcerers." },
		{ "general", text = "General Harkath Bloodblade, a rolemodel." },
		{ "marvik", text = "Old Marvik saved life and limb of many of my boys and girls." },
		{ "lugri", text = "If he had some guts he would fight for what he's talking about." },
		{ "news", text = "Times of war are at hand." },
		{ "army", text = "I personally taught many of the guards." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if player:getStorageValue(Storage.Quest.U7_6.TheApeCity.Questline) <= 15 then
		npcHandler:say("Sorry but I don't have anything for you at the moment.", npc, creature)
		return true
	end

	local addonProgress = player:getStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet)
	if MsgContains(message, "task") then
		if not player:isPremium() then
			npcHandler:say("Sorry, but our tasks are only for premium warriors.", npc, creature)
			return true
		end

		if addonProgress < 1 then
			npcHandler:say("You mean you would like to prove that you deserve to wear such a helmet?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif addonProgress == 1 then
			npcHandler:say("Your current task is to bring me 100 perfect behemoth fangs, |PLAYERNAME|.", npc, creature)
		elseif addonProgress == 2 then
			npcHandler:say("Your current task is to retrieve the helmet of Ramsay the Reckless from Banuta, |PLAYERNAME|.", npc, creature)
		elseif addonProgress == 3 then
			npcHandler:say("Your current task is to obtain a flask of warrior's sweat, |PLAYERNAME|.", npc, creature)
		elseif addonProgress == 4 then
			npcHandler:say("Your current task is to bring me royal steel, |PLAYERNAME|.", npc, creature)
		elseif addonProgress == 5 then
			npcHandler:say("Please talk to Sam and tell him I sent you. I'm sure he will be glad to refine your helmet, |PLAYERNAME|.", npc, creature)
		else
			npcHandler:say("You've already completed the task and can consider yourself a mighty warrior, |PLAYERNAME|.", npc, creature)
		end
	elseif MsgContains(message, "behemoth fang") then
		if addonProgress == 1 then
			npcHandler:say("Have you really managed to fulfil the task and brought me 100 perfect behemoth fangs?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		else
			npcHandler:say("You're not serious asking that, are you? They come from behemoths, of course. Unless there are behemoth rabbits. Duh.", npc, creature)
		end
	elseif MsgContains(message, "ramsay the reckless helmet") then
		if addonProgress == 2 then
			npcHandler:say("Did you recover the helmet of Ramsay the Reckless?", npc, creature)
			npcHandler:setTopic(playerId, 4)
		else
			npcHandler:say("These pesky apes steal everything they can get their dirty hands on.", npc, creature)
		end
	elseif MsgContains(message, "sweat") then
		if addonProgress == 3 then
			npcHandler:say("Were you able to get hold of a flask with pure warrior's sweat?", npc, creature)
			npcHandler:setTopic(playerId, 5)
		else
			npcHandler:say("Warrior's sweat can be magically extracted from headgear worn by a true warrior, but only in small amounts. Djinns are said to be good at magical extractions.", npc, creature)
		end
	elseif MsgContains(message, "royal steel") then
		if addonProgress == 4 then
			npcHandler:say("Ah, have you brought the royal steel?", npc, creature)
			npcHandler:setTopic(playerId, 6)
		else
			npcHandler:say("Royal steel can only be refined by very skilled smiths.", npc, creature)
		end
	elseif npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			npcHandler:say({
				"Well then, listen closely. First, you will have to prove that you are a fierce and restless warrior by bringing me 100 perfect behemoth fangs. ...",
				"Secondly, please retrieve a helmet for us which has been lost a long time ago. The famous Ramsay the Reckless wore it when exploring an ape settlement. ...",
				"Third, we need a new flask of warrior's sweat. We've run out of it recently, but we need a small amount for the show battles in our arena. ...",
				"Lastly, I will have our smith refine your helmet if you bring me royal steel, an especially noble metal. ...",
				"Did you understand everything I told you and are willing to handle this task?",
			}, npc, creature, 100)
			npcHandler:setTopic(playerId, 2)
		elseif MsgContains(message, "no") then
			npcHandler:say("Bah. Then you will have to wait for the day these helmets are sold in shops, but that will not happen before hell freezes over.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			player:setStorageValue(Storage.OutfitQuest.Ref, math.max(0, player:getStorageValue(Storage.OutfitQuest.Ref)) + 1)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet, 1)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.MissionHelmet, 1)
			npcHandler:say("Alright then. Come back to me once you have collected 100 perfect behemoth fangs.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif MsgContains(message, "no") then
			npcHandler:say("Would you like me to repeat the task requirements then?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif npcHandler:getTopic(playerId) == 3 then
		if MsgContains(message, "yes") then
			if not player:removeItem(5893, 100) then
				npcHandler:say("Lying is not exactly honourable, |PLAYERNAME|. Shame on you.", npc, creature)
				return true
			end

			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet, 2)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.MissionHelmet, 2)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.RamsaysHelmetDoor, 1)
			npcHandler:say("I'm deeply impressed, brave Knight |PLAYERNAME|. I expected nothing less from you. Now, please retrieve Ramsay's helmet.", npc, creature)
		elseif MsgContains(message, "no") then
			npcHandler:say("There is no need to rush anyway.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 4 then
		if MsgContains(message, "yes") then
			if not player:removeItem(5924, 1) then
				npcHandler:say("Lying is not exactly honourable, |PLAYERNAME|. Shame on you.", npc, creature)
				return true
			end

			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet, 3)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.MissionHelmet, 3)
			npcHandler:say("Good work, brave Knight |PLAYERNAME|! Even though it is damaged, it has a lot of sentimental value. Now, please bring me warrior's sweat.", npc, creature)
		elseif MsgContains(message, "no") then
			npcHandler:say("There is no need to rush anyway.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 5 then
		if MsgContains(message, "yes") then
			if not player:removeItem(5885, 1) then
				npcHandler:say("Lying is not exactly honourable, |PLAYERNAME|. Shame on you.", npc, creature)
				return true
			end

			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet, 4)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.MissionHelmet, 4)
			npcHandler:say("Now that is a pleasant surprise, brave Knight |PLAYERNAME|! There is only one task left now: Obtain royal steel to have your helmet refined.", npc, creature)
		elseif MsgContains(message, "no") then
			npcHandler:say("There is no need to rush anyway.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 6 then
		if MsgContains(message, "yes") then
			if not player:removeItem(5887, 1) then
				npcHandler:say("Lying is not exactly honourable, |PLAYERNAME|. Shame on you.", npc, creature)
				return true
			end

			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.AddonHelmet, 5)
			player:setStorageValue(Storage.Quest.U7_8.KnightOutfits.MissionHelmet, 5)
			npcHandler:say("You truly deserve to wear an adorned helmet, brave Knight |PLAYERNAME|. Please talk to Sam and tell him I sent you. I'm sure he will be glad to refine your helmet.", npc, creature)
		elseif MsgContains(message, "no") then
			npcHandler:say("There is no need to rush anyway.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
