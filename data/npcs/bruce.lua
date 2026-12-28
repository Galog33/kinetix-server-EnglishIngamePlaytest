local yalahar = include("quests/yalahar")

npc("Bruce", {
	outfit = { look = 131, head = 58, body = 43, legs = 38, feet = 76 },
	answers = yalahar.guard(
		"Bruce",
		"Well, .. <gives a short and precise report>.",
		{ "alchemist", "Alchemist", Position(32738, 31113, 7) },
		{ "cemetery", "Cemetery", Position(32743, 31113, 7) }
	),
})
