local randomDestination = { Position(32255, 31197, 7), Position(32225, 31381, 7), Position(32462, 31174, 7), Position(32333, 31227, 7) }

npc("Buddel (Raider Camp)", {
	name = "Buddel",
	job = "sailor",
	outfit = { look = 143, head = 19, body = 57, legs = 22, feet = 20 },
	shop = {
		{ "compass", sell = 45 },
	},
	messages = {
		greet = "Where are we at the moment? Is this {Svargrond}? NO,*HICKS* it's Camp! Anyway, where do you want to go?",
	},
	answers = {
		{
			"svargrond",
			text = "No, no, no, you even are no barb....barba...er.. one of us!!!! Talk to the Jarl first!",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) ~= 8
			end,
		},
		{
			"svargrond",
			text = "Ohh, you got a nice ring there! Ya don't have to pay if you gimme the ring and I promise you I will bring you to the correct spot!*HICKS* Alright?",
			when = function(player)
				return player:getItemCount(3097) > 0
			end,
			yes = {
				travel = Position(32255, 31197, 7),
				cost = 0,
				when = function(player)
					return player:removeItem(3097, 1)
				end,
			},
			no = {
				text = "Give me 50 gold and I bring you to svargrond. 'kay?",
				answers = {
					{ "no", text = "You shouldn't miss the experience.", reset = true },
					{
						"yes",
						travel = Position(32255, 31197, 7),
						cost = 50,
						discount = "postman",
						when = function()
							return math.random(5) > 1
						end,
					},
					{
						"yes",
						travel = function()
							return randomDestination[math.random(#randomDestination)]
						end,
						cost = 50,
						discount = "postman",
						when = function()
							return math.random(5) > 1
						end,
					},
				},
			},
		},
		{
			"svargrond",
			text = "You know a town nicer than this? NICER DICER! Apropos, don't play dice when you are drunk ...",
			cost = 50,
			discount = "postman",
			answers = {
				{ "no", text = "You shouldn't miss the experience.", reset = true },
				{
					"yes",
					travel = Position(32255, 31197, 7),
					cost = 50,
					discount = "postman",
					when = function()
						return math.random(5) > 1
					end,
				},
				{
					"yes",
					travel = function()
						return randomDestination[math.random(#randomDestination)]
					end,
					cost = 50,
					discount = "postman",
					when = function()
						return math.random(5) > 1
					end,
				},
			},
		},
		{
			"okolnir",
			text = "No, no, no, you even are no barb....barba...er.. one of us!!!! Talk to the Jarl first!",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) ~= 8
			end,
		},
		{
			"okolnir",
			text = "Ohh, you got a nice ring there! Ya don't have to pay if you gimme the ring and I promise you I will bring you to the correct spot!*HICKS* Alright?",
			when = function(player)
				return player:getItemCount(3097) > 0
			end,
			yes = {
				travel = Position(32225, 31381, 7),
				cost = 0,
				when = function(player)
					return player:removeItem(3097, 1)
				end,
			},
			no = {
				text = "Give me 50 gold and I bring you to okolnir. 'kay?",
				answers = {
					{ "no", text = "You shouldn't miss the experience.", reset = true },
					{
						"yes",
						travel = Position(32225, 31381, 7),
						cost = 50,
						discount = "postman",
						when = function()
							return math.random(5) > 1
						end,
					},
					{
						"yes",
						travel = function()
							return randomDestination[math.random(#randomDestination)]
						end,
						cost = 50,
						discount = "postman",
						when = function()
							return math.random(5) > 1
						end,
					},
				},
			},
		},
		{
			"okolnir",
			text = "It's nice there. Except of the ice dragons which are not very companionable.",
			cost = 50,
			discount = "postman",
			answers = {
				{ "no", text = "You shouldn't miss the experience.", reset = true },
				{
					"yes",
					travel = Position(32225, 31381, 7),
					cost = 50,
					discount = "postman",
					when = function()
						return math.random(5) > 1
					end,
				},
				{
					"yes",
					travel = function()
						return randomDestination[math.random(#randomDestination)]
					end,
					cost = 50,
					discount = "postman",
					when = function()
						return math.random(5) > 1
					end,
				},
			},
		},
		{
			"helheim",
			text = "No, no, no, you even are no barb....barba...er.. one of us!!!! Talk to the Jarl first!",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) ~= 8
			end,
		},
		{
			"helheim",
			text = "T'at is a small island to the east.",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_0.TheIceIslands.Questline) < 30
			end,
		},
		{
			"helheim",
			text = "Ohh, you got a nice ring there! Ya don't have to pay if you gimme the ring and I promise you I will bring you to the correct spot!*HICKS* Alright?",
			when = function(player)
				return player:getItemCount(3097) > 0
			end,
			yes = {
				travel = Position(32462, 31174, 7),
				cost = 0,
				when = function(player)
					return player:removeItem(3097, 1)
				end,
			},
			no = {
				text = "Give me 50 gold and I bring you to helheim. 'kay?",
				answers = {
					{ "no", text = "You shouldn't miss the experience.", reset = true },
					{
						"yes",
						travel = Position(32462, 31174, 7),
						cost = 50,
						discount = "postman",
						when = function()
							return math.random(5) > 1
						end,
					},
					{
						"yes",
						travel = function()
							return randomDestination[math.random(#randomDestination)]
						end,
						cost = 50,
						discount = "postman",
						when = function()
							return math.random(5) > 1
						end,
					},
				},
			},
		},
		{
			"helheim",
			text = "T'at is a small island to the east.",
			cost = 50,
			discount = "postman",
			answers = {
				{ "no", text = "You shouldn't miss the experience.", reset = true },
				{
					"yes",
					travel = Position(32462, 31174, 7),
					cost = 50,
					discount = "postman",
					when = function()
						return math.random(5) > 1
					end,
				},
				{
					"yes",
					travel = function()
						return randomDestination[math.random(#randomDestination)]
					end,
					cost = 50,
					discount = "postman",
					when = function()
						return math.random(5) > 1
					end,
				},
			},
		},
		{
			"tyrsung",
			text = "No, no, no, you even are no barb....barba...er.. one of us!!!! Talk to the Jarl first!",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U8_0.BarbarianTest.Questline) ~= 8
			end,
		},
		{
			"tyrsung",
			text = "Ohh, you got a nice ring there! Ya don't have to pay if you gimme the ring and I promise you I will bring you to the correct spot!*HICKS* Alright?",
			when = function(player)
				return player:getItemCount(3097) > 0
			end,
			yes = {
				travel = Position(32333, 31227, 7),
				cost = 0,
				when = function(player)
					return player:removeItem(3097, 1)
				end,
			},
			no = {
				text = "Give me 50 gold and I bring you to tyrsung. 'kay?",
				answers = {
					{ "no", text = "You shouldn't miss the experience.", reset = true },
					{
						"yes",
						travel = Position(32333, 31227, 7),
						cost = 50,
						discount = "postman",
						when = function()
							return math.random(5) > 1
						end,
					},
					{
						"yes",
						travel = function()
							return randomDestination[math.random(#randomDestination)]
						end,
						cost = 50,
						discount = "postman",
						when = function()
							return math.random(5) > 1
						end,
					},
				},
			},
		},
		{
			"tyrsung",
			text = "*HICKS* Big, big island east of here. Venorian hunters settled there ..... I could bring you north of their camp.",
			cost = 50,
			discount = "postman",
			answers = {
				{ "no", text = "You shouldn't miss the experience.", reset = true },
				{
					"yes",
					travel = Position(32333, 31227, 7),
					cost = 50,
					discount = "postman",
					when = function()
						return math.random(5) > 1
					end,
				},
				{
					"yes",
					travel = function()
						return randomDestination[math.random(#randomDestination)]
					end,
					cost = 50,
					discount = "postman",
					when = function()
						return math.random(5) > 1
					end,
				},
			},
		},
		-- Kick
		{ "kick", text = "Get out o' here!*HICKS*", kicks = { Position(32020, 31297, 7), Position(32021, 31297, 7), Position(32022, 31297, 7) } },
		{ "passage", also = { "trip", "go", "sail" }, text = "Where are we at the moment? Is this Svargrond? Ahh yes!*HICKS* Where do you want to go?" },
	},
})
