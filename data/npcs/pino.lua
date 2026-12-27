-- Travel
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

npc("Pino", {
	job = "sailor",
	outfit = { look = 128, head = 115, legs = 67, feet = 114 },
	says = { "Feel the wind in your hair during one of my carpet rides!" },
	messages = {
		greet = "Greetings, traveller |PLAYERNAME|. Where do you want me to {fly} you?",
		farewell = "Good bye!",
		walkaway = "Good bye!",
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
			text = "Do you seek a ride to Do you seek a ride to Farmine for |TRAVELCOST|? for |TRAVELCOST|?",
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
			text = "Do you seek a ride to Do you seek a ride to Farmine for |TRAVELCOST|? for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32983, 31539, 1) },
			no = "You shouldn't miss the experience.",
		},
		{
			"darashia",
			text = "Do you seek a ride to Darashia on Darama for |TRAVELCOST|?",
			cost = 40,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33270, 32441, 6) },
			no = "You shouldn't miss the experience.",
		},
		{
			"darama",
			text = "Do you seek a ride to Darashia on Darama for |TRAVELCOST|?",
			cost = 40,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(33270, 32441, 6) },
			no = "You shouldn't miss the experience.",
		},
		{
			"kazordoon",
			text = "Do you seek a ride to Kazordoon for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32588, 31941, 0) },
			no = "You shouldn't miss the experience.",
		},
		{
			"kazor",
			text = "Do you seek a ride to Kazordoon for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32588, 31941, 0) },
			no = "You shouldn't miss the experience.",
		},
		{
			"femor hills",
			text = "Do you seek a ride to the Femor Hills for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32536, 31837, 4) },
			no = "You shouldn't miss the experience.",
		},
		{
			"hills",
			text = "Do you seek a ride to the Femor Hills for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32536, 31837, 4) },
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
		{ "fly", text = "I can fly you to {Darashia}, {Issavi}, {Svargrond}, {Kazordoon}, {Zao}, {Femor Hills} or to {Marapur} if you like. Where do you want to go?" },
	},
})
