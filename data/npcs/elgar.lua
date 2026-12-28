npc("Elgar", {
	job = "banker",
	bank = true,
	outfit = { look = 160, head = 77, body = 113, legs = 116, feet = 95 },
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	shop = {
		{ "label", buy = 1 },
		{ "letter", buy = 8 },
		{ "parcel", id = 3503, buy = 15 },
	},
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})
