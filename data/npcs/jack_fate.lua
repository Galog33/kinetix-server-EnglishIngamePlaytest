npc("Jack Fate", {
	job = "sailor",
	outfit = { look = 129, head = 19, body = 69, legs = 107, feet = 50 },
	says = { "Passages to Edron, Thais, Venore, Darashia, Ankrahmun, Yalahar and Port Hope." },
	messages = {
		greet = "Welcome on board, Sir |PLAYERNAME|.",
		farewell = "Good bye. Recommend us if you were satisfied with our service.",
		walkaway = "Good bye then.",
	},
	answers = {
		{
			"edron",
			text = (nil or "Do you seek a passage to ") .. ("edron"):titleCase() .. " for |TRAVELCOST|?",
			cost = 170,
			discount = "postman",
			yes = { travel = Position(33173, 31764, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"venore",
			text = (nil or "Do you seek a passage to ") .. ("venore"):titleCase() .. " for |TRAVELCOST|?",
			cost = 180,
			discount = "postman",
			yes = { travel = Position(32954, 32022, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"port hope",
			text = (nil or "Do you seek a passage to ") .. ("port hope"):titleCase() .. " for |TRAVELCOST|?",
			cost = 50,
			discount = "postman",
			yes = { travel = Position(32527, 32784, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"darashia",
			text = (nil or "Do you seek a passage to ") .. ("darashia"):titleCase() .. " for |TRAVELCOST|?",
			cost = 200,
			discount = "postman",
			yes = { travel = Position(33289, 32480, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"ankrahmun",
			text = (nil or "Do you seek a passage to ") .. ("ankrahmun"):titleCase() .. " for |TRAVELCOST|?",
			cost = 90,
			discount = "postman",
			yes = { travel = Position(33092, 32883, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"goroma",
			text = "Never heard about a place like this.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.TheShatteredIsles.AccessToGoroma) ~= 1
			end,
		},
		{
			"goroma",
			text = ("Ugh. You really want to go back to Goroma? I'll surely have to repair my ship afterwards, so I won't charge. Okay?" or "Do you seek a passage to ") .. ("goroma"):titleCase() .. " for |TRAVELCOST|?",
			cost = 0,
			discount = "postman",
			yes = { travel = Position(32161, 32558, 6) },
			no = "We would like to serve you some time.",
		},
		{
			"yalahar",
			text = "I'm sorry but I don't sail there.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.SearoutesAroundYalahar.LibertyBay) ~= 1 and player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.SearoutesAroundYalahar.TownsCounter) < 5
			end,
		},
		{
			"yalahar",
			text = (nil or "Do you seek a passage to ") .. ("yalahar"):titleCase() .. " for |TRAVELCOST|?",
			cost = 275,
			discount = "postman",
			yes = { travel = Position(32816, 31272, 6) },
			no = "We would like to serve you some time.",
		},
		-- Thais
		{
			"thais",
			text = "Do you seek a passage to Thais for |TRAVELCOST|?",
			cost = 180,
			discount = "postman",
			yes = {
				text = "I have to warn you - we might get into a tropical storm on that route. I'm not sure if my ship will withstand it. Do you really want to travel to Thais?",
				yes = {
					travel = function(player)
						return math.random(8) == 1 and Position(32161, 32558, 6) or Position(32310, 32210, 6)
					end,
					cost = 180,
					discount = "postman",
				},
				no = "We would like to serve you some time.",
			},
			no = "We would like to serve you some time.",
		},
		{ "sail", text = "Where do you want to go? To {Edron}, {Thais}, {Venore}, {Darashia}, {Ankrahmun}, {Yalahar} or {Port Hope}?" },
		{ "passage", text = "Where do you want to go? To {Edron}, {Thais}, {Venore}, {Darashia}, {Ankrahmun}, {Yalahar} or {Port Hope}?" },
		{ "name", text = "My name is Jack Fate from the Royal Tibia Line." },
		{ "job", text = "I'm the captain of this sailing ship." },
		{ "captain", text = "I'm the captain of this sailing ship." },
		{ "liberty bay", text = "That's where we are." },
	},
})
