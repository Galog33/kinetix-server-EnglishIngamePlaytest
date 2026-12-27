npc("Imbul", {
	job = "sailor",
	outfit = { look = 128, head = 95, body = 2, legs = 63, feet = 115 },
	answers = {
		{
			"east",
			text = "Do you seek a passage to the east end for |TRAVELCOST|?",
			cost = 7,
			yes = { travel = Position(32679, 32777, 7) },
			no = "Maybe another time.",
		},
		{
			"centre",
			text = "Do you seek a passage to the centre for |TRAVELCOST|?",
			cost = 7,
			yes = { travel = Position(32628, 32771, 7) },
			no = "Maybe another time.",
		},
		{ "passage", text = "I can bring you either to the {east} end of Port Hope or to the {centre} of the town, where would you like to go?" },
	},
})
