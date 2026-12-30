local npcHandler = npc("Partos", {
	outfit = { look = 128, head = 116, body = 56, legs = 95, feet = 121 },
	shop = {
		{ "broken key ring", sell = 8000 },
	},
	messages = {
		greet = "Welcome to my little kingdom, |PLAYERNAME|.",
		farewell = "Good bye, visit me again. I will be here, promised.",
		walkaway = "Good bye, visit me again. I will be here, promised.",
	},
	answers = {
		{ "prison", text = "You mean that's a JAIL? They told me it's the finest hotel in town! THAT explains the lousy roomservice!" },
		{ "jail", text = "You mean that's a JAIL? They told me it's the finest hotel in town! THAT explains the lousy roomservice!" },
		{ "cell", text = "You mean that's a JAIL? They told me it's the finest hotel in town! THAT explains the lousy roomservice!" },
		-- Dialogue keywords the NPC answers on the official server
		{ "how are you", text = "I am great! Free food, free room, and now and then someone coming down here to ask me silly questions. Wouldn't you love that, too?" },
		{ "criminal", text = "Bah, I did nothing serious. I just had a little fun. In Ankrahmun nobody would have cared about these kind of things..." },
		{ "eclesius", text = "Yeah sure, I go out with him all the time... NOT." },
		{ "citizen", text = "Rich enough to spare a little, don't you agree? Well, they didn't agree." },
		{ "noodles", text = "I bet one could get some fine ransom, if he dognaps this furball." },
		{ "monster", text = "At least I am safe from them down here." },
		{ "quentin", text = "By the gods, he visits us 'criminals' now and then to 'save' us. Who is going to save me from this boredom on two legs?" },
		{ "money", text = "Gold got me in here. But I'd offer you some gold for keys." },
		{ "thais", text = "I love the city. I just wish I could see some other part of it now and then." },
		{ "party", text = "Yeah! Come in and let's have a party." },
		{ "army", text = "Bah, the king's pawns. I spit on them." },
		{ "gold", text = "Gold got me in here. But I'd offer you some gold for keys." },
		{ "city", text = "I love the city. I just wish I could see some other part of it now and then." },
		{ "slay", text = "Hey, most people I killed were even worse than me." },
		{ "news", text = "I hardly hear any news down here." },
		{ "time", text = "Geee, someone stole my watch. Bad company down here." },
		{ "king", text = "Yeah, a king is a man that can rob people by law, and not by night like me." },
		{ "name", text = "My name is Partos, but you can call me Party." },
		{ "key", text = "I sort of collect them. Broken key rings, that is. You never know. If you wanna trade, you know where to find me." },
		{ "job", text = "Guess it! I'll give you a hint: I am not in this cell to clean it up! ... I wish I had never left Ankrahmun..." },
		{ "god", text = "The gods seldom show up down here, so don't ask me." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "supplies") then
		if player:getStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission01) == 1 then
			npcHandler:say({
				"What!? I bet, Baa'leal sent you! ...",
				"I won't tell you anything! Shove off!",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U7_4.DjinnWar.EfreetFaction.Mission01, 2)
		else
			npcHandler:say("I won't talk about that.", npc, creature)
		end
	elseif MsgContains(message, "ankrahmun") then
		npcHandler:say({
			"Yes, I've lived in Ankrahmun for quite some time. Ahh, good old times! ...",
			"Unfortunately I had to relocate. <sigh> ...",
			"Business reasons - you know.",
		}, npc, creature)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
