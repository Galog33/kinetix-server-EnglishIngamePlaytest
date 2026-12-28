local interrogation = include("quests/interrogation")

local npcHandler = npc("Kulag, The Guard", {
	outfit = { look = 131, body = 19, legs = 19, feet = 19 },
	messages = {
		greet = "LONG LIVE THE KING!",
		farewell = "LONG LIVE THE KING!",
		walkaway = "LONG LIVE THE KING!",
	},
	answers = {
		{ "job", text = "It's my duty to protect the city." },
	},
})

npcHandler:answers(interrogation.of("Kulag", {
	{ "trouble", "You adventurers become more and more of a pest." },
	{ "authorities", "They should throw you all into jail instead of giving you all those quests and rewards an honest watchman can only dream about." },
}))
