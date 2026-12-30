npc("Ray", {
	outfit = { look = 128, head = 19, body = 115, legs = 126, feet = 58 },
	shop = {
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "letter", id = 3505, buy = 5, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
		{ "parcel", id = 3503, buy = 15 },
		{ "parcel", id = 3503, buy = 10, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
	},
})
