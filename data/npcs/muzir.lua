npc("Muzir", {
	job = "banker",
	bank = true,
	outfit = { look = 146, head = 95, body = 4, legs = 11, feet = 76 },
	still = true,
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})
