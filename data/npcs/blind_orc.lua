npc("Blind Orc", {
	job = "trader",
	outfit = { look = 5 },
	messages = {
		walkaway = "Futchi.",
	},
	answers = {
		-- Greeting and Farewell
		{ "charach", text = "Ikem Charach maruk.", greets = true },
		{ "futchi", text = "Futchi!", parts = true },
		{ "", text = "Buta humak!", before_hello = true },
		{ "ikem", "goshak", text = "Ikem pashak porak, bata, dora. Ba goshak maruk?" },
		{ "goshak", "porak", text = "Ikem pashak charcha, burka, burka bata, hakhak. Ba goshak maruk?" },
		{ "goshak", "bata", text = "Ikem pashak aka bora, tulak bora, grofa. Ba goshak maruk?" },
		{ "goshak", "dora", text = "Ikem pashak donga. Ba goshak maruk?" },
		-- Bow
		{
			"goshak", "batuk",
			text = "Ahhhh, maruk, goshak batuk?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 400
					end,
					action = function(player)
						if player:removeMoneyBank(400) then
							player:addItem(3350, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- 10 Arrows
		{
			"goshak", "pixo",
			text = "Maruk goshak tefar pixo ul batuk?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 30
					end,
					action = function(player)
						if player:removeMoneyBank(30) then
							player:addItem(3447, 10)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- Brass Shield
		{
			"goshak", "donga",
			text = "Maruk goshak ta?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 65
					end,
					action = function(player)
						if player:removeMoneyBank(65) then
							player:addItem(3411, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- Leather Armor
		{
			"goshak", "bora",
			text = "Maruk goshak ta?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 25
					end,
					action = function(player)
						if player:removeMoneyBank(25) then
							player:addItem(3361, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- Studded Armor
		{
			"goshak", "tulak", "bora",
			text = "Maruk goshak ta?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 90
					end,
					action = function(player)
						if player:removeMoneyBank(90) then
							player:addItem(3378, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- Studded Helmet
		{
			"goshak", "grofa",
			text = "Maruk goshak ta?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 60
					end,
					action = function(player)
						if player:removeMoneyBank(60) then
							player:addItem(3376, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- Sabre
		{
			"goshak", "charcha",
			text = "Maruk goshak ta?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 25
					end,
					action = function(player)
						if player:removeMoneyBank(25) then
							player:addItem(3273, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- Sword
		{
			"goshak", "burka", "bata",
			text = "Maruk goshak ta?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 85
					end,
					action = function(player)
						if player:removeMoneyBank(85) then
							player:addItem(3264, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- Short Sword
		{
			"goshak", "burka",
			text = "Maruk goshak ta?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 30
					end,
					action = function(player)
						if player:removeMoneyBank(30) then
							player:addItem(3294, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
		-- Hatchet
		{
			"goshak", "hakhak",
			text = "Maruk goshak ta?",
			answers = {
				{
					"mok",
					text = "Maruk rambo zambo!",
					reset = true,
					when = function(player)
						return player:getMoney() + player:getBankBalance() >= 85
					end,
					action = function(player)
						if player:removeMoneyBank(85) then
							player:addItem(3276, 1)
						end
					end,
				},
				{ "mok", text = "Maruk nixda!", reset = true },
			},
			otherwise = "Buta maruk klamuk!",
		},
	},
})
