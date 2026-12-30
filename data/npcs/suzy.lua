local robbery = include("bank_robbery")

local npcHandler = npc("Suzy", {
	job = "banker",
	bank = true,
	outfit = { look = 136, head = 78, body = 10, legs = 115, feet = 95 },
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})

robbery.guard(npcHandler, "Thais", {
	robbed = "HELP! We have been robbed! I can't give you any gold until the robber has been brought to justice or we have received a compensation from the king. I think the robbers ran towards the Ancient Temple.",
	seen = "I'm sorry, but we have been robb- hey, what's that bag? Have you hunted down the bank robbers?",
	thanks = "Hey, awesome. Good job. Here's some gold for all your work. Thanks to you we can open the bank again.",
	open = "The filthy bank robber has been brought to justice and almost all gold has been returned. We are back in business!",
})
