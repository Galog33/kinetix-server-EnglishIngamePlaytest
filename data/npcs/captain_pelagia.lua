npc("Captain Pelagia", {
	job = "sailor",
	outfit = { look = 155, head = 94, legs = 114, feet = 85, addons = 3 },
	says = { "Passages to Edron, Darashia, Oramond, Thais and Venore." },
	messages = {
		greet = "Welcome on board, |PLAYERNAME|. Where can I {sail} you today?",
		farewell = "Good bye. Recommend us if you were satisfied with our service.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"venore",
			text = "Do you seek a passage to Venore for |TRAVELCOST|?",
			cost = 120,
			discount = "postman",
			yes = { travel = Position(32954, 32022, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"edron",
			text = "Do you seek a passage to Edron for |TRAVELCOST|?",
			cost = 110,
			discount = "postman",
			yes = { travel = Position(33176, 31765, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"oramond",
			text = "Do you seek a passage to Oramond for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { travel = Position(33479, 31985, 7) },
			no = "We would like to serve you some time.",
		},
		{
			"darashia",
			text = "Do you seek a passage to Darashia for |TRAVELCOST|?",
			cost = 120,
			discount = "postman",
			yes = { travel = Position(33289, 32481, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"thais",
			text = "Do you seek a passage to Thais for |TRAVELCOST|?",
			cost = 130,
			discount = "postman",
			yes = { travel = Position(32310, 32210, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"issavi",
			text = "Do you seek a passage to Issavi for |TRAVELCOST|?",
			cost = 130,
			discount = "postman",
			yes = { travel = Position(33902, 31464, 6) },
			no = "We would like to serve you some time.",
		},
		-- Darashia
		{
			"darashia",
			text = "Do you seek a passage to Darashia for |TRAVELCOST|?",
			cost = 0,
			discount = "postman",
			yes = {
				text = "I warn you! This route is haunted by a ghostship. Do you really want to go there?",
				yes = {
					travel = function(player)
						return math.random(10) == 1 and Position(33324, 32173, 6) or Position(33289, 32481, 6)
					end,
					cost = 0,
					discount = "postman",
				},
				no = "We would like to serve you some time.",
			},
			no = "We would like to serve you some time.",
		},
		-- Kick
		{ "kick", kicks = { Position(33498, 31711, 6) } },
		{ "sail", text = "Where do you want to go? To {Edron}, {Darashia}, {Oramond} or {Venore}?" },
		{ "passage", text = "Where do you want to go? To {Edron}, {Darashia}, {Oramond} or {Venore}?" },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
		{ "venore", text = "This is Venore. Where do you want to go?" },
		{ "name", text = "My name is Captain Pelagia from the Royal Tibia Line." },
	},
})
