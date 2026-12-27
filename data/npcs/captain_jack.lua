npc("Captain Jack", {
	job = "sailor",
	outfit = { look = 132, body = 128, legs = 95, feet = 115 },
	answers = {
		{
			"tibia",
			text = "Do you seek a passage back to Tibia?",
			yes = { travel = Position(32204, 31756, 6), cost = 0 },
			no = "We would like to serve you some time.",
		},
		{ "passage", text = "I can travel you to {Tibia}." },
		{ "job", text = "I can travel you to {Tibia}." },
	},
})
