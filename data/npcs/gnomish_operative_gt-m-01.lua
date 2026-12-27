local npcHandler = npc("Gnomish Operative (GT-M-01)", {
	name = "Gnomish Operative",
	outfit = { look = 493, head = 86, body = 78, legs = 76, feet = 113 },
	messages = {
		greet = "Hello and welcome in the Gnomprona Gardens",
	},
	answers = {
		{ "hi", also = { "hello" }, text = "Hello and welcome in the Gnomprona Gardens", greets = true },
	},
})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
