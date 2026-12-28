local yalahar = include("quests/yalahar")

npc("Tony", {
	outfit = { look = 131, head = 58, body = 43, legs = 38, feet = 76 },
	answers = yalahar.guard(
		"Tony",
		"Uhm, report, eh? <slowly gives a clumsy description of recent problems>.",
		{ "arena", "Arena", Position(32695, 31254, 7) },
		{ "foreigner", "Foreigner", Position(32695, 31259, 7) }
	),
})
