local npcHandler = npc("Pythius The Rotten", {
	job = "trader",
	outfit = { look = 231 },
	still = true,
	messages = {
		greet = "I {AWAITED} YOU!",
		farewell = "COME BACK ANYTIME AND BRING ME TREASURES.",
		walkaway = "COME BACK ANYTIME AND BRING ME TREASURES.",
	},
	answers = {
		{
			"treasure",
			text = "LIKE MY TREASURE? WANNA PICK SOMETHING OUT OF IT?",
			yes = "ALRIGHT. BUT FIRST OF ALL I WANT YOU TO BRING ME SOMETHING IN EXCHANGE. SURPRISE ME....AND IF I LIKE IT, YOU MAY GET WHAT YOU DESERVE.",
			no = { text = "HAVE YOU SEEN THESE LEGENDARY ITEMS BACK THERE? WHO COULD REFUSE THE CHANCE OF OBTAINING ONE?!? SO WHAT IS YOUR ANSWER?" },
		},
		{
			"offer",
			text = "I GRANT YOU ACCESS TO THE DUNGEON IN THE NORTH. YOU'LL FIND SOME OF MY LIVING BROTHERS THERE....BUT.....EVERY TIME YOU WANT TO ENTER YOU HAVE TO GIVE ME SOMETHING PRECIOUS. ALRIGHT?",
			when = function(player)
				return player:getLevel() > 99
			end,
			yes = {
				text = "AS YOU WISH. WHAT DO YOU HAVE TO OFFER?",
				answers = {
					{
						"golden mug",
						text = "I LIKE THAT AND GRANT YOU ACCESS TO THE DUNGEON IN THE NORTH FOR THE NEXT FEW MINUTES. COME BACK ANYTIME AND BRING ME MORE TREASURES.",
						reset = true,
						when = function(player)
							return player:getItemCount(2903) > 0
						end,
						action = function(player)
							player:removeItem(2903, 1)
							player:setStorageValue(Storage.Quest.U8_4.TheHiddenCityOfBeregar.PythiusTheRotten, os.time() + 180)
						end,
					},
					{ "golden mug", text = "THIS IS NOT WORTH BEING PART OF MY TREASURE! BRING ME SOMETHING ELSE.", reset = true },
				},
				otherwise = "THIS IS NOT WORTH BEING PART OF MY TREASURE! BRING ME SOMETHING ELSE",
			},
			otherwise = "TELL ME IF YOU CHANGE YOUR MIND. MY TREASURE THIRSTS FOR GOLD.",
		},
		{ "offer", text = "YOU LITTLE MAGGOT. COME BACK TO ME WHEN YOU CAN HANDLE A FIGHT AGAINST MY KIND." },
		{ "awaited", text = "I HAVE A MISSION FOR YOU BUT YOU NEED TO DIE FIRST AND RETURN AS AN {UNDEAD} CREATURE. COME BACK TO ME WHEN YOU ACHIEVED THIS GOAL." },
		{ "exchange", text = "EVERYTHING YOU CARRY WITH YOU CAN ALSO BE FOUND IN MY {TREASURE}. BRING ME SOMETHING I DON'T OWN!!!" },
		{ "mission", text = "I HAVE A MISSION FOR YOU BUT YOU NEED TO DIE FIRST AND RETURN AS AN {UNDEAD} CREATURE. COME BACK TO ME WHEN YOU ACHIEVED THIS GOAL." },
		{ "undead", text = "BOON AND BANE. I HAVE CHOSEN THIS LIFE VOLUNTARILLY AND I NEVER REGRET IT. MY {TREASURE} IS GROWING BIGGER EACH DAY." },
	},
})

npcHandler:setCallback(CALLBACK_MESSAGE_DEFAULT, creatureSayCallback)
