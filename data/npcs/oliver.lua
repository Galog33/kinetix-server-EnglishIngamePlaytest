local yalahar = include("quests/yalahar")

npc("Oliver", {
	outfit = { look = 131, head = 58, body = 43, legs = 38, feet = 76 },
	answers = yalahar.guard(
		"Oliver",
		"Nobody knows the trouble I've seen .. <tells a quite detailed report>.",
		{ "factory", "Factory", Position(32895, 31231, 7) },
		{ "sunken", "Sunken", Position(32895, 31226, 7) }
	),
})
