npc("Legola", {
	outfit = { look = 137, head = 72, body = 68, legs = 68, feet = 95 },
	says = { "Teaching paladin spells! Just come to me!" },
	shop = {
		{ "girlish hair decoration", sell = 30 },
		{ "hunters quiver", id = 11469, sell = 80 },
		{ "protective charm", sell = 60 },
	},
	answers = {
		-- Sniper Gloves
		{
			"sniper gloves",
			text = "We are always looking for sniper gloves. They are supposed to raise accuracy. If you find a pair, bring them here. Maybe I can offer you a nice trade.",
			when = function(player)
				return player:getItemCount(5875) == 0
			end,
		},
		-- Free Account
		{
			"sniper gloves",
			text = "You found sniper gloves?! Incredible! I would love to grant you the sniper gloves accessory, but I can only do that for premium warriors. However, I would pay you 2000 gold pieces for them. How about it?",
			when = function(player)
				return not player:isPremium()
			end,
			answers = {
				{
					"yes",
					text = "Maybe another time.",
					reset = true,
					when = function(player)
						return player:getItemCount(5875) == 0
					end,
				},
				{
					"yes",
					text = "Alright! Here is your money, thank you very much.",
					reset = true,
					action = function(player)
						player:removeItem(5875, 1)
						player:addMoney(2000)
					end,
				},
				{ "no", text = "Maybe another time.", reset = true },
			},
		},
		-- Premium account with addon
		{
			"sniper gloves",
			text = "Did you find sniper gloves AGAIN?! Incredible! I cannot grant you other accessories, but would you like to sell them to me for 2000 gold pieces?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.Hunter.AddonGlove) == 1
			end,
			answers = {
				{
					"yes",
					text = "Maybe another time.",
					reset = true,
					when = function(player)
						return player:getItemCount(5875) == 0
					end,
				},
				{
					"yes",
					text = "Alright! Here is your money, thank you very much.",
					reset = true,
					action = function(player)
						player:removeItem(5875, 1)
						player:addMoney(2000)
					end,
				},
				{ "no", text = "Maybe another time.", reset = true },
			},
		},
		{
			"sniper gloves",
			text = "You found sniper gloves?! Incredible! Listen, if you give them to me, I will grant you the right to wear the sniper gloves accessory. How about it?",
			when = function(player)
				return player:getStorageValue(Storage.Quest.U7_8.HunterOutfits.Hunter.AddonGlove) == -1
			end,
			answers = {
				{
					"yes",
					text = "No problem, maybe another time.",
					reset = true,
					when = function(player)
						return player:getItemCount(5875) == 0
					end,
				},
				{
					"yes",
					text = "Great! I hereby grant you the right to wear the sniper gloves as an accessory. Congratulations!",
					reset = true,
					action = function(player)
						player:removeItem(5875, 1)
						player:setStorageValue(Storage.Quest.U7_8.HunterOutfits.Hunter.AddonGlove, 1)
						player:addOutfitAddon(129, 2)
						player:addOutfitAddon(137, 1)
						player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
					end,
				},
				{ "no", text = "No problem, maybe another time.", reset = true },
			},
		},
		{ teaches = "conjure explosive arrow", cost = 1000 },
		{ teaches = "conjure arrow", cost = 450 },
		{ teaches = "destroy field rune", cost = 700 },
		{ teaches = "divine healing", cost = 3000 },
		{ teaches = "great light", cost = 500 },
		{ teaches = "intense healing", cost = 350 },
		{ teaches = "lesser ethereal spear", cost = 0 },
		{ teaches = "light healing", cost = 0 },
		{ teaches = "light", cost = 0 },
		{ teaches = "magic patch", cost = 0 },
		{ teaches = "arrow call", cost = 0 },
		{ teaches = "cure poison", cost = 150 },
		{ teaches = "find fiend", cost = 1000 },
		{ teaches = "find person", cost = 80 },
		{ "spells", text = "I can teach you {attack} spells, {healing} spells, {support} spells and spells for {runes}. What kind of spell do you wish to learn? I can also tell you which spells are available at your {level}." },
		{ "attack", text = "My attack spells is: {Lesser Ethereal Spear}." },
		{ "healing", text = "My healing spells are: {Cure Poison}, {Divine Healing}, {Intense Healing}, {Light Healing} and {Magic Patch}." },
		{ "support", text = "My support spells are: {Arrow Call}, {Conjure Arrow}, {Conjure Explosive Arrow}, {Find Fiend}, {Find Person}, {Great Light} and {Light}." },
		{ "runes", text = "My rune spells are: {Destroy Field} Rune." },
		{
			"level",
			text = "I have spells for level {1}, {8}, {10}, {13}, {17}, {20}, {25} and {35}.",
			answers = {
				{ "35", text = "For level 35 I have {Divine Healing} for 3000 gold." },
				{ "25", text = "For level 25 I have {Conjure Explosive Arrow} for 1000 gold and {Find Fiend} for 1000 gold." },
				{ "20", text = "For level 20 I have {Intense Healing} for 350 gold." },
				{ "17", text = "For level 17 I have {Destroy Field} Rune for 700 gold." },
				{ "13", text = "For level 13 I have {Conjure Arrow} for 450 gold and {Great Light} for 500 gold." },
				{ "10", text = "For level 10 I have {Cure Poison} for 150 gold." },
				{ "8", text = "For level 8 I have {Find Person} for 80 gold, {Light} for free and {Light Healing} for free." },
				{ "1", text = "For level 1 I have {Arrow Call} for free, {Lesser Ethereal Spear} for free and {Magic Patch} for free." },
			},
		},
	},
})
