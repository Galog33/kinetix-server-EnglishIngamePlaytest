local npcHandler = npc("Benjamin", {
	outfit = { look = 128, head = 116, body = 79, legs = 117, feet = 76 },
	says = {
		"Welcome to the post office!",
		"If you need help with letters or parcels, just ask me. I can explain everything.",
		"Hey, send a letter to your friend now and then. Keep in touch, you know.",
	},
	shop = {
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "letter", id = 3505, buy = 5, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 1 } },
		{ "parcel", id = 3503, buy = 15 },
		{ "parcel", id = 3503, buy = 10, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 1 } },
	},
	messages = {
		greet = "Hello. How may I help you |PLAYERNAME|? Ask me for a {trade} if you want to buy something. I can also explain the {mail} system.",
		farewell = "It was a pleasure to help you.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "ferumbras", text = "TO THE ARMS! MAN THE WALLS! FERUMBRAS IS NEAR!" },
		{ "excalibug", text = "I don't remember that someone named like that is living here." },
		{ "receiver", text = "Well, the receiver - or addressee - is the person you want to send mail to. Always make sure to enter his or her name correctly." },
		{ "eclesius", text = "I know him because he always forgets to write the name of the recipient on his parcels and letters. The hardest part is to find out who he actually wanted to send it to." },
		{ "tibianus", text = "Ah, King Tibianus, our wise ruler. He has been sick for some time, hasn't he?" },
		{ "letters", text = "If you want to buy a letter, ask me for a trade. Or do you want me to explain how letters work?" },
		{ "explain", text = "With a letter you can send a message to another Tibian's depot. If you want to send it to 'Ben' in Thais, use the letter - so that a form opens - and write 'Ben' in the first line. Write your message below that. ... Then drag your letter on one of the blue mailboxes here to send it." },
		{ "parcels", text = "If you want to buy a parcel, ask me for a trade. Or do you want me to explain how parcels work?" },
		{ "general", text = "TO THE ARMS! MAN THE WALLS! FERUMBRAS IS NEAR!" },
		{ "harkath", text = "Oh, young Harkath will be a fine warrior some day." },
		{ "quentin", text = "Ooooh, nice man, visits me often... I think." },
		{ "office", text = "I'm always in my office. You are welcome to visit me here at any time." },
		{ "carlin", text = "You can send letters and parcels to Carlin." },
		{ "baxter", text = "This naughty child, always stealing apples!" },
		{ "gregor", text = "Never heard of him." },
		{ "marvik", text = "He's always talking about healing me even though I'm fine... I believe he is a bit nuts, poor man." },
		{ "muriel", text = "This Muriel has a lot of correspondence." },
		{ "sherry", text = "I don't drink alcohol while I'm on duty." },
		{ "depot", text = "Each major city has at least one depot. Just step in front of one of the lockers and you can store items inside. Your mail will also arrive there. It doesn't matter which depot you stored it in - you can retrieve all your items from any depot in any city!" },
		{ "label", text = "If you want to buy a label, ask me for a trade. Or do you want me to explain how labels work?" },
		{ "thais", text = "This is the town you are currently in." },
		{ "elane", text = "Oh, she lives next door." },
		{ "frodo", text = "Frodo... Frodo... ? Uhm... isn't that the guy that brings me food at lunchtime?" },
		{ "kevin", text = "That name sounds familiar... who might that be..." },
		{ "lugri", text = "NO! NO! NO! GO AWAY!." },
		{ "lynda", text = "She's SO pretty!" },
		{ "quero", text = "I love his music! He's my best friend and I visit him as often as I can." },
		{ "xodet", text = "The young sorcerer is a good businessman." },
		{ "send", text = "Drag and drop a letter or a parcel on the blue mailbox to send it. However, you need to include the name of the receiver. If the sending fails, you most likely made a mistake." },
		{ "name", text = "My name is Benjamin." },
		{ "join", text = "Uh... oh... Uhm... Join what?" },
		{ "army", text = "TO THE ARMS! MAN THE WALLS! FERUMBRAS IS NEAR!" },
		{ "news", text = "Sorry, I don't read the letters we deliver." },
		{ "bozo", text = "He hangs around here quite often. He says that I inspire him." },
		{ "gorn", text = "He sells equipment." },
		{ "king", text = "The king? Oops, I... can't remember his name..." },
		{ "job", text = "I'm working here at the post office. If you have questions about the Royal Tibia Mail System or the depots, ask me." },
		{ "sam", text = "Ham? No thanks, I already ate fish." },
	},
})

local function creatureSayCallback(npc, creature, type, message)
	local player = Player(creature)
	local playerId = player:getId()

	if not npcHandler:checkInteraction(npc, creature) then
		return false
	end

	if MsgContains(message, "measurements") then
		local player = Player(creature)
		if player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) >= 1 and player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsBenjamin) ~= 1 then
			npcHandler:say("Oh they don't change that much since in the old days as... <tells a boring and confusing story about a cake, a parcel, himself and two squirrels, at least he tells you his measurements in the end> ", npc, creature)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07, player:getStorageValue(Storage.Quest.U7_24.ThePostmanMissions.Mission07) + 1)
			player:setStorageValue(Storage.Quest.U7_24.ThePostmanMissions.MeasurementsBenjamin, 1)
			npcHandler:setTopic(playerId, 0)
		else
			npcHandler:say("...", npc, creature)
			npcHandler:setTopic(playerId, 0)
		end
	end
	return true
end

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
