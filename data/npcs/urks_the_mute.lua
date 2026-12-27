-- Travel
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

npc("Urks The Mute", {
	job = "sailor",
	outfit = { look = 66 },
	messages = {
		greet = "Welcome, |PLAYERNAME|! Lovely steamboat, ain't it? I can even offer you a {passage} if you like.",
		farewell = "Until next time.",
		walkaway = "Until next time.",
	},
	answers = {
		{
			"kazordoon",
			text = "<the dwarf smiles slightly, shows you a piece of paper with |TRAVELCOST| written on it, as expecting a {yes} or {no}>",
			cost = 200,
			discount = "postman",
			yes = { text = "<the dwarf nods>", travel = Position(32660, 31957, 15) },
			no = "<the dwarf just shrugs>",
		},
		{
			"cormaya",
			text = "<the dwarf smiles slightly, shows you a piece of paper with |TRAVELCOST| written on it, as expecting a {yes} or {no}>",
			cost = 200,
			discount = "postman",
			yes = { text = "<the dwarf nods>", travel = Position(33311, 31989, 15) },
			no = "<the dwarf just shrugs>",
		},
		{ "passage", text = " <the dwarf quizzically raises his brow - the only destinations he accepts seems to be {Cormaya} or {Kazordoon}>" },
	},
})
