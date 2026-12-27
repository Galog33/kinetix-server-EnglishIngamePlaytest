npc("Rapanaio (Isle of Evil)", {
	name = "Rapanaio",
	job = "sailor",
	outfit = { look = 160, body = 21, legs = 20, feet = 39 },
	says = { "Passage to {Kazordoon}." },
	messages = {
		greet = "Welcome on board, |PLAYERNAME|. I can travel you to {kazordoon}.",
		farewell = "Good bye. Recommend us if you were satisfied with our service.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"kazordoon",
			text = "Do you seek a passage to Kazordoon for |TRAVELCOST|?",
			cost = 0,
			discount = "postman",
			yes = { travel = Position(32699, 31993, 14) },
			no = "We would like to serve you some time.",
		},
		{ "name", text = "My name is Rapanaio from the Royal Tibia Line." },
		{ "job", text = "I am the captain of this sailing-ship." },
	},
})
