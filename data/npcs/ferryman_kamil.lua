npc("Ferryman Kamil", {
	job = "sailor",
	outfit = { look = 132, body = 71, legs = 76, feet = 115, addons = 3 },
	answers = {
		-- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
		{
			"meluna",
			text = "You want me to transport you and your spouse to Honeymoon Island {Meluna}?",
			yes = { travel = Position(32088, 32470, 7), cost = 0 },
			no = "You shouldn't miss the experience.",
		},
	},
})
