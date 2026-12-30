local robbery = include("bank_robbery")

local npcHandler = npc("Naji", {
	job = "banker",
	bank = true,
	outfit = { look = 129, head = 57, body = 113, legs = 95, feet = 113 },
	says = { "It's a wise idea to store your money in your bank account." },
	messages = {
		greet = "Welcome to the Tibian bank, |PLAYERNAME|! What can I do for you?",
		farewell = "Good bye.",
		walkaway = "Good bye.",
	},
})

robbery.guard(npcHandler, "Thais", {
	robbed = "HELP! We have been robbed! I can't give you any gold until the robber has been brought to justice or we have received a compensation from the king. I think the robbers ran towards the Ancient Temple.",
	seen = "I'm sorry, but we have been robb- hey, what's that bag? Have you hunted down the bank robbers?",
	thanks = "Hey, awesome. Good job. Here's some gold for all your work. Thanks to you we can open the bank again.",
	open = "The filthy bank robber has been brought to justice and almost all gold has been returned. We are back in business!",
})
