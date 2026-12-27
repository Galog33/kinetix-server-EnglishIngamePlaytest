npc("Duria", {
	outfit = { look = 70 },
	messages = {
		greet = "Hiho, fellow knight |PLAYERNAME|!",
		farewell = "Goodbye.",
		walkaway = "Becarefulloutthere, jawoll",
	},
	answers = {
		{ teaches = "great light", cost = 500 },
		{ teaches = "wound cleansing", cost = 0 },
		{ teaches = "find person", cost = 80 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "light", cost = 0 },
		{ "spells", text = "I can teach you {healing} spells and {support} spells. I can also tell you which spells are available at your {level}." },
		{ "healing", text = "My healing spells are: {Cure Poison} and {Wound Cleansing}." },
		{ "support", text = "My support spells are: {Find Person}, {Great Light} and {Light}." },
		{
			"level",
			text = "I have spells for level {8}, {10} and {13}.",
			answers = {
				{ "13", text = "For level 13 I have {Great Light} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "8", text = "For level 8 I have {Find Person} for 80 gold, {Light} for free and {Wound Cleansing} for free." },
			},
		},
		{ "job", text = "I'm the highest knight of the dwarfs. I guess you wanna buy spells!" },
		{ "name", text = "I am Duria Steelbender, daughter of Fire, of the Dragoneaters." },
		{ "tibia", text = "Bah, too much plants and stuff, too few tunnels if you ask me." },
		{ "knights", text = "Knights are proud of being dwarfs, jawoll." },
		{ "heroes", text = "Heroes are rare in this days, jawoll." },
		{ "thais", text = "Was there once. Can't handle the crime over there." },
		{ "time", text = "Dunno." },
	},
})
