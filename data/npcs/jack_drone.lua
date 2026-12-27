npc("Jack Drone", {
	job = "sailor",
	outfit = { look = 93, head = 19, body = 69, legs = 125, feet = 50 },
	messages = {
		greet = "Welcome on board, |PLAYERNAME|. Where can I {sail} you today? I can travel you back to {thais}.",
		farewell = "Good bye. Recommend us if you were satisfied with our service.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"thais",
			text = "Do you seek a passage back to thais?",
			yes = { travel = Position(32310, 32218, 5), cost = 0 },
			no = "We would like to serve you some time.",
		},
		{ "passage", text = "I can travel you to {thais}." },
		{ "job", text = "I can travel you to {thais}." },
		{ "travel", text = "I can travel you to {thais}." },
	},
})
