npc("Lector", {
	outfit = { look = 128, head = 79, body = 38, feet = 68 },
	shop = {
		{ "ham", buy = 6 },
		{ "meat", buy = 3 },
	},
	messages = {
		greet = "Welcome to my humble {meat} shop, |PLAYERNAME|.",
		farewell = "Please come and buy again, |PLAYERNAME|.",
		trade = "Of course, take a good look at my meat.",
	},
	answers = {
		{ "meat", text = "I can offer you ham or meat. If you'd like to check the quality of my wares, ask me for a {trade}." },
	},
})
