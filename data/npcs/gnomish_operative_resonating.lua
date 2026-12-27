local npcHandler = npc("Gnomish Operative (Resonating)", {
	name = "Gnomish Operative",
	outfit = { look = 493, head = 79, body = 94, legs = 66, feet = 121 },
	messages = {
		greet = "Hello and welcome in the Gnomprona Gardens",
	},
	answers = {
		{ "hi", also = { "hello" }, text = "Hello and welcome in the Gnomprona Gardens", greets = true },
	},
})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
