local yalahar = include("quests/yalahar")

npc("Hal", {
	outfit = { look = 131, head = 58, body = 43, legs = 38, feet = 76 },
	answers = yalahar.guard(
		"Hal",
		"Hicks! I... I... <he is obviously drunk and his report more than confusing>.",
		{ "arena", "Arena", Position(32688, 31193, 7) },
		{ "alchemist", "Alchemist", Position(32688, 31188, 7) }
	),
})
