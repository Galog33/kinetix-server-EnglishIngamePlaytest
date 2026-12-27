npc("Eliza", {
	outfit = { look = 58 },
	messages = {
		greet = "Welcome, |PLAYERNAME|. If you're interested in {spells} to support your party, I can be your teacher.",
		farewell = "Goodbye, |PLAYERNAME|.",
	},
	answers = {
		{ teaches = "enchant party", cost = 4000 },
		{ teaches = "heal party", cost = 4000 },
		{ teaches = "protect party", cost = 4000 },
		{ teaches = "train party", cost = 4000 },
		{ "spells", text = "I can teach you {support} spells. I can also tell you which spells are available at your {level}." },
		{ "support", text = "Support spells: {Enchant Party} (Sorcerer), {Heal Party} (Druid), {Protect Party} (Paladin), {Train Party} (Knight)." },
		{
			"level",
			text = "I have spells for level {32}.",
			answers = {
				{ "32", text = "For level 32 I have {Enchant Party} for 4000 gold, {Heal Party} for 4000 gold, {Protect Party} for 4000 gold and {Train Party} for 4000 gold." },
			},
		},
	},
})
