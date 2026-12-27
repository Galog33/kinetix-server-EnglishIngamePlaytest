npc("Captain Cookie", {
	job = "sailor",
	outfit = { look = 96 },
	messages = {
		greet = "Greetings, daring adventurer. If you need a {passage}, let me know.",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
	answers = {
		-- Travel
		{
			"liberty bay",
			also = { "passage" },
			text = "I can bring you to our base in Liberty Bay for |TRAVELCOST|. Is that what you want?",
			cost = 400,
			discount = "postman",
			yes = { travel = Position(32285, 32892, 6) },
			no = "We would like to serve you some time.",
		},
		{ "sail", text = "I can take you to {Liberty Bay}." },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
		{ "yalahar", text = "I travelled here, hoping to find the cockaigne. Imagine my disappointment when I discovered I was wrong." },
	},
})
