local npcHandler = npc("Harog", {
	outfit = { look = 160, head = 37, body = 16, legs = 54, feet = 114 },
	shop = {
		{ id = 9115, buy = 500 },
		{ id = 953, sell = 10 },
		{ id = 9016, buy = 50, needs = { Storage.Quest.U8_4.TheHiddenCityOfBeregar.JusticeForAll, 6 } },
	},
	messages = {
		greet = "Hello.",
		farewell = "It was a pleasure to help you, |PLAYERNAME|.",
		trade = "Keep in mind you won't find better offers here. Just browse through my wares.",
	},
})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
