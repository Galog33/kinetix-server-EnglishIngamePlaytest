local robbery = include("bank_robbery")

local npcHandler = npc("Eva", {
	job = "banker",
	bank = true,
	outfit = { look = 136, head = 96, body = 98, legs = 95 },
	still = true,
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
	answers = {
		-- Dialogue keywords the NPC answers on the official server
		{ "name", text = "I am Eva." },
		{ "job", text = "I work in this bank. I can change money for you and help you with your bank account." },
	},
})

robbery.guard(npcHandler, "Carlin", {
	robbed = {
		"*Sob*... I'm still in shock. A man just came up to the counter and he... he... forced me to fork over all of the gold. I'm really sorry, but I can't serve you right now. ...",
		"The queen has been informed, but it won't be until tomorrow that she will compensate the losses. Maybe you can help find the robber? He ran off into the direction of the ghostlands.",
	},
	seen = "*Sob*... *sniff*... Ohhhh!! All that shiny glittering gold! Have you caught the bank robbers?",
	thanks = "Thank you so much! I feel much safer now knowing those robbers have been caught. Here's a little something for your effort. We can open the bank again!",
	open = "I can't believe it - the {bank} robber has actually been caught and the gold been returned. I'm so relieved. How may I serve you?",
})
