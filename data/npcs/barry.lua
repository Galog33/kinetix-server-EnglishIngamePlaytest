local yalahar = include("quests/yalahar")

npc("Barry", {
	outfit = { look = 131, head = 58, body = 43, legs = 38, feet = 76 },
	answers = yalahar.guard(
		"Barry",
		"Oh my, where to begin with .. <tells about the troubles he and his men have recently encountered>.",
		{ "magician", "Magician", Position(32885, 31157, 7) },
		{ "sunken", "Sunken", Position(32884, 31162, 7) }
	),
})
