local errands = include("quests/errands")

local npcHandler = npc("Tefrit", {
	job = "trader",
	outfit = { look = 1199, head = 114, body = 74, legs = 10, feet = 79, addons = 1 },
	shop = {
		{ "basket", id = 2855, buy = 6 },
		{ "bottle", buy = 3 },
		{ "bucket", id = 2873, buy = 4 },
		{ "candelabrum", buy = 8 },
		{ "candlestick", buy = 2 },
		{ "closed trap", id = 3481, buy = 280, sell = 75 },
		{ "crowbar", buy = 260, sell = 50 },
		{ "crusher", buy = 500 },
		{ "fishing rod", buy = 150, sell = 40 },
		{ "hand auger", buy = 25 },
		{ "machete", buy = 35, sell = 6 },
		{ "net", id = 31489, buy = 50 },
		{ "pick", id = 3456, buy = 50, sell = 15 },
		{ "present", id = 2856, buy = 10 },
		{ "rope", id = 3003, buy = 50, sell = 15 },
		{ "scythe", buy = 50, sell = 10 },
		{ "shovel", id = 3457, buy = 50, sell = 8 },
		{ "torch", id = 2920, buy = 2 },
		{ "watch", buy = 20, sell = 6 },
		{ "wooden hammer", sell = 15 },
		{ "worm", buy = 1 },
	},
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
