npc("Jakahr", {
	outfit = { look = 133, head = 95, body = 36, legs = 33, feet = 59 },
	shop = {
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "letter", id = 3505, buy = 5, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
		{ "parcel", id = 3503, buy = 15 },
		{ "parcel", id = 3503, buy = 10, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
	},
	messages = {
		greet = "Hello, mourned pilgrim. How may I help you |PLAYERNAME|?",
		farewell = "It was an honour to serve you, |PLAYERNAME|.",
		walkaway = "It was an honour to serve you.",
		trade = "Here. Don't forget that you need to buy a label too if you want to send a parcel. Always write the name of the {receiver} in the first line.",
	},
})
