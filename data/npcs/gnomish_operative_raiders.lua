local npcHandler = npc("Gnomish Operative (Raiders)", {
	name = "Gnomish Operative",
	outfit = { look = 493, head = 82, body = 77, legs = 58, feet = 76 },
	messages = {
		greet = "Hello and welcome in the Gnomprona Gardens",
	},
	answers = {
		{ "hi", also = { "hello" }, text = "Hello and welcome in the Gnomprona Gardens", greets = true },
	},
})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
