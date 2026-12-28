local yalahar = include("quests/yalahar")

npc("Reed", {
	outfit = { look = 131, head = 58, body = 43, legs = 38, feet = 76 },
	answers = yalahar.guard(
		"Reed",
		"You have NO idea what we have to endure each day .. <gives a shocking and disturbing report>.",
		{ "cemetery", "Cemetery", Position(32799, 31103, 7) },
		{ "magician", "Magician", Position(32804, 31103, 7) }
	),
})
