local npcHandler = npc("Jerom", {
	job = "trader",
	outfit = { look = 132, head = 76, body = 78, legs = 78, feet = 114, addons = 1 },
	says = {
		"My house! Uahahahaha <sniffs>.",
		"Dear gods! My precious house, DESTROYED!!",
		"Oh no!! What am I supposed to do now?!?",
	},
	messages = {
		farewell = "Bye.",
		walkaway = "Bye.",
		greet = "Hello. Sorry, but I'm not in the best {mood} today.",
	},
	answers = {
		{ "ankrahmun", text = "The only animal to catch there is the cobra and most people don't like to keep one as a pet." },
		{ "bat", also = { "bug", "lion", "wolf", "deer", "rotworm", "slime", "squirrel" }, text = "Who wants such an animal as a pet?!?!" },
		{ "carlin", text = "Those amazons denied making business with me. You know the reason?!? I tell you, the reason was that I am MALE! Ridiculous!" },
		{ "cat", text = "For sure, I would have offered cats!" },
		{ "daniel", also = { "steelsoul" }, text = "He gave me the permission to open up a pet shop here. I paid him almost everything I got!" },
		{ "dog", text = "I made contact with Svargrond! A guy named Buddel wanted to sell me a three-headed dog. I haven't seen it yet, but imagine how much money I could make by breeding such a pet!!" },
		{ "edron", text = "I like it here, at least the town. I was warned that there are nasty creatures outside the town walls but I didn't expect anything to happen so close to town!" },
		{ "farm", also = { "pet", "country" }, text = "I was always good with animals. My parents had a farm, the McRonalds farm. Maybe you know it. Anyway, I had the idea that people may like to have animals as companions and so one led to another." },
		{ "frog", text = "I'd go mad listening to this 'ribbit' the whole time. But each to his own!" },
		{ "job", also = { "mood", "work" }, text = "I'm new here in Edron. I wanted to open up a pet shop. But now I'm ruined, uahahahaha <sniffs>." },
		{ "king", also = { "tibianus" }, text = "I need to write a letter to the king. I'm not sure if those 2 million gold coins that Daniel Steelsoul demanded from me weren't too much." },
		{ "liberty bay", text = "I'm there from time to time, catching frogs. People like their bright colours." },
		{ "name", text = "My name is Jerom but no need to remember my name. All my belongings are destroyed and stolen. I'll be gone soon!" },
		{ "parrot", text = "Raymond Striker offered me a contract to export parrots from Meriana but I won't need them anymore now that I'm ruined." },
		{ "port hope", text = "Not a very good spot to catch animals. At least no animals that pass off as pets." },
		{ "races", text = "Yesterday I would have said that I like all creatures of Tibia but TODAY my life has changed! When I catch this stinking troll!!" },
		{ "rat", text = "True, why not keep a rat as a pet! They can eat your trash, live inside your walls and you don't have to worry if one dies ! Could be a huge success....if I weren't ruined!!!!" },
		{ "revenge", text = "That would be a mission for a hero." },
		{ "ship", text = "Well, I don't see any other way than going back to my home country now." },
		{ "snake", also = { "spider" }, text = "Good idea! Easy to catch and once the owner has been bitten, he can't sue me anymore, hehehe!!.... but wait....I forgot....I'm ruined, uahahahaha <sniffs>." },
		{ "thais", text = "I never make profit in Thais and most of the time I get robbed. I stopped visiting Thais for business some years ago." },
		{ "trade", also = { "merchant" }, text = "I don't have anything to earn a living with, everything is destroyed! Otherwise I could offer you pets." },
		{ "troll", also = { "rock" }, text = "I saw a troll rummaging in the remains of my house last night! I'm sure this creature is behind that! But I am too weak to take revenge." },
		{ "what", also = { "happen", "house", "accident" }, text = "I've been to town and on my way back I heard a deafening sound. Then I saw that the sound came from a huge rock smashing my house." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()
	local mission = Storage.Quest.U8_2.TrollSabotage
	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if MsgContains(message, "mission") or MsgContains(message, "quest") then
		if player:getStorageValue(Storage.Quest.U8_2.TrollSabotageQuest.Questline) < 1 then
			npcHandler:say({
				"I'm not sure but I suppose that an evil troll lives in the mountains here! I saw him rummaging in the ruins of my house. ...",
				"I took a closer look and found my family casket ripped open. It contained a precious necklace. If I had it back, I could sell it and start over! ...",
				"Could you look for this mean beast, find out why he did and either get me some money ormy necklace to rebuild my business?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		elseif player:getStorageValue(Storage.Quest.U8_2.TrollSabotageQuest.Questline) == 2 and player:removeItem(7754, 1) then
			npcHandler:say("Thank you sooo much <sniffs>. Well, you know I lost everything, but recently I found this strange rope here. I don't need it, here take it!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_2.TrollSabotageQuest.Questline, 3)
			player:addItem(646, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Great! Finally, some light at the end of the tunnel! Come back and ask me for the quest when you solved this mystery!", npc, creature)
			player:setStorageValue(Storage.Quest.U8_2.TrollSabotageQuest.Questline, 1)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
