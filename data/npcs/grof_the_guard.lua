local interrogation = include("quests/interrogation")

local npcHandler = npc("Grof, The Guard", {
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

npcHandler:answers(interrogation.of("Grof", {
	{ "trouble", "I think it'll rain soon and I left some laundry out for drying." },
	{ "authorities", "Yes I'm pretty sure they have failed to send the laundry police to take care of it, you fool." },
}))
