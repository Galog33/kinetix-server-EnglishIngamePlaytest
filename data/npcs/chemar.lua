-- Travel
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

npc("Chemar", {
	job = "sailor",
	outfit = { look = 130, head = 95, body = 3, legs = 14, feet = 76 },
	says = {
		"Ask me if you need letters or parcels. I'll deliver them via airmail, of course!",
		"Feel the wind in your hair during one of my carpet rides!",
	},
	shop = {
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "letter", id = 3505, buy = 5, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
		{ "parcel", id = 3503, buy = 15 },
		{ "parcel", id = 3503, buy = 10, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
	},
	messages = {
		greet = "Daraman's blessings, traveller |PLAYERNAME|.",
		farewell = "It was a pleasure to help you, |PLAYERNAME|.",
		walkaway = "It was a pleasure to help you, |PLAYERNAME|.",
	},
	answers = {
		{
			"farmine",
			text = "Never heard about a place like this.",
			when = function(player)
				return player:getStorageValue(TheNewFrontier.Mission10[1]) ~= 2
			end,
		},
		{
			"farmine",
			text = "Do you seek a ride to Farmine for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32983, 31539, 1) },
			no = "You shouldn't miss the experience.",
		},
		{
			"zao",
			text = "Never heard about a place like this.",
			when = function(player)
				return player:getStorageValue(TheNewFrontier.Mission10[1]) ~= 2
			end,
		},
		{
			"zao",
			text = "Do you seek a ride to Zao for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32983, 31539, 1) },
			no = "You shouldn't miss the experience.",
		},
		{
			"edron",
			text = "Do you seek a ride to Edron for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33193, 31784, 3) },
			no = "You shouldn't miss the experience.",
		},
		{
			"svargrond",
			text = "Do you seek a ride to Svargrond for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32253, 31097, 4) },
			no = "You shouldn't miss the experience.",
		},
		{
			"femor hills",
			also = { "hills" },
			text = "Do you seek a ride to Femor Hills for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32536, 31837, 4) },
			no = "You shouldn't miss the experience.",
		},
		{
			"kazordoon",
			also = { "kazor" },
			text = "Do you seek a ride to Kazordoon for |TRAVELCOST|?",
			cost = 80,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32588, 31941, 0) },
			no = "You shouldn't miss the experience.",
		},
		{
			"issavi",
			text = "Do you seek a ride to Issavi for |TRAVELCOST|?",
			cost = 100,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33957, 31515, 0) },
			no = "You shouldn't miss the experience.",
		},
		{
			"marapur",
			text = "Do you seek a ride to Marapur for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33805, 32767, 2) },
			no = "You shouldn't miss the experience.",
		},
		{ "fly", text = "I can fly you to {Edron}, {Issavi}, {Svargrond}, {Kazordoon}, {Zao}, {Femor Hills} or to {Marapur} if you like. Where do you want to go?" },
	},
})
