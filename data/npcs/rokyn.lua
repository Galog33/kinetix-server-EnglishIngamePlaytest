local robbery = include("bank_robbery")

local npcHandler = npc("Rokyn", {
	job = "banker",
	bank = true,
	outfit = { look = 160, head = 58, body = 87, legs = 57, feet = 114 },
	says = { "Don't forget to deposit your money here in the Global Bank before you head out for adventure." },
	messages = {
		greet = "Yes? What may I do for you, |PLAYERNAME|? Bank business, perhaps?",
		farewell = "Have a nice day.",
		walkaway = "Have a nice day.",
	},
})

robbery.guard(npcHandler, "Venore", {
	robbed = {
		"Those Shadowthorn elves have gone too far this time! A whole crowd of them stormed the bank, and even though I fought them back the best I could, I was outnumbered by dozens. ...",
		"I fear the gold is gone, kid. The merchants here will help us pay the debts, but not before tomorrow. Unless someone finds and kills those elves I can't do anything for you.",
	},
	seen = "Those Shadowthorn elves have - wait a minute. Is that the missing gold?",
	thanks = "Thank you! Maybe you humans aren't all too bad. Here's a little something for your effort. We can open the bank again!",
	open = "Ha, those lousy elves got what they deserved. All the robbed money has been returned to the bank. What can I do for you?",
})
