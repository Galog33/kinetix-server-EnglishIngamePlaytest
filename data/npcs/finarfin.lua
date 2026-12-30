local robbery = include("bank_robbery")

local npcHandler = npc("Finarfin", {
	job = "banker",
	bank = true,
	outfit = { look = 63 },
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})

robbery.guard(npcHandler, "Ab'Dendriel", {
	robbed = "HELP! We have been robbed! A whole bunch of no-good dwarves stormed the bank and took all of our gold. I fear they hauled it into the Kazordoon mines. I can't serve you until we have gold again.",
	seen = "I'm sorry, but we still can't... wait. What's that big bag over your shoulder? Have you caught the bank robbers?",
	thanks = "Thank you! Maybe you humans aren't all too bad. Here's a little something for your effort. We can open the bank again!",
	open = "Those dwarven scumbags have been caught and the gold from the bank robbery was returned. I can fulfil your {bank} business as usual.",
})
