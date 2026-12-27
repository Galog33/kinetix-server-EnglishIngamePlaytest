npc("Hawkhurst", {
	job = "sailor",
	outfit = { look = 96 },
	says = { "There's a storm brewing." },
	messages = {
		greet = "Ahoy, matey! Lookin' for a {passage}, eh.",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
	answers = {
		-- Travel
		{
			"passage",
			text = "Ye' want a passage to the blasted isle, right? {Yes} or {no}?",
			yes = { text = "All Hand Hoy!", travel = Position(33710, 32602, 6), cost = 400 },
			no = "We would like to serve you some time.",
		},
	},
})
