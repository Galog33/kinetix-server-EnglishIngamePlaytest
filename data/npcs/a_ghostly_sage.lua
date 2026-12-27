npc("A Ghostly Sage", {
	job = "sailor",
	outfit = { look = 130, head = 9, body = 85, legs = 9, feet = 85, addons = 1 },
	still = true,
	messages = {
		greet = "Ah, I feel a mortal walks these ancient halls again. Pardon me, I barely notice you. I am so lost in my thoughts.",
		farewell = "Good bye.",
		walkaway = "Farewell then.",
	},
	answers = {
		{
			"help",
			text = "You will now be travelled out of here. Are you sure that you want to face that teleport?",
			yes = { travel = Position(32834, 32275, 9) },
			no = "Then stay here in these ghostly halls.",
		},
		{ "passage", text = "I can offer you a {teleport}." },
		{ "job", text = "Dont mind me." },
	},
})
