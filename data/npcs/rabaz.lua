local npcHandler = npc("Rabaz", {
	outfit = { look = 130, head = 39, body = 38, legs = 1, feet = 1 },
	shop = {
		potions = {
			{ "empty potion flask", sell = 5 },
			{ "empty potion flask", id = 284, sell = 5 },
			{ "empty potion flask", id = 285, sell = 5 },
			{ "great health potion", buy = 225 },
			{ "great mana potion", buy = 158 },
			{ "superior mana potion", buy = 254 },
			{ "distilled superior mana potion", buy = 381 },
			{ "distilled ultimate mana potion", buy = 732 },
			{ "great spirit potion", buy = 254 },
			{ "health potion", buy = 50 },
			{ "mana potion", buy = 56 },
			{ "strong health potion", buy = 115 },
			{ "strong mana potion", buy = 108 },
			{ "supreme health potion", buy = 650 },
			{ "ultimate health potion", buy = 379 },
			{ "ultimate mana potion", buy = 488 },
			{ "ultimate spirit potion", buy = 488 },
			{ "vial", sell = 5 },
		},
		runes = {
			{ "avalanche rune", buy = 64 },
			{ "blank rune", buy = 10 },
			{ "chameleon rune", buy = 210 },
			{ "convince creature rune", buy = 80 },
			{ "cure poison rune", buy = 65 },
			{ "destroy field rune", buy = 15 },
			{ "energy field rune", buy = 38 },
			{ "energy wall rune", buy = 85 },
			{ "explosion rune", buy = 31 },
			{ "fire bomb rune", buy = 147 },
			{ "fire field rune", buy = 28 },
			{ "fire wall rune", buy = 61 },
			{ "great fireball rune", buy = 64 },
			{ "heavy magic missile rune", buy = 12 },
			{ "intense healing rune", buy = 95 },
			{ "light magic missile rune", buy = 4 },
			{ "poison field rune", buy = 21 },
			{ "poison wall rune", buy = 52 },
			{ "stalagmite rune", buy = 12 },
			{ "sudden death rune", buy = 162 },
			{ "ultimate healing rune", buy = 175 },
		},
		wands = {
			{ "chiller", id = 21350, buy = 250 },
			{ "hailstorm rod", buy = 15000 },
			{ "moonlight rod", buy = 1000 },
			{ "necrotic rod", buy = 5000 },
			{ "northwind rod", buy = 7500 },
			{ "scorcher", id = 21348, buy = 250 },
			{ "snakebite rod", buy = 500 },
			{ "springsprout rod", buy = 18000 },
			{ "terra rod", buy = 10000 },
			{ "underworld rod", buy = 22000 },
			{ "wand of cosmic energy", buy = 10000 },
			{ "wand of decay", buy = 5000 },
			{ "wand of draconia", buy = 7500 },
			{ "wand of dragonbreath", buy = 1000 },
			{ "wand of inferno", buy = 15000 },
			{ "wand of starstorm", buy = 18000 },
			{ "wand of voodoo", buy = 22000 },
			{ "wand of vortex", buy = 500 },
		},
		["exercise weapons"] = {
			{ "durable exercise rod", buy = 1562500, count = 1800 },
			{ "durable exercise wand", buy = 1562500, count = 1800 },
			{ "exercise rod", buy = 434028, count = 500 },
			{ "exercise wand", buy = 434028, count = 500 },
			{ "lasting exercise rod", buy = 12500000, count = 14400 },
			{ "lasting exercise wand", buy = 12500000, count = 14400 },
		},
		others = {
			{ "spellwand", sell = 299 },
		},
		shields = {
			{ "spellbook", buy = 150 },
			{ "spellbook of the novice", buy = 75 },
		},
	},
	messages = {
		greet = "Ah, a customer! Please feel free to browse my wares, |PLAYERNAME|.",
		farewell = "Good bye.",
		walkaway = "Good bye.",
		trade = "Have a look. But perhaps you just want to see my |SHOPS|.",
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U8_6.AnInterestInBotany.Questline) < 1 then
			npcHandler:setTopic(playerId, 1)
			npcHandler:say({
				"Why yes, there is indeed some minor issue I could need your help with. I was always a friend of nature and it was not recently I discovered the joys of plants, growths, of all the flora around us. ...",
				"Botany my friend. The study of plants is of great importance for our future. Many of the potions we often depend on are made of plants you know. Plants can help us tending our wounds, cure us from illness or injury. ...",
				"I am currently writing an excessive compilation of all the knowledge I have gathered during my time here in Farmine and soon hope to publish it as 'Rabaz' Unabridged Almanach Of Botany'. ...",
				"However, to actually complete my botanical epitome concerning Zao, I would need someone to enter these dangerous lands. Someone able to get closer to the specimens than I can. ...",
				"And this is where you come in. There are two extremely rare species I need samples from. Typically not easy to come by but it should not be necessary to venture too far into Zao to find them. ...",
				"Explore the anterior outskirts of Zao, use my almanach and find the two specimens with missing samples on their pages. The almanach can be found in a chest in my storage, next to my shop. It's the door over there. ...",
				"If you lose it I will have to write a new one and put it in there again - which will undoubtedly take me a while. So keep an eye on it on your travels. ...",
				"Once you find what I need, best use a knife to carefully cut and gather a leaf or a scrap of their integument and press it directly under their appropriate entry into my botanical almanach. ...",
				"Simply return to me after you have done that and we will discuss your reward. What do you say, are you in?",
			}, npc, creature)
		elseif player:getStorageValue(Storage.Quest.U8_6.AnInterestInBotany.Questline) == 3 then
			npcHandler:setTopic(playerId, 2)
			npcHandler:say("Well fantastic work, you gathered both samples! Now I can continue my work on the almanach, thank you very much for your help indeed. Can I take a look at my book please?", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.DefaultStart, 1)
			player:setStorageValue(Storage.Quest.U8_6.AnInterestInBotany.Questline, 1)
			player:setStorageValue(Storage.Quest.U8_6.AnInterestInBotany.ChestDoor, 0)
			npcHandler:say("Yes? Yes! That's the enthusiasm I need! Remember to bring a sharp knife to gather the samples, plants - even mutated deformed plants - are very sensitive you know. Off you go and be careful out there, Zao is no place for the feint hearted mind you.", npc, creature)
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:removeItem(11699, 1) then
				player:addItem(11700, 1)
				player:addItem(3035, 10)
				player:addExperience(3000, true)
				player:setStorageValue(Storage.Quest.U8_6.AnInterestInBotany.Questline, 4)
				npcHandler:say({
					"Ah, thank you. Now look at that texture and fine colour, simply marvellous. ...",
					"I hope the sun in the steppe did not exhaust you too much? Shellshock. A dangerous foe in the world of field science and exploration. ...",
					"Here, I always wore this comfortable hat when travelling, take it. It may be of use for you on further reconnaissances in Zao. Again you have my thanks, friend.",
				}, npc, creature)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Oh, you don't have my book.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
