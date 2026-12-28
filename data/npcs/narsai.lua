local errands = include("quests/errands")

local npcHandler = npc("Narsai", {
	job = "trader",
	outfit = { look = 1199, head = 114, body = 74, legs = 10, feet = 79, addons = 1 },
	messages = {
		greet = "Greetings. How can I help you?",
		walkaway = "Well, bye then.",
	},
})

npcHandler:answers(errands.fetch({
	quest = "U12_20.KilmareshQuest.Eighth.Narsai",
	offers = "Are you here for the ritual of Kallimae? I am still missing some ingredients. Would you gather them for me?",
	begins = "How kind of you! I wrote everything down. Here, take this list.",
	gives = { { 31717, 1 } },
	asks = "Do you have everything from my list with you?",
	wants = {
		{ 31335, 10 }, -- vial of cactus milk
		{ 10279, 2 }, -- piece of crocodile leather
		{ 31332, 5 }, -- glass full of honey
	},
	thanks = "Wonderful, nothing is missing. Now my part of the ritual can begin.",
	missing = "That is not everything I wrote down. Please have another look at the list.",
}))
