local errands = include("quests/errands")

local npcHandler = npc("Tefrit", {
	job = "trader",
	outfit = { look = 1199, head = 114, body = 74, legs = 10, feet = 79, addons = 1 },
	messages = {
		greet = "Greetings. How can I help you?",
		walkaway = "Well, bye then.",
	},
})

npcHandler:answers(errands.fetch({
	quest = "U12_20.KilmareshQuest.Eighth.Tefrit",
	offers = "Are you here for the ritual of Kallimae? I am still missing some ingredients. Would you gather them for me?",
	begins = "Thank you. Everything I need is on this list.",
	gives = { { 31716, 1 } },
	asks = "Do you have everything from my list with you?",
	wants = {
		{ 10272, 5 }, -- crab pincers
		{ 31329, 20 }, -- honey palm bark
		{ 31339, 25 }, -- spiderweb cloud shreds
		{ 31330, 15 }, -- wild desert rose
	},
	thanks = "You found it all! My part of the ritual can begin.",
	missing = "That is not everything I wrote down. Please have another look at the list.",
}))
