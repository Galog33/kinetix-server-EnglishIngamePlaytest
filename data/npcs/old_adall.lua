npc("Old Adall", {
	job = "sailor",
	outfit = { look = 130, head = 95, body = 26, legs = 115, feet = 76 },
	answers = {
		{
			"east",
			text = "Do you seek a passage to the east end for |TRAVELCOST|?",
			cost = 7,
			yes = { travel = Position(32679, 32777, 7) },
			no = "Maybe another time.",
		},
		{
			"west",
			text = "Do you seek a passage to the west end for |TRAVELCOST|?",
			cost = 7,
			yes = { travel = Position(32558, 32780, 7) },
			no = "Maybe another time.",
		},
		{ "passage", text = "I can bring you either to the east end of Port Hope or to the west end of the town, where would you like to go?" },
	},
})
