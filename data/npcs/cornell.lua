npc("Cornell", {
	job = "sailor",
	outfit = { look = 129, head = 114, body = 99, legs = 40, feet = 115, addons = 2 },
	says = { "Passage to Grimvale and Edron." },
	messages = {
		greet = "Welcome on board, |PLAYERNAME|. Where can I {sail} you today, to {Grimvale} or {Edron}?",
		farewell = "Good bye. Recommend us if you were satisfied with our service.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"grimvale",
			text = "Do you seek a passage to Grimvale for |TRAVELCOST|?",
			cost = 100,
			discount = "postman",
			yes = { travel = Position(33341, 31691, 7) },
			no = "We would like to serve you some time.",
		},
		{
			"edron",
			text = "Do you seek a passage to Edron for |TRAVELCOST|?",
			cost = 100,
			discount = "postman",
			yes = { travel = Position(33304, 31719, 7) },
			no = "We would like to serve you some time.",
		},
		-- Kick
		{ "sail", text = "I can travel you to {Grimvale} or {Edron}." },
	},
})
