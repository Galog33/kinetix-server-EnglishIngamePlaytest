local toggleRashidStorage = false

local npcHandler = npc("Rashid of Island", {
	name = "Rashid",
	job = "sailor",
	outfit = { look = 146, head = 100, body = 100, legs = 119, feet = 115, addons = 2 },
	walks = { squares = 3 },
	shop = {
		{ "abyss hammer", sell = 20000 },
		{ "albino plate", sell = 1500 },
		{ "amber staff", sell = 8000 },
		{ "ancient amulet", sell = 200 },
		{ "assassin dagger", sell = 20000 },
		{ "bandana", sell = 150 },
		{ "beastslayer axe", sell = 1500 },
		{ "beetle necklace", sell = 1500 },
		{ "berserker", sell = 40000 },
		{ "blacksteel sword", sell = 6000 },
		{ "blessed sceptre", sell = 40000 },
		{ "bone shield", sell = 80 },
		{ "bonelord helmet", sell = 7500 },
		{ "brutetamer's staff", sell = 1500 },
		{ "buckle", sell = 7000 },
		{ "castle shield", sell = 5000 },
		{ "chain bolter", sell = 40000 },
		{ "chaos mace", sell = 9000 },
		{ "cobra crown", sell = 50000 },
		{ "coconut shoes", sell = 500 },
		{ "composite hornbow", sell = 25000 },
		{ "cranial basher", sell = 30000 },
		{ "crocodile boots", sell = 1000 },
		{ "crystal crossbow", sell = 35000 },
		{ "crystal mace", sell = 12000 },
		{ "crystal necklace", sell = 400 },
		{ "crystal ring", sell = 250 },
		{ "crystal sword", sell = 600 },
		{ "crystalline armor", sell = 16000 },
		{ "daramian mace", sell = 110 },
		{ "daramian waraxe", sell = 1000 },
		{ "dark shield", sell = 400 },
		{ "death ring", sell = 1000 },
		{ "demon shield", sell = 30000 },
		{ "demonbone amulet", sell = 32000 },
		{ "demonrage sword", sell = 36000 },
		{ "devil helmet", sell = 1000 },
		{ "diamond sceptre", sell = 3000 },
		{ "divine plate", sell = 55000 },
		{ "djinn blade", sell = 15000 },
		{ "doll", sell = 200 },
		{ "dragon scale mail", sell = 40000 },
		{ "dragon slayer", sell = 15000 },
		{ "dragonbone staff", sell = 3000 },
		{ "dreaded cleaver", sell = 10000 },
		{ "dwarven armor", sell = 30000 },
		{ "elvish bow", sell = 2000 },
		{ "emerald bangle", sell = 800 },
		{ "epee", sell = 8000 },
		{ "flower dress", sell = 1000 },
		{ "flower wreath", sell = 500 },
		{ "fur boots", sell = 2000 },
		{ "furry club", sell = 1000 },
		{ "glacier amulet", sell = 1500 },
		{ "glacier kilt", sell = 11000 },
		{ "glacier mask", sell = 2500 },
		{ "glacier robe", sell = 11000 },
		{ "glacier shoes", sell = 2500 },
		{ "gold ring", sell = 8000 },
		{ "golden armor", sell = 20000 },
		{ "golden legs", sell = 30000 },
		{ "goo shell", sell = 4000 },
		{ "griffin shield", sell = 3000 },
		{ "guardian halberd", sell = 11000 },
		{ "hammer of wrath", sell = 30000 },
		{ "headchopper", sell = 6000 },
		{ "heavy mace", sell = 50000 },
		{ "heavy machete", sell = 90 },
		{ "heavy trident", sell = 2000 },
		{ "helmet of the lost", sell = 2000 },
		{ "heroic axe", sell = 30000 },
		{ "hibiscus dress", sell = 3000 },
		{ "hieroglyph banner", id = 12482, sell = 500 },
		{ "horn", id = 19359, sell = 300 },
		{ "jade hammer", sell = 25000 },
		{ "krimhorn helmet", sell = 200 },
		{ "lavos armor", sell = 16000 },
		{ "leaf legs", sell = 500 },
		{ "leopard armor", sell = 1000 },
		{ "leviathan's amulet", sell = 3000 },
		{ "light shovel", sell = 300 },
		{ "lightning boots", sell = 2500 },
		{ "lightning headband", sell = 2500 },
		{ "lightning legs", sell = 11000 },
		{ "lightning pendant", sell = 1500 },
		{ "lightning robe", sell = 11000 },
		{ "lunar staff", sell = 5000 },
		{ "magic plate armor", sell = 90000 },
		{ "magma amulet", sell = 1500 },
		{ "magma boots", sell = 2500 },
		{ "magma coat", sell = 11000 },
		{ "magma legs", sell = 11000 },
		{ "magma monocle", sell = 2500 },
		{ "mammoth fur cape", sell = 6000 },
		{ "mammoth fur shorts", sell = 850 },
		{ "mammoth whopper", sell = 300 },
		{ "mastermind shield", sell = 50000 },
		{ "medusa shield", sell = 9000 },
		{ "mercenary sword", sell = 12000 },
		{ "model ship", sell = 1000 },
		{ "mycological bow", sell = 35000 },
		{ "mystic blade", sell = 30000 },
		{ "naginata", sell = 2000 },
		{ "nightmare blade", sell = 35000 },
		{ "noble axe", sell = 10000 },
		{ "norse shield", sell = 1500 },
		{ "onyx pendant", sell = 3500 },
		{ "orcish maul", sell = 6000 },
		{ "oriental shoes", sell = 15000 },
		{ "pair of iron fists", sell = 4000 },
		{ "paladin armor", sell = 15000 },
		{ "patched boots", sell = 2000 },
		{ "pharaoh banner", id = 12483, sell = 1000 },
		{ "pharaoh sword", sell = 23000 },
		{ "pirate boots", sell = 3000 },
		{ "pirate hat", sell = 1000 },
		{ "pirate knee breeches", sell = 200 },
		{ "pirate shirt", sell = 500 },
		{ "pirate voodoo doll", sell = 500 },
		{ "platinum amulet", sell = 2500 },
		{ "ragnir helmet", sell = 400 },
		{ "relic sword", sell = 25000 },
		{ "rift bow", sell = 45000 },
		{ "rift crossbow", sell = 45000 },
		{ "rift lance", sell = 30000 },
		{ "rift shield", sell = 50000 },
		{ "ring of the sky", sell = 30000 },
		{ "royal axe", sell = 40000 },
		{ "ruby necklace", sell = 2000 },
		{ "ruthless axe", sell = 45000 },
		{ "sacred tree amulet", sell = 3000 },
		{ "sapphire hammer", sell = 7000 },
		{ "scarab amulet", sell = 200 },
		{ "scarab shield", sell = 2000 },
		{ "shockwave amulet", sell = 3000 },
		{ "silver brooch", sell = 150 },
		{ "silver dagger", sell = 500 },
		{ "skull helmet", sell = 40000 },
		{ "skullcracker armor", sell = 18000 },
		{ "spiked squelcher", sell = 5000 },
		{ "steel boots", sell = 30000 },
		{ "swamplair armor", sell = 16000 },
		{ "taurus mace", sell = 500 },
		{ "tempest shield", sell = 35000 },
		{ "terra amulet", sell = 1500 },
		{ "terra boots", sell = 2500 },
		{ "terra hood", sell = 2500 },
		{ "terra legs", sell = 11000 },
		{ "terra mantle", sell = 11000 },
		{ "the justice seeker", sell = 40000 },
		{ "tortoise shield", sell = 150 },
		{ "vile axe", sell = 30000 },
		{ "voodoo doll", sell = 400 },
		{ "war axe", sell = 12000 },
		{ "war horn", sell = 8000 },
		{ "witch hat", sell = 5000 },
		{ "wyvern fang", sell = 1500 },
	},
	messages = {
		greet = "Ah, a customer! Be greeted, |PLAYERNAME|!",
		farewell = "Farewell, |PLAYERNAME|, may the winds guide your way.",
		walkaway = "Come back soon!",
		trade = "Take all the time you need to decide what you want!",
	},
	answers = {
		{ "job", text = "I am a travelling trader. I don't buy everything, though. And not from everyone, for that matter." },
		{ "name", text = "I am Rashid, son of the desert." },
		{ "offers", text = "Of course, old friend. You can also browse only armor, legs, shields, helmets, boots, weapons, enchanted weapons, jewelry or miscellaneous stuff." },
		{ "ab'dendriel", text = "Elves... I don't really trust them. All this talk about nature and flowers and treehugging... I'm sure there's some wicked scheme behind all this." },
		{ "desert", text = "My beloved hometown! Ah, the sweet scent of the desert sands, the perfect shape of the pyramids... stunningly beautiful." },
		{ "carlin", text = "I have to go to Carlin once in a while, since the queen wishes to see my exclusive wares in regular intervals." },
		{ "cormaya", text = "Cormaya? Not a good place to make business, it's way too far and small." },
		{ "darashia", text = "It's not the real thing, but almost as good. The merchants there claim ridiculous prices, which is fine for my own business." },
		{ "edron", text = "Ah yes, Edron! Such a lovely and quiet island! I usually make some nice business there." },
		{ "fibula", text = "Too few customers there, it's not worth the trip." },
		{ "greenshore", text = "Um... I don't think so." },
		{ "kazordoon", text = "I don't like being underground much. I also tend to get lost in these labyrinthine dwarven tunnels, so I rather avoid them." },
		{ "liberty bay", text = "When you avoid the slums, it's a really pretty city. Almost as pretty as the governor's daughter." },
		{ "northport", text = "Um... I don't think so." },
		{ "port hope", text = "I like the settlement itself, but I don't set my foot into the jungle. Have you seen the size of these centipedes??" },
		{ "senja", text = "Um... I don't think so." },
		{ "svargrond", text = "I wish it was a little bit warmer there, but with a good mug of barbarian mead in your tummy everything gets a lot cosier." },
		{ "thais", text = "I feel uncomfortable and rather unsafe in Thais, so I don't really travel there." },
		{ "vega", text = "Um... I don't think so." },
		{ "venore", text = "Although it's the flourishing trade centre of Tibia, I don't like going there. Too much competition for my taste." },
		{ "time", text = "It's almost time to journey on." },
		{ "king", text = "Kings, queens, emperors and kaliphs... everyone claims to be different and unique, but actually it's the same thing everywhere." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		if os.date("%A") == "Monday" then
			if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission01) < 1 then
				npcHandler:say("Well, you could attempt the mission to become a recognised trader, but it requires a lot of travelling. Are you willing to try?", npc, creature)
				npcHandler:setTopic(playerId, 1)
			elseif player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission01) == 1 then
				npcHandler:say("Have you managed to obtain a rare deer trophy for my customer?", npc, creature)
				npcHandler:setTopic(playerId, 3)
			end
		elseif os.date("%A") == "Tuesday" then
			if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission01) == 2 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) < 1 then
				npcHandler:say("So, my friend, are you willing to proceed to the next mission to become a recognised trader?", npc, creature)
				npcHandler:setTopic(playerId, 4)
			elseif player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) == 4 then
				npcHandler:say("Did you bring me the package?", npc, creature)
				npcHandler:setTopic(playerId, 6)
			end
		elseif os.date("%A") == "Wednesday" then
			if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02) == 5 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission03) < 1 then
				npcHandler:say("So, my friend, are you willing to proceed to the next mission to become a recognised trader?", npc, creature)
				npcHandler:setTopic(playerId, 7)
			elseif player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission03) == 2 then
				npcHandler:say("Have you brought the cheese?", npc, creature)
				npcHandler:setTopic(playerId, 9)
			end
		elseif os.date("%A") == "Thursday" then
			if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission03) == 3 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission04) < 1 then
				npcHandler:say("So, my friend, are you willing to proceed to the next mission to become a recognised trader?", npc, creature)
				npcHandler:setTopic(playerId, 10)
			elseif player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission04) == 2 then
				npcHandler:say("Have you brought the vase?", npc, creature)
				npcHandler:setTopic(playerId, 12)
			end
		elseif os.date("%A") == "Friday" then
			if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission04) == 3 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05) < 1 then
				npcHandler:say("So, my friend, are you willing to proceed to the next mission to become a recognised trader?", npc, creature)
				npcHandler:setTopic(playerId, 13)
			elseif player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05) == 2 then
				npcHandler:say("Have you brought a cheap but good crimson sword?", npc, creature)
				npcHandler:setTopic(playerId, 15)
			end
		elseif os.date("%A") == "Saturday" then
			if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05) == 3 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission06) < 1 then
				npcHandler:say("So, my friend, are you willing to proceed to the next mission to become a recognised trader?", npc, creature)
				npcHandler:setTopic(playerId, 16)
			elseif player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission06) == 1 then
				npcHandler:say("Have you brought me a gold fish??", npc, creature)
				npcHandler:setTopic(playerId, 18)
			end
		elseif os.date("%A") == "Sunday" then
			if player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission06) == 2 and player:getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission07) ~= 1 then
				npcHandler:say("Ah, right. <ahem> I hereby declare you - one of my recognised traders! Feel free to offer me your wares!", npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission07, 1)
				player:addAchievement("Recognised Trader")
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"Very good! I need talented people who are able to handle my wares with care, find good offers and the like, so I'm going to test you. ...",
				"First, I'd like to see if you can dig up rare wares. Something like a ... mastermind shield! ...",
				"Haha, just kidding, fooled you there, didn't I? Always control your nerves, that's quite important during bargaining. ...",
				"Okay, all I want from you is one of these rare deer trophies. I have a customer here in Svargrond who ordered one, so I'd like you to deliver it tome while I'm in Svargrond. ...",
				"Everything clear and understood?",
			}, npc, creature)

			npcHandler:setTopic(playerId, 2)
		elseif npcHandler:getTopic(playerId) == 2 then
			npcHandler:say("Fine. Then get a hold of that deer trophy and bring it to me while I'm in Svargrond. Just ask me about your mission.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission01, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeItem(7397, 1) then
				npcHandler:say("Well done! I'll take that from you. <snags it> Come see me another day, I'll be busy for a while now. ", npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission01, 2)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 4 then
			npcHandler:say({
				"Alright, that's good to hear. From you as my trader and deliveryman, I expect more than finding rare items. ...",
				"You also need to be able to transport heavy wares, weaklings won't get far here. I have ordered a special package from Edron. ...",
				"Pick it up from Willard and bring it back to me while I'm in Liberty Bay. Everything clear and understood?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 5)
		elseif npcHandler:getTopic(playerId) == 5 then
			npcHandler:say("Fine. Then off you go, just ask Willard about the 'package for Rashid'.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 6 then
			if player:removeItem(145, 1) then
				npcHandler:say("Great. Just place it over there - yes, thanks, that's it. Come see me another day, I'll be busy for a while now. ", npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission02, 5)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 7 then
			npcHandler:say({
				"Well, that's good to hear. From you as my trader and deliveryman, I expect more than carrying heavy packages. ...",
				"You also need to be fast and deliver wares in time. I have ordered a very special cheese wheel made from Darashian milk. ...",
				"Unfortunately, the high temperature in the desert makes it rot really fast, so it must not stay in the sun for too long. ...",
				"I'm also afraid that you might not be able to use ships because of the smell of the cheese. ...",
				"Please get the cheese from Miraia and bring it to me while I'm in Port Hope. Everything clear and understood?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 8)
		elseif npcHandler:getTopic(playerId) == 8 then
			npcHandler:say("Okay, then please find Miraia in Darashia and ask her about the {'scarab cheese'}.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission03, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 9 then
			if player:removeItem(169, 1) then
				npcHandler:say("Mmmhh, the lovely odeur of scarab cheese! I really can't understand why most people can't stand it. Thanks, well done! ", npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission03, 3)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 10 then
			npcHandler:say({
				"Well, that's good to hear. From you as my trader and deliveryman, I expect more than bringing stinky cheese. ...",
				"I wonder if you are able to deliver goods so fragile they almost break when looked at. ...",
				"I have ordered a special elven vase from Briasol in Ab'Dendriel. Get it from him and don't even touch it, just bring it to me while I'm in Ankrahmun. Everything clear and understood?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 11)
		elseif npcHandler:getTopic(playerId) == 11 then
			npcHandler:say("Okay, then please find {Briasol} in {Ab'Dendriel} and ask for a {'fine vase'}.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission04, 1)
			player:addMoney(1000)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 12 then
			if player:removeItem(227, 1) then
				npcHandler:say("I'm surprised that you managed to bring this vase without a single crack. That was what I needed to know, thank you. ", npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission04, 3)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 13 then
			npcHandler:say({
				"Fine! There's one more skill that I need to test and which is cruicial for a successful trader. ...",
				"Of course you must be able to haggle, else you won't survive long in this business. To make things as hard as possible for you, I have the perfect trade partner for you. ...",
				"Dwarves are said to be the most stubborn of all traders. Travel to {Kazordoon} and try to get the smith {Uzgod} to sell a {crimson sword} to you. ...",
				"Of course, it has to be cheap. Don't come back with anything more expensive than 400 gold. ...",
				"And the quality must not suffer, of course! Everything clear and understood?",
				"Dwarves are said to be the most stubborn of all traders. Travel to Kazordoon and try to get the smith Uzgod to sell a crimson sword to you. ...",
			}, npc, creature)
			npcHandler:setTopic(playerId, 14)
		elseif npcHandler:getTopic(playerId) == 14 then
			npcHandler:say("Okay, I'm curious how you will do with {Uzgod}. Good luck!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 15 then
			if player:removeItem(7385, 1) then
				npcHandler:say("Ha! You are clever indeed, well done! I'll take this from you. Come see me tomorrow, I think we two might get into business after all.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission05, 3)
				npcHandler:setTopic(playerId, 0)
			end
		elseif npcHandler:getTopic(playerId) == 16 then
			npcHandler:say({
				"My friend, it seems you have already learnt a lot about the art of trading. I think you are more than worthy to become a recognised trader. ...",
				"There is just one little favour that I would ask from you... something personal, actually, forgive my boldness. ...",
				"I have always dreamed to have a small pet, one that I could take with me and which wouldn't cause problems. ...",
				"Could you - just maybe - bring me a small goldfish in a bowl? I know that you would be able to get one, wouldn't you?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 17)
		elseif npcHandler:getTopic(playerId) == 17 then
			npcHandler:say("Thanks so much! I'll be waiting eagerly for your return then.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission06, 1)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 18 then
			if player:removeItem(5929, 1) then
				npcHandler:say("Thank you!! Ah, this makes my day! I'll take the rest of the day off to get to know this little guy. Come see me tomorrow, if you like.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission06, 2)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

local function onTradeRequest(npc, creature)
	if toggleRashidStorage and Player(creature):getStorageValue(Storage.Quest.U8_1.TheTravellingTrader.Mission07) ~= 1 then
		npcHandler:say("Sorry, but you do not belong to my exclusive customers. I have to make sure that I can trust in the quality of your wares.", npc, creature)
		return false
	end

	return true
end

npcHandler:setCallback(CALLBACK_ON_TRADE_REQUEST, onTradeRequest)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
