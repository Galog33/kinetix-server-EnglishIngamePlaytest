local dreams = include("quests/threatened_dreams")

local npcHandler = npc("Ghostly Wolf", {
	outfit = { look = 730 },
	messages = {
		greet = "You are speaking the language of animals? I'm surprised. But I'm not in the right mood for a chat.",
	},
})

local animals = dreams.animals

local PEACE = "I guess I will stick around for a time to watch over the grave. After this final watch I will find peace, I can feel this. Thank you, human being. You redeemed me."

npcHandler:answers({
	animals.step({
		from = 5,
		says = {
			"I'm heartbroken, traveler. Some months ago, I was taking care of my three newborn whelps. They just opened their eyes and started exploring the wilderness as a hunter came by. ...",
			"He shot me and took my three puppies with him. I have no idea where he brought them or whether they are still alive. This uncertainty harrows me and thus I'm unable to find peace. Will you help me?",
		},
		yes = {
			reset = true,
			text = {
				"I didn't dare hope for it! The man told something about selling my babies to the orcs so they could train them as war wolves. ...",
				"I guess he mentioned Ulderek's Rock. Please search for them and - be they alive or not - return and tell me what happened to them.",
			},
			action = animals.moves({ to = 6 }),
		},
		no = "Then not.",
	}),
	animals.step({ from = { 6, 7 }, also = { "whelp" }, says = "Please search for my whelps at Ulderek's Rock and tell me what happened to them." }),
	animals.step({
		from = 8, also = { "whelp", "fur" },
		says = {
			"So one of my babies died and another one has to live with the orcs. This makes me very sad. But at least one of them could return to the forest. I hope it will lead a long, happy and most of all free life. ...",
			"Please do one last thing for me: The fur you brought me, place it in this stone's mouth. This will be a worthy resting place.",
		},
	}),
	animals.step({ from = 9, to = 10, also = { "whelp" }, says = PEACE }),
	animals.step({ from = { 10, 16 }, also = { "whelp" }, says = PEACE }),
	{ "mission", text = "You are not on that mission.", reset = true },
})
