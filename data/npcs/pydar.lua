npc("Pydar", {
	outfit = { look = 160, head = 95, body = 94, legs = 132, feet = 118 },
	messages = {
		greet = "Be greeted |PLAYERNAME|! I can smell the scent of a phoenix on you!",
		farewell = "May the fire in your heart never die, |PLAYERNAME|!",
		walkaway = "May the fire in your heart never die.",
	},
	answers = {
		-- Spark of the Phoenix
		{
			"spark of the phoenix",
			also = { "spark", "phoenix" },
			text = "The Spark of the Phoenix is given by me and by the great geomancer of the local earth temple. Do you wish to receive my part of the Spark of the Phoenix for |BLESSCOST| gold?",
			yes = { text = "So receive the spark of the phoenix, pilgrim.", blesses = 3, cost = "|BLESSCOST|" },
			otherwise = "Maybe another time.",
		},
		{ "gods", text = "The ways of the gods are imprehensible to mortals. On the other hand, the elements are raw forces and can be understood and tamed." },
		{ "job", text = "I am the head pyromancer of Kazordoon." },
		{ "name", text = "My name is Pydar Firefist, Son of Fire, from the Savage Axes." },
		{ "quest", text = "Ask around. There's a lot to do, jawoll." },
		{ "tibia", text = "That is our world." },
		{ "time", text = "It's the fourth age of the yellow flame." },
		{ "monsters", text = "May the great flame devour them all!" },
		{ "life", text = "Life feeds on fire and ultimately fire will feed on life." },
		{ "excalibug", text = "A weapon too powerful to be wielded by mortals. It has to be returned to the fire which gave birth to it." },
		{ "ferumbras", text = "If he ever dares enter Kazordoon I will gladly dump him into the lava. Tthe sacred flame shall bring justice upon him." },
		{ "kazordoon", text = "Our city was founded in ancient times. Abandoned by the gods we once fought for, we created a secure haven for our people." },
		{ "the big old one", text = "This mountain is said to be the oldest in the world. It is the place where fire and earth meet and separate at the same time." },
		{ "bezil", text = "Bezil and Nezil are buying and selling equipment of all kinds." },
		{ "nezil", text = "Bezil and Nezil are buying and selling equipment of all kinds." },
		{ "duria", text = "She is the first knight of Kazordoon. She is responsible for teaching our young warriors how to handle an axe." },
		{ "etzel", text = "Etzel is a true master of the elements. He is a role-model for our youngsters, jawoll." },
		{ "jimbin", text = "He and his wife are running the Jolly Axeman tavern." },
		{ "kroox", text = "He is a smith. If you are looking for exquisite weapons and armour just talk to him." },
		{ "maryza", text = "She and her husband are running the Jolly Axeman tavern." },
		{ "uzgod", text = "Uzgod is a weaponsmith just like those in the old legends." },
		{ "durin", text = "Though we are through with the so-called gods, Durin, the first dwarf to aquire divine powers of his own, is considered a protector of our race." },
		{ "fire", text = "Unlike the gods, the elements don't use mortals as toys, A skilled mind can understand and even control them to some extent." },
		{ "keeper", text = "The ways of the gods are imprehensible to mortals. On the other hand, the elements are raw forces and can be understood and tamed." },
		{ "spiritual", text = "You can receive the Spiritual Shielding in the Whiteflower Temple south of Thais." },
		{ "suns", text = "Ask for the Fire of the Suns in the Suntower near Ab'Dendriel." },
		{ "embrace", text = "The druids north of Carlin can provide you with the Embrace of Tibia." },
		{ "solitude", text = "Talk to the hermit Eremo on the isle of Cormaya about this blessing." },
		{
			"heal",
			text = "You are burning. Let me quench those flames.",
			when = function(player)
				return player:getCondition(CONDITION_FIRE) ~= nil
			end,
			action = function(player)
				player:removeCondition(CONDITION_FIRE)
				player:getPosition():sendMagicEffect(CONST_ME_MAGIC_GREEN)
			end,
		},
		{ "heal", text = "You aren't looking that bad. Sorry, I can't help you. But if you are looking for additional protection you should go on the {pilgrimage} of ashes." },
		{ "pilgrimage", text = "I'm the head pyromancer of Kazordoon. I guess you are here for healing or looking for a blessing." },
		{ "blessing", text = "There are five different blessings available in five sacred places. These blessings are: the {spiritual} shielding, the spark of the {phoenix}, the {embrace} of Tibia, the fire of the {suns} and the wisdom of {solitude}." },
		{ "pyromancer", text = "We are the keepers and shepherds of the elemental force of {fire}." },
	},
})
