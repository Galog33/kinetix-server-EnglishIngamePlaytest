local merlay = include("quests/merlay")

npc("Fyodor", {
	outfit = { look = 132, head = 40, body = 114, legs = 60, feet = 78, addons = 1 },
	shop = {
		{ "blank parchment", buy = 8 },
		{ "document", id = 2818, buy = 12 },
		{ "inkwell", id = 3509, buy = 10, sell = 8 },
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "letter", id = 3505, buy = 5, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
		{ "parcel", id = 3503, buy = 15 },
		{ "parcel", id = 3503, buy = 10, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
		{ "parchment", id = 2814, buy = 8, sell = 5 },
		{ "scroll", id = 2815, buy = 8 },
	},
	answers = {
		merlay.letter("Fyodor", "letter", "A letter? Is it for me?", "I see. It will find its way, I promise."),
	},
})
