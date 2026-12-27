npc("Junkar (Robsons)", {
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
			cost = 80,
			discount = "postman",
			yes = { text = "Full speed ahead!", travel = Position(32660, 31957, 15) },
			no = "Well, then you stay here, simple as that.",
		},
		{
			"thais",
			text = (text or "So you wish for a trip to ") .. ("thais"):titleCase() .. "? |TRAVELCOST|?",
			cost = 80,
			discount = "postman",
			yes = { text = "Full speed ahead!", travel = Position(32370, 32180, 13) },
			no = "Well, then you stay here, simple as that.",
		},
		{
			"mines",
			text = (text or "So you wish for a trip to ") .. ("mines"):titleCase() .. "? |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { text = "Full speed ahead!", travel = Position(32555, 32069, 10) },
			no = "Well, then you stay here, simple as that.",
		},
		{ "passage", text = "Where do you want me to take you? To {Kazordoon} or to {Thais}? Occasionally we can even reach the {mines} if they are cleared." },
	},
})
