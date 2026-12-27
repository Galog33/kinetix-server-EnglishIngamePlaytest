local npcHandler = npc("Iskan", {
	job = "banker",
	outfit = { look = 143, head = 38, body = 116, legs = 38, feet = 19 },
	answers = {
		{ "do for you", also = { "job", "shop" }, text = "I run the dog sled service from this city to {Nibelor}." },
		{ "name", text = "I am Iskan." },
		{ "nibelor", text = "I can bring you to Nibelor with the sled if you want to. Just ask for a {passage}." },
		{ "city", also = { "svargrond" }, text = "This city seems to be growing every day. First, there have been only a few huts and now ... look around, houses everywhere." },
		{ "barbarian", text = "Our people are very proud and honest. I guess that's more than most people can say about themselves and their people, right boys?" },
		{ "rumours", text = "I heard something about a ship crashing in the shelf ice between Nibelor and Grimlund. If I were you, I wouldn't go to chakoya terrain. It's pretty dangerous." },
		{ "chakoya", text = "Nasty little beasts. Me and the boys had quite some bloody encounters with them on the ice." },
		{ "monsters", text = "The boys warn me in advance if a monster is around." },
		{ "cult", text = "My boys did not like the guys that were travelling through our city, and I trust in their instincts. Isn't it so, boys?" },
		{ "yeti", text = "The yeti is real and dangerous." },
		{ "test", text = "I am not sure what to think about this new custom to accept foreigners as one of us after passing that test. But it's the Jarl's decision, not mine." },
		{ "camps", text = "The raiders camps are far to the south. There are three of them. Small camp sites of raiding parties might be found almost anywhere though." },
		{ "raiders", text = "They are sometimes trying to catch me and the boys. Such fools, they will never get us. Right, boys?" },
		{ "enemies", text = "The boys can tell who's an enemy just by the smell." },
		{
			"bonelords",
			text = {
				"I'll tell you something. I have seen such a creature once, far on the ice to the east. It was the coldest winter I can remember and the chakoyas were roaming the ice almost everywhere. ...",
				"To evade them, me and the boys had to walk a long way to a spot where the ice was treacherous and thin. ...",
				"And there I've seen such a creature. The boys went almost mad and I turned my sled immediately. No idea how we made it home. True story.",
			},
		},
		{ "edron", also = { "thais", "carlin", "venore", "port hope" }, text = "Me and the boys care only about our own territory." },
		{ "druids", text = "I guess their healing powers are almost as useful as those of our shamans." },
		{ "shamans", text = "I guess there are guys like me that have a talent to talk to dogs and there are guys like the shamans that have the talent to talk to spirits." },
		{ "king", also = { "queen" }, text = "We don't need any kings or queens. Am I right, boys? Yeah, I am." },
		{ "leader", text = "Sven the Younger is our current Jarl. For my standards he's still a puppy, but a smart one at least." },
		{ "excalibug", text = "Yeah, where could it be. That's the question." },
		{ "ferumbras", text = "Easy, boys! Don't mention that name again. Makes the boys nuts, ye know?" },
		{ "gods", also = { "uman", "zathroth", "banor" }, text = "In my whole long life, I've not seen any sign of those gods the people of the south are constantly talking about." },
		{ "chyll", text = "The icy father. We know him all too well, am I right boys? He has claimed so many old friends in all those years. So many." },
	},
})

local function greetCallback(npc, player)
	if player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) < 8 then
		npcHandler:setMessage(MESSAGE_GREET, "You are not one of us. I don't want to talk to you.")
	elseif player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.HuskyKill) >= 1 then
		npcHandler:setMessage(MESSAGE_GREET, "I was told you have been killing huskies here in Svargrond! Never do that again, okay? They are precious animals for us. Give me 500 gold and I will forget that incident without telling it to Jarl Sven. Okay?")
	elseif player:hasAchievement("Warlord of Svargrond") then
		npcHandler:setMessage(MESSAGE_GREET, "HAIL to the Warlord of the arena! |PLAYERNAME|, Hero of Svargrond! What can I {do for you}?")
	elseif player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) == 8 then
		npcHandler:setMessage(MESSAGE_GREET, "Greetings. What can I {do for you}?")
	end
	return true
end

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end
	if player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) < 8 then
		return true
	end
	if MsgContains(message, "passage") then
		if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) >= 3 then
			npcHandler:say("So, do you want a passage to Nibelor my friend?", npc, creature)
		else
			npcHandler:say("Do you want to Nibelor?", npc, creature)
		end
		npcHandler:setTopic(playerId, 2)
	elseif MsgContains(message, "mission") then
		if player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) >= 8 then -- if Barbarian Test absolved
			if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) == 1 then
				npcHandler:say({
					"Well, one of the boys has run away. I think he got the scent of some beast. He's young and inexperienced so I can't blame the cub ...",
					"I would like you to see after him. He should be somewhere north west of the town. He is probably marking his territory so you should be able to find his trace. Are you willing to do that?",
				}, npc, creature)
				npcHandler:setTopic(playerId, 1)
			elseif player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) == 2 then
				npcHandler:say("You are a friend of mine and the boys now. I tell you something. If you ever need to go to the isle of Nibelor, just ask me for a {passage}.", npc, creature)
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline, 3)
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission01, 3) -- Questlog The Ice Islands Quest, Befriending the Musher
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("I have now no mission for you.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		else
			npcHandler:say("Sorry but I only give missions to those who are considered a true Barbarian. ", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.HuskyKill) >= 1 then
			if player:removeMoneyBank(500) then
				npcHandler:say("Alright, we are even!", npc, creature)
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.HuskyKillStatus, 0)
				player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.HuskyKill, 0)
			else
				npcHandler:say("You don't have enough. Bring me the money and I will forget about it.", npc, creature)
			end
		elseif npcHandler:getTopic(playerId) == 1 then
			npcHandler:say({
				"That's surprising. Take a piece of meat. If you find the boy, feed it to him. That will give him enough strength and incentive to return to his pack ...",
				"Talk to him by calling his name 'Sniffler' and tell him you got meat for him. After he has eaten the meat, return here to talk to me about your mission.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline, 1)
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.Mission01, 1) -- Questlog The Ice Islands Quest, Befriending the Musher
			npcHandler:setTopic(playerId, 0)
		elseif npcHandler:getTopic(playerId) == 2 then
			if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) >= 3 then
				player:teleportTo(Position(32325, 31049, 7))
				player:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
				npcHandler:setTopic(playerId, 0)
			else
				npcHandler:say("Sorry, first time you have to do a mission for me.", npc, creature)
				npcHandler:setTopic(playerId, 0)
			end
		end
	elseif MsgContains(message, "no") then
		if player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.HuskyKill) >= 1 then
			npcHandler:say("Mhmm, you leave me no other choice than to inform the Jarl.", npc, creature)
			player:setStorageValue(Storage.Quest.U8_0.TheIceIslands.HuskyKillStatus, 1)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_GREET, greetCallback)

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
