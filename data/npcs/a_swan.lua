local dreams = include("quests/threatened_dreams")

local npcHandler = npc("A Swan", {
	job = "trader",
	outfit = { item = 25445 },
	still = true,
	messages = {
		greet = "I salute you, mortal being.",
	},
})

local animals = dreams.animals
local FEATHER = 25244

npcHandler:answers({
	animals.step({
		from = 11,
		says = {
			"My sister Ikassis sent you? Blessed be her soul! Yes, it is true: I need help. Listen, I will tell you a secret but please don't break it. As you might already suspect I'm not really a swan but a fae. ...",
			"But other than many of my siblings I did not take over a swan's body. I'm a swan maiden and this is one of my two aspects. I can take the shape of a swan as well as that of a young maiden. ...",
			"But to do so I need a magical artefact: a cloak made of swan feathers. If I lose this cloak - or someone steals it from me - I'm stuck to the form of a swan and can't change shape anymore. And this is exactly what happened: ...",
			"A troll stalked me while I was bathing in the river and he stole my cloak. Now I am trapped in the form of a swan. Please, can you find the thief and bring back the cloak?",
		},
		yes = {
			reset = true,
			text = {
				"Thank you, human being! I guess the thieving troll headed to the mountains east of here. As far as I know you can only reach these mountain tops by diving into a small cave. ...",
				"The connecting tunnels will lead you to a mountain where you may discover him. I heard a man named Jerom talking about this when he passed by this river. Perhaps he knows more about it.",
			},
			action = animals.moves({ to = 12 }),
		},
		no = "Then not.",
	}),
	animals.step({ from = { 12, 13 }, says = "Please find my cloak and bring it back to me." }),
	animals.step({
		from = 14, to = 15,
		when = function(player) return player:carries(FEATHER) >= dreams.FEATHERS end,
		run = function(player) player:take(FEATHER, dreams.FEATHERS) end,
		says = {
			"This is everything that remained of my cloak? That's terrible! However, I guess I can put the feathers together again. Yes, that should be enough feathers. ...",
			"Please give them to me so I can restore my cloak. But don't watch me! Swan maidens don't like to be observed. Nature's blessings, human being. I will tell Alkestios that you have been of great assistance.",
		},
	}),
	animals.step({ from = 14, says = "I need five of my feathers to put the cloak together again." }),
	{ "mission", text = "You are not on that mission.", reset = true },
})
