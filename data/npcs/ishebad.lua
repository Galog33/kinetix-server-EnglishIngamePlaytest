npc("Ishebad", {
	outfit = { look = 65 },
	messages = {
		greet = "Be mourned, pilgrim in flesh. Are you looking for a promotion?",
		farewell = "Good bye, |PLAYERNAME|!",
		walkaway = "Good bye, |PLAYERNAME|!",
	},
	answers = {
		-- Promotion
		{
			"promot",
			text = "Do you want to be promoted in your vocation for 20000 gold?",
			yes = { run = StdModule.promotePlayer, with = { monk = true, level = 20, cost = 20000 } },
			otherwise = "Ok, whatever.",
		},
	},
})
