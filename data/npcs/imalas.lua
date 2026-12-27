npc("Imalas", {
	outfit = { look = 128, head = 115, body = 9, legs = 39, feet = 114 },
	shop = {
		{ "banana", buy = 2 },
		{ "brown bread", buy = 3 },
		{ "carrot", buy = 2 },
		{ "cheese", buy = 5 },
		{ "cherry", buy = 1 },
		{ "cookie", buy = 2 },
		{ "egg", buy = 2 },
		{ "grapes", buy = 3 },
		{ "melon", buy = 8 },
		{ "peas", buy = 2 },
		{ "pumpkin", buy = 10 },
		{ "roll", buy = 2 },
	},
	messages = {
		greet = "Hello |PLAYERNAME|! What do you need? If it's {food}, you've come to the right place.",
		trade = "Yep, take a good look.",
	},
	answers = {
		{ "food", text = "I offer quite a lot of food. Ask me for a {trade} if you're hungry" },
	},
})
