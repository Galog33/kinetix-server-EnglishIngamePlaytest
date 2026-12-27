local npcHandler = npc("Gnomish Operative (Volcano)", {
	name = "Gnomish Operative",
	outfit = { look = 493, head = 85, body = 38, legs = 79, feet = 97 },
	messages = {
		greet = "Hello and welcome in the Gnomprona Gardens",
	},
	answers = {
		{ "hi", also = { "hello" }, text = "Hello and welcome in the Gnomprona Gardens", greets = true },
	},
})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
