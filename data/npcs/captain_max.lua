npc("Captain Max", {
	job = "sailor",
	outfit = { look = 134, head = 95, body = 10, legs = 56, feet = 77 },
	says = { "Whoah. That was a large shadow passing by." },
	shop = {
		{ "helmet of the deep", buy = 5000 },
	},
	messages = {
		greet = "Ahoy, |PLAYERNAME|. On a mission for the explorer society, eh?",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
	answers = {
		{
			"calassa",
			text = "I'm sorry but we don't serve this route.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_6.ExplorerSociety.CalassaQuest) < 1
			end,
		},
		{
			"calassa",
			text = "Should I bring you to Calassa for 200 gold?",
			cost = 200,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(31911, 32710, 6) },
			no = "You shouldn't miss the experience.",
		},
		{
			"yalahar",
			text = "I'm sorry but we don't serve this route.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_4.InServiceOfYalahar.TheWayToYalahar) < 1
			end,
		},
		{
			"yalahar",
			text = "That is quite a long unprofitable travel. I'll bring you to Yalahar for 400 gold though. Is that ok with you?",
			cost = 400,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32804, 31270, 6) },
			no = "You shouldn't miss the experience.",
		},
		{ "sail", text = "Welcome on board, noble |PLAYERNAME|. I can bring you to {Calassa} or {Yalahar}, but only if you have the according mission from {Berenice} or {Wyrdin}." },
		{ "passage", text = "Welcome on board, noble |PLAYERNAME|. I can bring you to {Calassa} or {Yalahar}, but only if you have the according mission from {Berenice} or {Wyrdin}." },
		{ "job", text = "I am the captain of this ship." },
		{ "captain", text = "I am the captain of this ship." },
	},
})
