npc("Zethra", {
	outfit = { look = 471, head = 79, body = 45, legs = 12, feet = 94 },
	says = { "Come over here if you have to resupply!" },
	shop = {
		{ "backpack", buy = 10 },
		{ "bag", id = 2853, buy = 4 },
		{ "fishing rod", buy = 150, sell = 30 },
		{ "rope", buy = 50, sell = 8 },
		{ "scroll", id = 2815, buy = 5 },
		{ "scythe", buy = 12 },
		{ "shovel", buy = 10, sell = 2 },
		{ "torch", buy = 2 },
		{ "worm", buy = 1 },
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "equipment", text = "I sell equipment for your adventure! Just ask me for a trade to see my wares." },
		{ "magic", text = "This is not on sale here." },
		{ "name", text = "I am Zethra the wormbane." },
		{ "job", text = "I am selling equipment of all kinds. Do you need anything?" },
	},
})
