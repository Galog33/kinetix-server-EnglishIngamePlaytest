local npcHandler = npc("Gnomish Operative (Catching)", {
	name = "Gnomish Operative",
	outfit = { look = 493, head = 120, body = 104, legs = 76, feet = 38 },
	messages = {
		greet = "Hello and welcome in the Gnomprona Gardens",
	},
	answers = {
		{ "hi", also = { "hello" }, text = "Hello and welcome in the Gnomprona Gardens", greets = true },
	},
})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
