npc("Tonar", {
	job = "sailor",
	outfit = { look = 146, body = 66, legs = 124, addons = 2 },
	says = { "What a beautiful day for a little boat trip." },
	messages = {
		greet = "Welcome, Sir.",
	},
	answers = {
		{
			"passage",
			text = "A passage to Oskayaat? Shall we cast off?",
			cost = 0,
			discount = "postman",
			yes = { text = "Alright, off we go!", travel = Position(33070, 32916, 7) },
			no = "We would like to serve you some time.",
		},
	},
})
