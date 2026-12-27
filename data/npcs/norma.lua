local npcHandler = npc("Norma", {
	outfit = { look = 136, head = 78, body = 76, legs = 72, feet = 96, addons = 2 },
	says = {
		"Great drinks and snacks at fair prices!",
		"You know you want a party after all that tiring hunting!",
		"<sings> ... are a girl's best friieeend...",
		"Sing and dance at my bar! Yeah!",
		"Best place in town! Come to my bar!",
	},
	shop = {
		{ "bread", buy = 3 },
		{ "cheese", buy = 5 },
		{ "egg", buy = 2 },
		{ "mug of beer", id = 2880, buy = 3, count = 3 },
		{ "mug of lemonade", id = 2880, buy = 2, count = 12 },
		{ "mug of milk", id = 2880, buy = 2, count = 6 },
		{ "mug of wine", id = 2880, buy = 3, count = 2 },
		{ "party cake", buy = 50 },
	},
	messages = {
		walkaway = "Hey, where are you going? We've just started!",
		farewell = "Come back soon!",
		trade = "Take all the time you need to decide what you want!",
		greet = "Welcome, welcome! Have a seat! If you like a drink or something to eat, just ask me for a {trade}!",
	},
	answers = {
		{ "hint", run = StdModule.rookgaardHints },
		{ "name", text = "Well, my name is {Norma}." },
		{ "job", text = "I used to be a merchant, but being a barkeeper is so much more fun. It's been my dream since I was a little girl." },
		{ "time", text = "It's about |TIME|. Time just flies, doesn't it?" },
		{ "merchant", text = "To view the offers of a merchant, simply talk to him or her and ask for a {trade}. They will gladly show you their offers and also the things they buy from you." },
		{ "how", "are", "you", text = "I've never been better! I love my new {job}!" },
		{ "weapon", text = "No sorry, I'm out of that business. Please ask {Obi} or {Lee'Delle} if you need a weapon." },
		{ "equipment", text = "As an adventurer, you should always have at least a {backpack}, a {rope}, a {shovel}, a {weapon}, an {armor} and a {shield}." },
		{ "monster", text = "Ah, the monsters are far away. Let's party now!" },
		{ "dungeon", text = "If you really want to talk about dungeons, visit Dallheim on the bridge near my bar." },
		{ "sewer", text = "Ewww, I don't even want to think about the smell from the sewers right now!" },
		{ "king", text = "Oooh, I wouldn't dare gossiping about the king. He might have his spies here somewhere, you know." },
		{ "tibia", text = "This is the world we live in, oh-oh-oh, and these are the hands we're given, oh-oh... oh, I'm sorry, I got carried away!" },
		{ "premium", text = "As a premium adventurer you have many advantages, you should check them out!" },
		{ "drink", text = "I serve the best drinks in town! What's it gonna be, lemonade? Wine? Milk? Beer? Just ask me for a {trade}!" },
		{ "temple", text = "The temple is a good place to visit if you're in urgent need for healing." },
		{ "help", also = { "information" }, text = "Well, the only help I could give you are some general {hints}. And a delicious {drink} along with it." },
		{ "backpack", also = { "rope", "shovel", "fishing" }, text = "No sorry, I'm out of that business. Please ask {Al Dee} or {Lee'Delle} if you need equipment." },
		{ "armor", also = { "shield" }, text = "No sorry, I'm out of that business. Please ask {Dixi} or {Lee'Delle} if you need equipment." },
		{ "offer", also = { "sell", "buy", "wares", "stuff" }, text = "Oh, would you like something to eat or drink? Ask me for a {trade} to see my offers!" },
		-- Names
		{ "mary", text = "<gets a dreamy look in her eyes>" },
		{ "al", "dee", text = "Al Dee treats his customers friendly, but he's badmouthing them once he had a few beers." },
		{ "amber", text = "I'm curious about her adventures. She really should come here more often!" },
		{ "billy", text = "He got lucky when Willie and him played a game of dice about who gets to farm on which side of the river. Ever since, Willie holds a grudge against him." },
		{ "willie", text = "Hehe, that guy doesn't pretend to be anyone that he isn't. He is what he is - rude, but honest." },
		{ "tom", text = "Oh shush! It's kinda disgusting when he walks in here with animal blood on his hands!" },
		{ "seymour", text = "What Seymour doesn't teach you is how much fun you can have here!" },
		{ "zirella", text = "I invited her to my bar, but she refused. Oh well, it was worth a try!" },
		{ "santiago", text = "I think that poor guy never gets a break from work. At least he never comes here." },
		{ "paulie", text = "That guy seriously needs some partying and a girlfriend." },
		{ "oracle", text = "The oracle is on the top floor of the academy. You should go there once you are level 8 to leave this island." },
		{ "obi", text = "I think it's rather strange that he lives here with his granddaughter. No one's ever seen the parents of {Dixi}." },
		{ "norma", text = "I hate that name, it sounds so boring. Almost like 'normal'. I think I should change my name to something more exciting. Like... Marylin! Oh, what a glamorous sound!" },
		{ "dixi", text = "She told me that she dreams of leaving this island to go on a big adventure." },
		{ "loui", text = "They tell me strange stories about him and some monsters in a hole. Weird!" },
		{ "lee'delle", text = "That girl thinks that she is soooo special and 'high society'. We used to be friends, but well, things change." },
		{ "hyacinth", text = "That's probably someone I'll never see in my bar." },
		{ "cipfried", text = "<giggles> That monk with his holier-than-thou attitude hasn't anything against a good mug of wine now and then." },
		{ "dallheim", also = { "zerbrus" }, text = "If you listen to him, you could get the impression my little bar is the devil himself. He says he has more work now keeping drunken adventurers in than monsters out of the city. Such an exaggeration!" },
	},
})

