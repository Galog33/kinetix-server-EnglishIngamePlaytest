npc("Harlow (Vengoth)", {
	name = "Harlow",
	job = "sailor",
	outfit = { look = 151, head = 116, body = 77, legs = 94, feet = 97 },
	still = true,
	messages = {
		greet = "Want to go back to {Yalahar} for 50 gold? Just ask me.",
		farewell = "Good bye.",
		walkaway = "Good bye then.",
	},
	answers = {
		{ "yalahar", text = "Do you seek a passage to Yalahar for |TRAVELCOST|?", cost = 0, yes = { travel = Position(32837, 31366, 7) }, no = "Oh well." },
	},
})
