npc("Captain Max (Calassa)", {
	name = "Captain Max",
	job = "sailor",
	outfit = { look = 134, head = 95, body = 10, legs = 56, feet = 77 },
	says = { "Whoah. That was a large shadow passing by." },
	shop = {
		{ "helmet of the deep", sell = 5000 },
		{ "helmet of the deep", buy = 5000 },
	},
	messages = {
		greet = "Ahoy, |PLAYERNAME|. On a mission for the explorer society, eh?",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
	answers = {
		{
			"liberty bay",
			text = "Do you want go back to Liberty Bay?",
			yes = { travel = Position(32298, 32895, 6), cost = 0 },
			no = "Maybe another time, then.",
		},
		{ "back", text = "Do you want go back to {Liberty Bay}?" },
		{ "passage", text = "Welcome on board, noble |PLAYERNAME|. I can bring you back to {Liberty Bay}. Do you want me to do it?" },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
	},
})
