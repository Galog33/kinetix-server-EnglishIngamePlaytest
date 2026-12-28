local errands = include("quests/errands")

local npcHandler = npc("Shimun", {
	job = "trader",
	outfit = { look = 1199, head = 114, body = 74, legs = 10, feet = 79, addons = 1 },
	messages = {
		greet = "Greetings. How can I help you?",
		walkaway = "Well, bye then.",
	},
})

npcHandler:answers(errands.fetch({
	quest = "U12_20.KilmareshQuest.Eighth.Shimun",
	offers = "Are you here for the ritual of Kallimae? I am still missing some ingredients. Would you gather them for me?",
	begins = "Very good. This is the list. The books beneath the library bleed ink, by the way.",
	gives = { { 31714, 1 } },
	asks = "Do you have everything from my list with you?",
	wants = {
		{ 31340, 1 }, -- lizard heart
		{ 31336, 12 }, -- snake maw
		{ 2874, 5, FLUID_INK },
	},
	thanks = "Excellent, that is all of it. My part of the ritual can begin.",
	missing = "That is not everything I wrote down. Please have another look at the list.",
}))
