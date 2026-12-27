npc("Florentine", {
	outfit = { look = 140, head = 2, body = 91, legs = 77, feet = 2 },
	says = { "Embellish your home with flowers!" },
	shop = {
		{ "bowl of evergreen flowers", buy = 150 },
		{ "flower bowl", buy = 6 },
		{ "god flowers", buy = 5 },
		{ "honey flower", buy = 5 },
		{ "indoor plant kit", id = 2029, buy = 8 },
		{ "potted flower", buy = 5 },
	},
	messages = {
		greet = "Welcome, |PLAYERNAME|. What can I do for you?",
		trade = "Of course, just browse through my wares.",
	},
})
