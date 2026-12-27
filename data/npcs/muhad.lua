local npcHandler = npc("Muhad", {
	job = "sailor",
	outfit = { look = 146, head = 116, body = 116, legs = 78, feet = 114, addons = 2 },
	still = true,
	messages = {
		greet = "Be greeted, foreigner under the sun of Darama. What brings you {here}?",
		farewell = "May Daraman be with you on your travels.",
		walkaway = "May Daraman be with you on your travels.",
	},
	answers = {
		{ "here", text = "I am the leader of the true sons of {Daraman}." },
		{ "job", text = "I am the leader of the true sons of {Daraman}." },
		{ "daraman", text = "This is our home - the land of the desert." },
		{ "ankrahmun", text = "We will fight that city until we get back what belongs to us." },
		{ "darashia", text = "We avoid these places you call cities." },
		{ "city", text = "I would go crazy living in a cage like that." },
		{ "offer", text = "We have nothing that would be of value for you." },
		{ "undead", text = "That is the curse for not following the rules of the desert. No son of the desert has ever come back from the dead." },
		{ "daraman", text = "We have nothing that would be of value for you." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	local AritosTask = player:getStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask)

	-- Check if the message contains "arito"
	if MsgContains(message, "arito") then
		if AritosTask == 1 then
			npcHandler:say({
				"I don't know how something like this ever could be possible. He met a girl from {Ankrahmun} and she must have twisted his head. Arito started to tell stories about the Pharaoh and about {Ankrahmun}. ...",
				"In the wink of an eye he left us and was never seen again. I think he feared revenge for leaving us - which partially is not without reason. Why are you asking me about him? Did he send you to me?",
			}, npc, creature)
			npcHandler:setTopic(playerId, 1)
		end
		-- Check if the message contains "yes"
	elseif MsgContains(message, "yes") then
		local topic = npcHandler:getTopic(playerId)
		if topic == 1 then
			npcHandler:say({
				"Ahh, I know that some of my people fear that Arito tells the old secrets of our race and want to see him dead but I don't bear him a grudge. I will have to have a serious word with my people. ...",
				"Tell him that he can consider himself as acquitted. He is not the reason for our attacks towards {Ankrahmun}.",
			}, npc, creature)
			npcHandler:setTopic(playerId, 2)
		elseif topic == 2 then
			npcHandler:say({
				"I appreciate your will to help the sons of the desert. Recently a bunch of thieves have stolen something very valuable from us. It is a secret the true sons kept for aeons and I am not allowed to tell you about it. ...",
				"All we know about the thieves is that they have their hideout somewhere in {Ankrahmun}. We managed to catch one of them and he told us that there is a pillar in {Ankrahmun} with a hidden mechanism. ...",
				"If you press the eye of the hawk symbol a secret passage will appear that leads to their hideout. Once inside you have to look for a small casket. ...",
				"Try to sneak in undetectedly and bring back our treasure as soon as you obtain it. May Daraman hold his protective hand over you on your mission. I wish you good luck. ...",
				"One last thing before you leave. Take the path behind me and you will get out of our hideout unharmed.",
			}, npc, creature)
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTask, 2)
			player:setStorageValue(Storage.Quest.U8_1.TibiaTales.AritosTaskDoor, 1)
			npcHandler:setTopic(playerId, 0)
		end
	end

	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
