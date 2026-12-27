npc("Captain Waverider (Island)", {
	name = "Captain Waverider",
	job = "sailor",
	outfit = { look = 96 },
	messages = {
		greet = "Greetings, daring adventurer. If you need a return {passage}, let me know.",
		farewell = "Good bye.",
		walkaway = "Oh well.",
	},
	answers = {
		{
			"liberty bay",
			text = "Do you seek a passage back to Liberty Bay for |TRAVELCOST|?",
			cost = 0,
			discount = "postman",
			yes = { travel = Position(32349, 32856, 7), cost = 50, discount = "postman" },
			no = "We would like to serve you some time.",
		},
		{ "passage", text = "Where do you want to go? To {Liberty bay}?" },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
	},
})
