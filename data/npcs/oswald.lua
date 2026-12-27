local npcHandler = npc("Oswald", {
	job = "banker",
	outfit = { look = 128, head = 115, legs = 67, feet = 114 },
	messages = {
		greet = "Oh, hello |PLAYERNAME|. What is it?",
		farewell = "Finally!",
		walkaway = "Good bye, and don't come back too soon.",
	},
	answers = {
		{ "gods", text = "I think the gods are too busy to care about us mortals, hmm... that makes me feel godlike, too." },
		{ "job", text = "I am honored to be the assistant of the great, the illustrious, the magnificent {Durin}!" },
		{ "important", text = "I am honored to be the assistant of the great, the illustrious, the magnificent {Durin}!" },
		{ "assistant", text = "I have a job of great responsibility, mostly I keep annoying persons away from my boss." },
		{ "annoying", text = "You better don't ask, you wouldn't like the answer." },
		{ "king", text = "Ah, yes, yes, hail to King {Tibianus}! Long live the king and so on..." },
		{ "magic", text = "I overheard a conversation of officials, that magic will be forbidden soon." },
		{ "name", text = "My name is Oswald, but let's proceed, I am a very busy man." },
		{ "sell", text = "Hey, I am not a shopkeeper, I am an important man!" },
		{ "time", text = "It is nearly tea time, so please hurry!" },
		{ "weapon", text = "It's rumoured that Sam does not forge all weapons himself, but buys them from his cousin, who is married to a cyclops." },
		{ "dungeon", text = " If you want to see dungeons just don't pay your taxes." },
		{ "excalibug", text = "It's beyond all doubt that certain sinister elements in our city have certain knowledge about this myth." },
		{ "necromants nectar", text = "You are not the first one to ask about that. Am I the only one that preferes wine to such disgusting stuff?" },
		{ "benjamin", text = "What do you expect from ex-soldiers? He is nuts! Hacked on the head far too often." },
		{ "bozo", text = "Isn't he the artist formerly known as the prince?" },
		{ "chester kahs", text = "I never found any rumour concerning him, isn't that odd?" },
		{ "elane", text = "They say she killed over a dozen husbands already." },
		{ "gamel", text = "This man lives in the darkness like a rat and is also as handsome as one of them. He surely is up to no good and often consorts with sinister strangers." },
		{ "sinister strangers", text = "Just last week a one eyed man, who had a room at Frodo's, met him in the middle of the night." },
		{ "gorn", text = "He sells his scrolls far too expensive." },
		{ "gregor", text = "I was told he lost a body part or two in duels... if you know what I mean." },
		{ "muriel", text = "He is rumoured to summon kinky demons to... well you know." },
		{ "rumours", text = "You know a rumour? TELL ME! TELL ME! TELL ME!" },
		{ "anything", text = "Fascinating! Absolutely fascinating!" },
		{ "quentin", text = "I heard he was a ladies' man in younger days. In our days he is rumoured to wear women clothes now and then." },
		{ "sam", text = "A simple shopkeeper with minor intelligence." },
		{ "goshnar", text = "They say he isn't truly dead. He was... or is a necromant after all." },
		{ "lugri", text = " Some say he is Ferumbras in disguise." },
		{ "partos", text = "What a shame. He claimed to be the king of thiefs and was caught stealing some fruit." },
		{ "durin", text = "Just between you and me, he can be quite a tyrant." },
		{ "monsters", text = "AHHHH!!! WHERE??? WHERE???" },
		-- Dialogue keywords the NPC answers on the official server
		{ "how are you", text = "If there weren't so many people harassing me, life would be great." },
		{ "harassing", text = "You don't need not ask me about that, you are perfect in it." },
		{ "rebellion", text = "There are people who talk about a rebellion against King Tibianus." },
		{ "eclesius", text = "Eclesius... Eclesius... I think they say about him that he accidentally turned his assistant into a frog. So you better pay attention!" },
		{ "tyrant", text = "If there weren't so many people harassing me, life would be great." },
		{ "gossip", text = "You know a rumour? TELL ME! TELL ME! TELL ME!" },
		{ "marvik", text = "Who knows what this old man is up to in his hideout when no one is watching?" },
		{ "sewer", text = "Our sewer system is very modern, but crowded with rats and wannabe heroes." },
		{ "power", text = "There are people who talk about a rebellion against King Tibianus." },
		{ "spell", text = "I heard about a sorcerer who was toasted by a misfired spell of himself." },
		{ "aruda", text = "She's a little witch, trust me. She used to be the girlfriend of this evil Partos some time ago." },
		{ "lynda", text = "Sweet as honey, but cold as a fish. The only thing that can soften her heart is this awfully expensive Venorean ice cream." },
		{ "news", text = "You know a rumour? TELL ME! TELL ME! TELL ME!" },
		{ "mud", text = "I heard Sam dated a female mud-wrestler once." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "invitation") then
		if player:getStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission03) == 1 then
			npcHandler:say("What? So why in the world should I give you an invitation? It's not as if you were someone important, are you?", npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Well, rich and generous people are always welcome in the palace.If you donate 1000 gold to a fund I oversee, I'll give you an invitation, ok?", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif npcHandler:getTopic(playerId) == 3 then
			if player:removeMoneyBank(1000) then
				player:addItem(7933, 1)
				player:setStorageValue(Storage.Quest.U8_2.TheThievesGuildQuest.Mission03, 2)
				npcHandler:say("Excellent! Here is your invitation!", npc, creature)
			else
				npcHandler:say("You don't have enough money.", npc, creature)
			end
			npcHandler:setTopic(playerId, 0)
		end
	elseif MsgContains(message, "gold") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Not that I am bribeable but I doubt that you own 1000 gold pieces. Or do you?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
