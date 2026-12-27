npc("Maris (Fenrock)", {
	name = "Maris",
	job = "sailor",
	outfit = { look = 151, head = 78, body = 51, legs = 85, feet = 126 },
	messages = {
		greet = "Oh, you're still alive. Hello, |PLAYERNAME|.",
		farewell = "Yeah, bye or whatever.",
		walkaway = "Bye.",
	},
	answers = {
		{
			"yalahar",
			text = "Do you want go to back to Yalahar for |TRAVELCOST|?",
			cost = 100,
			yes = { travel = Position(32649, 31292, 6) },
			no = "Alright then!",
		},
		{
			"mistrock",
			text = "Do you want go to to the Mistrock for |TRAVELCOST|?",
			cost = 50,
			yes = { travel = Position(32640, 31439, 7) },
			no = "Alright then!",
		},
		-- Kick
		{ "kick", kicks = { Position(32561, 31312, 7) } },
		{ "offer", text = "I can take you to {Yalahar} or {Mistrock}!" },
		{ "passage", text = "I can take you to {Yalahar} or {Mistrock}!" },
		{ "job", text = "I am Maris, Captain of this ship." },
		{ "captain", text = "I am Maris, Captain of this ship." },
	},
})
