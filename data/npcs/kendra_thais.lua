npc("Kendra (Thais)", {
	name = "Kendra",
	job = "sailor",
	outfit = { look = 155, head = 77, legs = 76, feet = 132, addons = 3 },
	says = { "Passages to Nostalgia" },
	messages = {
		greet = "Welcome on board, |PLAYERNAME|. Where can I {sail} you today?",
		farewell = "Good bye. Recommend us if you were satisfied with our service.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"nostalgia",
			text = "Do you seek a passage to Nostalgia for |TRAVELCOST|?",
			cost = 180,
			discount = "postman",
			yes = { travel = Position(33494, 31059, 7), premium = true },
			no = "We would like to serve you some time.",
		},
		-- Kick
		{ "passenger", text = "We would like to welcome you on board." },
		{ "passage", text = "Where do you want to go? To {Nostalgia}, {Horror Village}" },
		{ "sail", text = "Where do you want to go? To {Nostalgia}, {Horror Village}" },
		{ "go", text = "Where do you want to go? To {Nostalgia}, {Horror Village}" },
		{ "nostalgia", text = "This is Nostalgia. Where do you want to go?" },
		{ "horror village", text = "This is Horror Village. Where do you want to go?" },
	},
})