--[[
addon
Pretty, isn't it? I made it myself, but I could teach you how to do that if you like. What do you say?
hat
13:44 Norma: Pretty, isn't it? I made it myself, but I could teach you how to do that if you like. What do you say?
yes
13:44 Norma: Okay, here we go, listen closely! I need a few things... a basic hat of course, maybe a legion helmet would do. Then about 100 chicken feathers... and 50 honeycombs as glue. That's it, come back to me once you gathered it!!
]]
local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "addon") or MsgContains(message, "outfit") or MsgContains(message, "hat") then
		if player:getStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonHatRook) == 1 then
			npcHandler:say("Oh, you're back already? Did you bring a legion helmet, 100 chicken feathers and 50 honeycombs?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif player:getStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.MissionHatRook) < 1 then
			npcHandler:say("Pretty, isn't it? I made it myself, but I could teach you how to do that if you like. What do you say?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end

		return true
	end

	if npcHandler:getTopic(playerId) == 1 then
		if MsgContains(message, "yes") then
			player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonHatRook, 1)
			player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.MissionHatRook, 1)
			npcHandler:say("Okay, here we go, listen closely! I need a few things... a basic hat of course, maybe a legion helmet would do. Then about 100 chicken feathers... and 50 honeycombs as glue.That's it, come back to me once you gathered it!!", npc, creature)
		else
			npcHandler:say("Aw, I guess you don't like feather hats. No big deal.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	elseif npcHandler:getTopic(playerId) == 2 then
		if MsgContains(message, "yes") then
			if player:getItemCount(3374) < 1 then
				npcHandler:say("Sorry, but I can't see a legion helmet.", npc, creature)
			elseif player:getItemCount(5890) < 100 then
				npcHandler:say("Sorry, but you don't enough chicken feathers.", npc, creature)
			elseif player:getItemCount(5902) < 50 then
				npcHandler:say("Sorry, but you don't have enough honeycombs.", npc, creature)
			else
				npcHandler:say("Great job! That must have taken a lot of work. Okay, you put it like this... then glue like this... here!", npc, creature)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				player:removeItem(3374, 1)
				player:removeItem(5902, 50)
				player:removeItem(5890, 100)
				player:addOutfitAddon(136, 2)
				player:addOutfitAddon(128, 2)
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.MissionHatRook, 0)
				player:setStorageValue(Storage.Quest.U7_8.CitizenOutfitsRook.AddonHatRook, 2)
			end
		else
			npcHandler:say("Maybe another time.", npc, creature)
		end
		npcHandler:setTopic(playerId, 0)
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
