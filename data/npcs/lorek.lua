npc("Lorek", {
	job = "sailor",
	outfit = { look = 132, head = 19, body = 10, legs = 38, feet = 95 },
	answers = {
		{
			"west",
			text = "Do you seek a passage to " .. ("the west end of Port Hope" or ("west"):titleCase()) .. " for |TRAVELCOST|?",
			cost = 7,
			yes = { travel = Position(32558, 32780, 7) },
			no = "Maybe another time.",
		},
		{
			"centre",
			text = "Do you seek a passage to " .. ("the centre of Port Hope" or ("centre"):titleCase()) .. " for |TRAVELCOST|?",
			cost = 7,
			yes = { travel = Position(32628, 32771, 7) },
			no = "Maybe another time.",
		},
		{
			"darama",
			text = "Do you seek a passage to " .. (nil or ("darama"):titleCase()) .. " for |TRAVELCOST|?",
			cost = 30,
			yes = { travel = Position(32987, 32729, 7) },
			no = "Maybe another time.",
		},
		{
			"center",
			text = "Do you seek a passage to " .. ("the centre of Port Hope" or ("center"):titleCase()) .. " for |TRAVELCOST|?",
			cost = 0,
			yes = { travel = Position(32628, 32771, 7) },
			no = "Maybe another time.",
		},
		{
			"chor",
			text = "Do you seek a passage to " .. (nil or ("chor"):titleCase()) .. " for |TRAVELCOST|?",
			cost = 30,
			when = function(player)
				return player:getPawAndFurRank() >= 3
			end,
			yes = { travel = Position(32968, 32799, 7) },
			no = "Maybe another time.",
		},
		{
			"banuta",
			text = "Do you seek a passage to " .. (nil or ("banuta"):titleCase()) .. " for |TRAVELCOST|?",
			cost = 30,
			when = function(player)
				return player:getPawAndFurRank() >= 3
			end,
			yes = { travel = Position(32826, 32631, 7) },
			no = "Maybe another time.",
		},
		{
			"mountain",
			text = "Do you seek a passage to " .. (nil or ("mountain"):titleCase()) .. " for |TRAVELCOST|?",
			cost = 30,
			when = function(player)
				return player:getPawAndFurRank() >= 3
			end,
			yes = { travel = Position(32987, 32729, 7) },
			no = "Maybe another time.",
		},
		{
			"mountain pass",
			text = "Do you seek a passage to " .. (nil or ("mountain pass"):titleCase()) .. " for |TRAVELCOST|?",
			cost = 30,
			when = function(player)
				return player:getPawAndFurRank() >= 3
			end,
			yes = { travel = Position(32987, 32729, 7) },
			no = "Maybe another time.",
		},
		{ "ferumbras", text = "I heard he is some scary magician or so." },
		{ "passage", text = "I can travel you to west, centre, darama, chor or banuta." },
	},
})
