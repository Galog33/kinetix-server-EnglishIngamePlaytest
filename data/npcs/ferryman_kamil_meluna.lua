npc("Ferryman Kamil (Meluna)", {
	name = "Ferryman Kamil",
	job = "sailor",
	outfit = { look = 132, body = 71, legs = 76, feet = 115, addons = 3 },
	answers = {
		-- Don't forget npcHandler = npcHandler in the parameters. It is required for all StdModule functions!
		{
			"fibula",
			text = "You want me to transport you and your spouse back to {Fibula}?",
			yes = { travel = Position(32153, 32457, 7), cost = 0 },
			no = "You shouldn't miss the experience.",
		},
	},
})
