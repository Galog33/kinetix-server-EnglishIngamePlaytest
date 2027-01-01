local newhaven, towns = include("newhaven"), include("towns")

-- ASSUMED(15.40): her outfit, and the words for who is not of level 8 yet.
npc("Anna", {
	job = "sailor",
	outfit = { look = 155, head = 96, body = 87, legs = 95, feet = 115 },
	still = true,
	says = {
		"Ready for a passage to the continent?",
		"No fear! This ferry will take you safely to the island Targuna.",
	},
	messages = {
		greet = "Hello, my friend. Do you seek {passage} to the island {Targuna}?",
		farewell = "Take care!",
		walkaway = "Take care!",
	},
	answers = {
		{
			"passage",
			also = { "ferry", "sail" },
			when = function(player)
				return player:getLevel() < newhaven.LEAVES_AT
			end,
			text = "You are not ready for this journey yet. Come back once you have reached level 8.",
		},
		{
			"passage",
			also = { "ferry", "sail" },
			text = "I'm offering a ferry service to the island {Targuna}, are you interested?",
			yes = {
				reset = true,
				goodbye = true,
				action = function(player)
					local own = player:own()
					if own:town() == newhaven.TOWN and own:vocation() ~= 0 and own:level() >= newhaven.LEAVES_AT then
						newhaven.leave(own, towns.TARGUNA)
					end
				end,
			},
			no = "You want to stay here for a little longer? All right, return if you are ready for a passage.",
		},
		{ "name", text = "My full name is Anna Maria Mauricia, but you may call me just Anna." },
		{ "job", text = "I'm offering a ferry service to the island {Targuna}." },
		{ "mainland", also = { "continent" }, text = "You chose a peaceful world. Not much danger from other adventurers. Just beware the monsters. Ask me for a {passage} if you're interested." },
		{ "island", also = { "newhaven" }, text = "Back when the mines were still full of ores, our island used to be a much busier place. Workers, suppliers and travelers from all over Tibia began visiting our small village." },
		{ "avriel", text = "Avriel runs a small shop here in the village. You can buy useful things there, but you can also sell things you no longer need. You will find his shop right south of the ferry house." },
		{ "flavius", text = "He runs the small bank in this village. You can find him over there in the house." },
		{ "gustavo", text = "He is a capable fighter and keeps our village safe from the Muglex Clan goblins." },
		{ "rosina", text = "Rosina lives on a small island west of here. She has a small guesthouse where travelers can stay for a few nights." },
		{ "viola", text = "Viola is a good friend of mine, she knows a thing or two about magic and literature. I heard she's missing a book, maybe you could help her out." },
		{ "tim", text = "He is a friend of our guard Gustavo but he lives in the capital Thais." },
		{ "ben", text = "Hmm, no one in the village has that name. Oh wait... Gustavo mentioned it once." },
		{ "targuna", text = "This small island is highly recommendable for inexperienced and first-time adventurers. It's not far from the city Thais, too. I can take you there if you like. Ask me for a {passage} if you're interested." },
		{
			"thais",
			text = {
				"Thais is actually the oldest city in Tibia. But be careful on those streets, there are bandits everywhere. ...",
				"It might be better if I take you to {Targuna}. Ask me for a {passage} if you're interested.",
			},
		},
	},
})
