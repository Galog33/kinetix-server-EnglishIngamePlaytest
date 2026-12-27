npc("Archery Rook", {
	outfit = { look = 683, head = 97, legs = 96, feet = 114, addons = 3 },
	says = { "Come into my tavern and share some stories!" },
	shop = {
		{ "royal spear", buy = 100 },
	},
	messages = {
		greet = "Welcome to Archery's Rook shop.",
		farewell = "Please come back from time to time.",
		walkaway = "Please come back from time to time.",
	},
	answers = {
		{ "job", text = "I am the owner of this saloon. I call it Archery's Hut. I am also {selling} ammunitions." },
	},
})
