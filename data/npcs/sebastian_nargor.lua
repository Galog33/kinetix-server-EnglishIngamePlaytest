npc("Sebastian (Nargor)", {
	name = "Sebastian",
	job = "sailor",
	outfit = { look = 151, head = 57, body = 52, legs = 109, feet = 115, addons = 3 },
	messages = {
		greet = "Greetings, daring adventurer. If you need a {passage}, let me know.",
		farewell = "Good bye.",
		walkaway = "Oh well.",
	},
	answers = {
		{
			"liberty bay",
			text = "Do you want to sail Liberty Bay for |TRAVELCOST|?",
			cost = 100,
			discount = "postman",
			yes = { travel = Position(32316, 32702, 7) },
			no = "We would like to serve you some time.",
		},
		{
			"meriana",
			text = "Do you want to sail Meriana for |TRAVELCOST|?",
			cost = 50,
			discount = "postman",
			yes = { travel = Position(32346, 32625, 7) },
			no = "We would like to serve you some time.",
		},
		{ "passage", text = "Where do you want to go? To {Liberty bay} or to {Meriana}?" },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
	},
})
