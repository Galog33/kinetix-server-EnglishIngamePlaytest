npc("Tonar Oskayaat", {
	name = "Tonar",
	job = "sailor",
	outfit = { look = 146, body = 66, legs = 124, addons = 2 },
	says = { "I don't feel safe here ... I hope we can return to Ankrahmun soon." },
	messages = {
		greet = "Welcome back, Sir.",
	},
	answers = {
		{
			"passage",
			text = "A passage to Ankrahmun? Shall we cast off?",
			cost = 0,
			discount = "postman",
			yes = { text = "Alright, off we go!", travel = Position(33182, 32883, 7) },
			no = "We would like to serve you some time.",
		},
	},
})
