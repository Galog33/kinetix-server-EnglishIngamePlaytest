npc("Rudolph", {
	outfit = { look = 128, head = 41, body = 29, legs = 78, feet = 76 },
	shop = {
		{ "belted cape", buy = 1300, sell = 500 },
		{ "cape", buy = 9 },
		{ "green tunic", buy = 25 },
		{ "jacket", buy = 12 },
		{ "leather boots", buy = 2 },
		{ "leather legs", buy = 10 },
		{ "rangers cloak", id = 3571, buy = 550 },
		{ "sandals", buy = 2 },
		{ "scarf", buy = 15 },
	},
	messages = {
		greet = "Oh, a customer. Hello |PLAYERNAME|. If you'd like to see my wonderful self-tailored clothes, ask me for a {trade}.",
		farewell = "Oh, good bye.",
		walkaway = "Oh, good bye.",
		trade = "Of course, just browse through my wares.",
	},
})
