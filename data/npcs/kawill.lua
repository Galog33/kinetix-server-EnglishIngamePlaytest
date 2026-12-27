npc("Kawill", {
	outfit = { look = 66 },
	messages = {
		greet = "Welcome |PLAYERNAME|! May earth protect you!",
		farewell = "Earth under your feet, |PLAYERNAME|!",
		walkaway = "Earth under your feet, pilgrim. What brings you here?",
	},
	answers = {
		-- Kawill Blessing
		{
			"spark of the phoenix",
			also = { "spark", "phoenix" },
			text = "The Spark of the Phoenix is given by me and by the great pyromancer in the nearby fire temple. Do you wish to receive my part of the Spark of the Phoenix?",
			when = function(player)
				return player:getStorageValue(Storage.KawillBlessing) ~= 1
			end,
			yes = {
				text = "So receive the blessing of the life-giving earth, pilgrim.",
				reset = true,
				action = function(player)
					player:setStorageValue(Storage.KawillBlessing, 1)
					player:getPosition():sendMagicEffect(CONST_ME_MAGIC_BLUE)
				end,
			},
			otherwise = "Ok. If you don't want it...",
		},
		{ "god", text = "The gods are treacherous and vain. They want to use us like they did in the past. Only the elements can be trusted, because all they want is for nature to run its set course." },
		{ "job", text = "I am the great geomancer of dwarvenkind." },
		{ "geomancer", text = "We investigate the will of the earth. It is our duty to make sure things to work in their natural way." },
		{ "life", text = "Life is born by earth and fed by earth." },
		{ "name", text = "I am Kawill Marbleeye, Son of Earth, from the Molten Rock." },
		{ "quest", text = "There's nothing I need, better ask others." },
		{ "tibia", text = "Nice world in general. It's a shame there is so much water ruining the general impression." },
		{ "time", text = "Time is not of importance." },
		{ "monsters", text = "May the earth swallow them all!" },
		{ "excalibug", text = "Ah, a weapon to be feared by man, beast and god alike, jawoll. He who wields it will be both blessed and cursed at the same time." },
		{ "ferumbras", text = "The day will come when he finally bites the dust." },
		{ "kazordoon", text = "By using the powers of fire and earth we forced the river that once wound its way through the big old one in other directions, and created our home." },
		{ "bezil", text = "Bezil and Nezil have pawn and equpiment shop with an amazing stock." },
		{ "nezil", text = "Bezil and Nezil have pawn and equpiment shop with an amazing stock." },
		{ "duria", text = "The first knight of dwarvenkind is a fine woman." },
		{ "etzel", text = "I fear the sorcerers focus on the destructive forces of fire. They forget about the protection earth could provide." },
		{ "jimbin", text = "He is a jolly fellow and one of the oldest dwarves alive." },
		{ "kroox", text = "He is a fine smith and his armour may save your neck one day." },
		{ "maryza", text = "She is a fine cook, jawoll." },
		{ "uzgod", text = "Uzgod is a blacksmith and understands the ways of his element well." },
		{ "kruzak", text = "The emperor has rarely visited the temple district in the last years. He should care more about spirituality then about politics. Jawoll." },
		{ "emperor", text = "The emperor has rarely visited the temple district in the last years. He should care more about spirituality then about politics. Jawoll." },
		{ "durin", text = "The celestial paladin, the protector of our race. The only divine being we care for and the only one who still cares for dwarfs." },
		{ "fire", text = "Where earth is giving, fire is taking. That is the way of the elements." },
		{ "earth", text = "The lifegiving earth protects us, feeds us and takes us home after death." },
		{ "the big old one", text = "The mountain we live in is called the big old one. It's the mountain of mountains, and it isand like a friend and protector to our race." },
	},
})
