npc("Faluae", {
	outfit = { look = 62 },
	messages = {
		farewell = "Good bye!",
	},
	answers = {
		{ teaches = "great light", cost = 500, no = "Dark places can be treacherous without proper light." },
		{ teaches = "find fiend", cost = 1000, no = "Demons and other fiends are best hunted with this spell." },
		{ teaches = "find person", cost = 80, no = "Finding friends or enemies can be useful." },
		{ teaches = "food", cost = 300, no = "Create nourishment from nature." },
		{ teaches = "light", cost = 0, no = "You will need light to explore dark places." },
		{ "spells", text = "I can teach you {support} spells. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "support", text = "My support spells are: {Find Fiend}, {Find Person}, {Food}, {Great Light} and {Light}." },
		{
			"level",
			text = "I have spells for level {8}, {13}, {14} and {25}.",
			answers = {
				{ "25", text = "For level 25 I have {Find Fiend} for 1000 gold." },
				{ "14", text = "For level 14 I have {Food} for 300 gold." },
				{ "13", text = "For level 13 I have {Great Light} for 500 gold." },
				{ "8", text = "For level 8 I have {Find Person} for 80 gold and {Light} for free." },
			},
		},
		-- Greeting message
		{ "ashari", text = "Greetings, |PLAYERNAME|.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Goodbye, |PLAYERNAME|.", parts = true },
	},
})
