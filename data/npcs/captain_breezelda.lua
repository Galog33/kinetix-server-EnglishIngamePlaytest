npc("Captain Breezelda", {
	job = "sailor",
	outfit = { look = 142, head = 97, body = 23, legs = 28, feet = 76, addons = 2 },
	messages = {
		greet = "Welcome on board, |PLAYERNAME|. Where can I {sail} you today?",
		farewell = "Good bye. Recommend us if you were satisfied with our service.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"thais",
			text = "Do you seek a passage to Thais for |TRAVELCOST|?",
			cost = 110,
			discount = "postman",
			yes = { travel = Position(32310, 32210, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"carlin",
			text = "Do you seek a passage to Carlin for |TRAVELCOST|?",
			cost = 180,
			discount = "postman",
			yes = { travel = Position(32387, 31820, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"venore",
			text = "Do you seek a passage to Venore for |TRAVELCOST|?",
			cost = 150,
			discount = "postman",
			yes = { travel = Position(32954, 32022, 6) },
			no = "We would like to serve you some time.",
		},
		{ "sail", text = "Where do you want to go? To {Carlin}, {Venore} or {Thais}?" },
		{ "passage", text = "Where do you want to go? To {Carlin}, {Venore} or {Thais}?" },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
		{ "svargrond", text = "This is Svargrond. Where do you want to go?" },
		-- Kick
		{ "kick", kicks = { Position(32337, 31115, 7) } },
	},
})
