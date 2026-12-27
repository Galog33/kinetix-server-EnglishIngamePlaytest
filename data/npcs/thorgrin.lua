npc("Thorgrin", {
	job = "sailor",
	outfit = { look = 66 },
	says = { "Ask me for a passage..." },
	messages = {
		greet = "Welcome, |PLAYERNAME|! May earth protect you on the rocky grounds. If you need a {passage} back, I can help you.",
		farewell = "Good bye.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"kazordoon",
			text = "Do you seek a ride to Kazordoon for |TRAVELCOST|?",
			cost = 210,
			discount = "postman",
			yes = { text = "Full steam ahead!", travel = Position(32659, 31957, 15) },
			no = "Then not",
		},
		{
			"cormaya",
			text = "Do you seek a ride to Cormaya for |TRAVELCOST|?",
			cost = 110,
			discount = "postman",
			yes = { text = "Full steam ahead!", travel = Position(33310, 31988, 15) },
			no = "Then not",
		},
		{
			"gnomprona",
			text = "Would you like to travel to Gnomprona for |TRAVELCOST|?",
			cost = 200,
			discount = "postman",
			yes = { text = "Full steam ahead!", travel = Position(33516, 32856, 14) },
			no = "Then not",
		},
		{ "passage", text = "Do you want me take you to {Cormaya}, {Kazordoon} or {Gnomprona}?" },
	},
})
