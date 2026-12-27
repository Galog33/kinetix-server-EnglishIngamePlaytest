npc("Captain Chelop", {
	job = "sailor",
	outfit = { look = 289, head = 2, body = 67, legs = 39, feet = 76, addons = 1 },
	says = { "By direct edict of the honorable Henricus, we are ordered to give passage for all recruits to Thais." },
	messages = {
		greet = "Welcome on board, recruit |PLAYERNAME|. Where can I {sail} you today?",
		farewell = "On behalf of the inquisition, I bid you farewell.",
		walkaway = "Good bye then.",
	},
	answers = {
		-- Travel
		{
			"thais",
			also = { "town" },
			text = "Do you seek a passage to Thais for |TRAVELCOST|?",
			cost = 210,
			discount = "postman",
			yes = { travel = Position(32310, 32210, 6) },
			no = "By direct edict of the honorable Henricus himself... well, you know.",
		},
		-- Kick
		{ "kick", kicks = { Position(33495, 32564, 7), Position(33495, 32563, 7), Position(33496, 32562, 7) } },
		{ "sail", text = "I can bring you back to {Thais} if you are weary or you can stay and fight. What shall it be?" },
		{ "name", text = "My name is Chelop and I am a captain of this {inquisition} ship." },
		{ "job", text = "Can't you see? I'm captain of the Pesadilla, the proud {inquisition} ship which anchors here." },
		{ "inquisition", text = "By edict of the honorable Henricus himself, we are ordered to give passage to all recruits of the Roshamuul mission for a small fee." },
		{ "roshamuul", text = "This is the island you are currently on, just in case you forgot." },
	},
})
