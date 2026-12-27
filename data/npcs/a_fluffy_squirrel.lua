npc("A Fluffy Squirrel", {
	outfit = { look = 274 },
	still = true,
	says = { "Chchch" },
	shop = {
		{ "acorn", sell = 10 },
		{ "walnut", sell = 80 },
	},
	messages = {
		greet = "Chhchh?",
		farewell = "Chh...",
		walkaway = "Chh...",
		trade = "Chchch. Chh! <you're not sure, but it seems that squirrel wants to trade your valuable acorns for useless stones that it found and considered uneatable>",
	},
	answers = {
		{ "acorn", text = "Chh? Chhh?? <though you don't understand squirrelish, that one seems really excited>" },
		-- Dialogue keywords the NPC answers on the official server
		{ "chchch", text = "Chhhhhhhhhhh!" },
	},
})
