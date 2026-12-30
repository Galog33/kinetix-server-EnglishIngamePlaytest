npc("Irea", {
	outfit = { look = 64 },
	shop = {
		{ "arrow", buy = 3 },
		{ "blue quiver", buy = 400 },
		{ "bolt", buy = 4 },
		{ "bow", buy = 400 },
		{ "crossbow", buy = 500 },
		{ "quiver", buy = 400 },
		{ "red quiver", buy = 400 },
		{ "refined bow", buy = 600 },
		{ "spear", buy = 9, sell = 3 },
	},
	messages = {
		farewell = "Good bye!",
	},
	answers = {
		-- Greeting message
		{ "ashari", text = "Greetings, |PLAYERNAME|.", greets = true },
		--Farewell message
		{ "asgha thrazi", text = "Goodbye, |PLAYERNAME|.", parts = true },
		{ teaches = "conjure explosive arrow", cost = 1000 },
		{ teaches = "conjure arrow", cost = 450 },
		{ teaches = "divine healing", cost = 3000 },
		{ teaches = "lesser ethereal spear", cost = 0 },
		{ teaches = "arrow call", cost = 0 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells and {support} spells. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spell is: {Lesser Ethereal Spear}." },
		{ "healing", text = "My healing spells are: {Divine Healing}." },
		{ "support", text = "My support spells are: {Arrow Call}, {Conjure Arrow} and {Conjure Explosive Arrow}." },
		{
			"level",
			text = "I have spells for level {1}, {13}, {25} and {35}.",
			answers = {
				{ "35", text = "For level 35 I have {Divine Healing} for 3000 gold." },
				{ "25", text = "For level 25 I have {Conjure Explosive Arrow} for 1000 gold." },
				{ "13", text = "For level 13 I have {Conjure Arrow} for 450 gold." },
				{ "1", text = "For level 1 I have {Arrow Call} for free and {Lesser Ethereal Spear} for free." },
			},
		},
	},
})
