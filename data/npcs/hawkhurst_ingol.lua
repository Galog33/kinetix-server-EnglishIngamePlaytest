npc("Hawkhurst Ingol", {
	name = "Hawkhurst",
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
			text = "Ye' want a passage back to cormaya? {Yes} or {no}.",
			yes = { text = "All Hand Hoy!", travel = Position(33356, 31983, 7), cost = 400 },
			no = "We would like to serve you some time.",
		},
	},
})
