-- Travel
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

npc("Ziyad", {
	job = "sailor",
	outfit = { look = 146, head = 114, body = 49, legs = 94, feet = 49 },
	says = { "Feel the wind in your hair during one of my carpet rides!" },
	messages = {
		greet = "Ah, the wind brings in another visitor. Welcome, dear guest. Are you looking for a {passage} with my carpet?",
		farewell = "Good bye. Recommend us if you were satisfied with our service.",
		walkaway = "Good bye then.",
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
			text = "Do you seek a passage to Farmine for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { travel = Position(32983, 31539, 1) },
			no = "We would like to serve you some time.",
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
			text = "Do you seek a passage to Zao for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { travel = Position(32983, 31539, 1) },
			no = "We would like to serve you some time.",
		},
		{
			"darashia",
			text = "Do you seek a passage to Darashia for |TRAVELCOST|?",
			cost = 40,
			discount = "postman",
			yes = { travel = Position(33270, 32441, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"darama",
			text = "Do you seek a passage to Darama for |TRAVELCOST|?",
			cost = 40,
			discount = "postman",
			yes = { travel = Position(33270, 32441, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"kazordoon",
			text = "Do you seek a passage to Kazordoon for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { travel = Position(32588, 31941, 0) },
			no = "We would like to serve you some time.",
		},
		{
			"kazor",
			text = "Do you seek a passage to Kazor for |TRAVELCOST|?",
			cost = 70,
			discount = "postman",
			yes = { travel = Position(32588, 31941, 0) },
			no = "We would like to serve you some time.",
		},
		{
			"femor hills",
			text = "Do you seek a passage to Femor Hills for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { travel = Position(32536, 31837, 4) },
			no = "We would like to serve you some time.",
		},
		{
			"hills",
			text = "Do you seek a passage to Hills for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { travel = Position(32536, 31837, 4) },
			no = "We would like to serve you some time.",
		},
		{
			"svargrond",
			text = "Do you seek a passage to Svargrond for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { travel = Position(32253, 31097, 4) },
			no = "We would like to serve you some time.",
		},
		{
			"edron",
			text = "Do you seek a passage to Edron for |TRAVELCOST|?",
			cost = 60,
			discount = "postman",
			yes = { travel = Position(33193, 31784, 3) },
			no = "We would like to serve you some time.",
		},
		{
			"issavi",
			text = "Do you seek a passage to Issavi for |TRAVELCOST|?",
			cost = 100,
			discount = "postman",
			yes = { travel = Position(33957, 31515, 0) },
			no = "We would like to serve you some time.",
		},
		-- Kick
		{ "kick", kicks = { Position(33958, 31512, 1), Position(33959, 31512, 1) } },
		{ "trip", text = "I can fly you to {Darashia}, to {Svargrond}, to {Kazordoon}, to {Zao}, to the {Femor Hills}, to {Edron} or to {Issavi} if you like. Where do you want to go?" },
		{ "route", text = "I can fly you to {Darashia}, to {Svargrond}, to {Kazordoon}, to {Zao}, to the {Femor Hills}, to {Edron} or to {Issavi} if you like. Where do you want to go?" },
		{ "passage", text = "I can fly you to {Darashia}, to {Svargrond}, to {Kazordoon}, to {Zao}, to the {Femor Hills}, to {Edron} or to {Issavi} if you like. Where do you want to go?" },
		{ "fly", text = "I can fly you to {Darashia}, {Edron}, {Issavi}, {Svargrond}, {Kazordoon}, {Zao} or to {Femor Hills} if you like. Where do you want to go?" },
		{ "town", text = "I can fly you to {Darashia}, to {Svargrond}, to {Kazordoon}, to {Zao}, to the {Femor Hills}, to {Edron} or to {Issavi} if you like. Where do you want to go?" },
		{ "destination", text = "I can fly you to {Darashia}, to {Svargrond}, to {Kazordoon}, to {Zao}, to the {Femor Hills}, to {Edron} or to {Issavi} if you like. Where do you want to go?" },
		{ "sail", text = "I can fly you to {Darashia}, to {Svargrond}, to {Kazordoon}, to {Zao}, to the {Femor Hills}, to {Edron} or to {Issavi} if you like. Where do you want to go?" },
		{ "go", text = "I can fly you to {Darashia}, to {Svargrond}, to {Kazordoon}, to {Zao}, to the {Femor Hills}, to {Edron} or to {Issavi} if you like. Where do you want to go?" },
	},
})
