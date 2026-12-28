local interrogation = include("quests/interrogation")

local npcHandler = npc("Tim, The Guard", {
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

npcHandler:answers(interrogation.of("Tim", {
	{ "trouble", "Ah, well. Just this morning my new toothbrush fell into the toilet." },
	{ "authorities", "What do you mean? Of course they will immediately send someone with extra long and thin arms to retrieve it!" },
	{ "avoided", "Your humour might let end you up beaten in some dark alley, you know? No, I don't think someone could have prevented that accident!" },
	{ "gods would allow", {
		"It's not a drama!! I think there is just no god who's responsible for toothbrush safety, that's all ...",
		"And even IF through some miracle the stupid toothbrush had jumped out of the toilet into my hand, I honestly doubt I would ever use it again.",
	} },
}))
