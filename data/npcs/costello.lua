local npcHandler = npc("Costello", {
	job = "trader",
	outfit = { look = 57 },
	messages = {
		greet = "Welcome, |PLAYERNAME|! Feel free to tell me what has brought you here.",
		farewell = "Good bye. Come back soon.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "name", text = "My name is Costello." },
		{ "job", text = "I'm the abbot of the White Raven Monastery on the Isle of the Kings." },
		{ "isle", text = "We founded our monastery to guard the royal tombs and to gather wisdom and knowledge." },
		{ "wisdom", text = "You may enter the library upstairs. Don't go any further upstairs, though, as this area is reserved for members of our order." },
		{ "tibia", text = "That's the name of our world and its major continent." },
		{ "god", text = "They created Tibia and all life on it." },
		{ "life", text = "There are many different life forms in our world: plants, citizens, and monsters." },
		{ "plant", text = "Just walk around, you'll see grass, trees, bushes and beautiful flowers." },
		{ "white raven", text = "The legend tells us of a white raven which led the ship of the first monk of our order here. He discovered this isle and the caves beneath it." },
		{ "order", text = "We founded our monastery to guard the royal tombs and to gather wisdom and knowledge." },
		{ "caves", text = "Anselm, the first monk of our order, discovered them while looking for a suitable burial place for his king." },
		{ "anselm", text = "He was a humble and pious man, and he was chosen by the royal family of Thais to find a resting place for their dead." },
		{ "king", text = "The deceased leaders of the Thaian empire rest beneath this monastery in tombs and crypts." },
		{ "knowledge", text = "You may enter the library upstairs. Don't go any further upstairs, though, as this area is reserved for members of our order." },
		{ "passage", text = "I was informed you have won the trust of the fisher Windtrouser so your passage should be granted." },
		{ "ferumbras", text = "Don't mention this servant of evil here." },
		{ "excalibug", text = "Sadly we have only little knowledge about this topic." },
		{ "news", text = "Sorry, we rarely hear anything new here." },
		{ "monster", text = "There are really too many of them in Tibia. But who are we to question the wisdom of the gods?" },
		{ "heal", text = "You aren't looking that bad. Sorry, I can't help you" },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if MsgContains(message, "fugio") then
		if player:getStorageValue(Storage.Quest.U7_24.FamilyBrooch.Brooch) == 1 then
			npcHandler:say(
				"To be honest, I fear the omen in my dreams may be true. \z
					Perhaps Fugio is unable to see the danger down there. \z
					Perhaps ... you are willing to investigate this matter?",
				npc,
				creature
			)
			npcHandler:setTopic(playerId, 1)
		end
	elseif MsgContains(message, "diary") then
		if player:getStorageValue(Storage.Quest.U7_24.TheWhiteRavenMonastery.Diary) == 1 then
			npcHandler:say("Do you want me to inspect a diary?", npc, creature)
			npcHandler:setTopic(playerId, 2)
		end
	elseif MsgContains(message, "holy water") then
		local cStorage = player:getStorageValue(Storage.Quest.U8_1.RestInHallowedGround.Questline)
		if cStorage == 1 then
			npcHandler:say("Who are you to demand holy water from the White Raven Monastery? Who sent you??", npc, creature)
			npcHandler:setTopic(playerId, 3)
		elseif cStorage == 2 then
			npcHandler:say("I already filled your vial with holy water.", npc, creature)
		end
	elseif MsgContains(message, "amanda") and npcHandler:getTopic(playerId) == 0 then
		if player:getStorageValue(Storage.Quest.U8_1.RestInHallowedGround.Questline) == 1 then
			npcHandler:say("Ahh, Amanda from Edron sent you! I hope she's doing well. So why did she send you here?", npc, creature)
		end
	elseif MsgContains(message, "yes") then
		if npcHandler:getTopic(playerId) == 1 then
			npcHandler:say("Thank you very much! From now on you may open the warded doors to the catacombs.", npc, creature)
			player:setStorageValue(Storage.Quest.U7_24.TheWhiteRavenMonastery.Diary, 1)
			player:setStorageValue(Storage.Quest.U7_24.TheWhiteRavenMonastery.Door, 1)
		elseif npcHandler:getTopic(playerId) == 2 then
			if not player:removeItem(3212, 1) then
				npcHandler:say("Uhm, as you wish.", npc, creature)
				return true
			end

			npcHandler:say("By the gods! This is brother Fugio's handwriting and what I read is horrible indeed! You have done our order a great favour by giving this diary to me! Take this blessed Ankh. May it protect you in even your darkest hours.", npc, creature)
			player:addItem(3214, 1)
			player:setStorageValue(Storage.Quest.U7_24.TheWhiteRavenMonastery.Diary, 2)
		end
	elseif npcHandler:getTopic(playerId) == 3 then
		if not MsgContains(message, "amanda") then
			npcHandler:say("I never heard that name and you won't get holy water for some stranger.", npc, creature)
			npcHandler:setTopic(playerId, 0)
			return true
		end

		player:addItem(133, 1)
		player:setStorageValue(Storage.Quest.U8_1.RestInHallowedGround.Questline, 2)
		npcHandler:say("Ohh, why didn't you tell me before? Sure you get some holy water if it's for Amanda! Here you are.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	elseif MsgContains(message, "no") and table.contains({ 1, 2 }, npcHandler:getTopic(playerId)) then
		npcHandler:say("Uhm, as you wish.", npc, creature)
		npcHandler:setTopic(playerId, 0)
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
