npc("Junkar (Thais)", {
	name = "Junkar",
	job = "sailor",
	outfit = { look = 66 },
	says = {
		"So much to do. So many things to be fixed.",
		"Still so much work.",
	},
	messages = {
		greet = "Welcome, |PLAYERNAME|! You are lucky that the service is running right now. Save your coal for the days to come though!",
		farewell = "See you next time!",
		walkaway = "<Sigh> No patience!",
	},
	answers = {
		{
			"kazordoon",
			text = (text or "So you wish for a trip to ") .. ("kazordoon"):titleCase() .. "? |TRAVELCOST|?",
			cost = 100,
			discount = "postman",
			yes = { text = "Full steam ahead!", travel = Position(32660, 31957, 15) },
			no = "Well, then you stay here, simple as that.",
		},
		{
			"robsons isle",
			text = (text or "So you wish for a trip to ") .. ("robsons isle"):titleCase() .. "? |TRAVELCOST|?",
			cost = 80,
			discount = "postman",
			yes = { text = "Full steam ahead!", travel = Position(32527, 32036, 14) },
			no = "Well, then you stay here, simple as that.",
		},
		{
			"mines",
			text = (text or "So you wish for a trip to ") .. ("mines"):titleCase() .. "? |TRAVELCOST|?",
			cost = 90,
			discount = "postman",
			yes = { text = "Full steam ahead!", travel = Position(32555, 32069, 10) },
			no = "Well, then you stay here, simple as that.",
		},
		{ "passage", text = "Where do you want me to take you? To {Kazordoon} or to {Robsons Isle}? Occasionally we can even reach the {mines} if they are cleared." },
	},
})
