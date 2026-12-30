npc("Kaya", {
	job = "banker",
	bank = true,
	outfit = { look = 140, head = 79, body = 53, legs = 53 },
	shop = {
		{ "label", id = 3507, buy = 1 },
		{ "letter", id = 3505, buy = 8 },
		{ "letter", id = 3505, buy = 5, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
		{ "parcel", id = 3503, buy = 15 },
		{ "parcel", id = 3503, buy = 10, needs = { Storage.Quest.U7_24.ThePostmanMissions.Rank, 3 } },
	},
	says = { "Don't forget to deposit your money here in the Tibian Bank before you head out for adventure." },
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})
