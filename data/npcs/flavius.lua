-- ASSUMED(15.40): his outfit.
npc("Flavius", {
	job = "banker",
	-- Nobody there sends money to others, or gets any (tibia.com, manual).
	bank = { transfers = false, guilds = false },
	outfit = { look = 132, head = 95, body = 97, legs = 114, feet = 115 },
	still = true,
	messages = {
		greet = "Welcome to the Tibian bank, young adventurer! Deposit your gold or withdraw your money from your bank account. Remember to deposit all of your gold before you leave here. I can also explain the functions of your bank account to you.",
		farewell = "Goodbye.",
		walkaway = "Goodbye.",
	},
	answers = {
		{ "name", text = "My name is Flavius, how may I assist you today?" },
		{ "job", text = "I`m the banker here in Newhaven. It's my job to manage your bank account and change currencies. Though I may also help with questions you might have." },
		{ "mission", also = { "quest" }, text = "I'm just a banker, ask around maybe someone else could need your help." },
		{ "flavius", text = "Mhm?" },
		{ "anna", text = "She often travels to the mainland for supplies. I bet she can help you once you've reached level 8. You can find her at the ferry house just west of here." },
		{ "avriel", text = "Avriel runs a small shop here in the village. You can buy useful things for your adventures, but also sell things you might not need any longer. You will find his shop in the south of the village." },
		{ "gustavo", text = "Ah, my good friend Gustavo, he's keeping us safe from the north part of this island. It can get pretty dangerous out there." },
		{ "viola", text = "She's a well-read woman who knows a thing or two about magic. Maybe she can teach you a few spells. She might also have a small task for you. I've heard she's missing one of her books." },
		{ "tim", text = "Isn't that the guard from Thais? I heard Gustavo talking about their ongoing friendship despite being apart." },
		{ "thais", text = "Thais is our beautiful capital, ruled by our beloved king Tibianus III." },
		{ "newhaven", text = "I heard the name refers to older times, where the economy was thriving much more than it does today." },
		{ "island", text = "If you enjoy the life outside of busy cities, you've come to the right place." },
		{ "king", also = { "tibianus" }, text = "Our dearest King Tibianus, maybe someday I will be able to meet his highness. He resides at his castle in Thais." },
		{ "mines", text = "Ever since the mining industry left our beautiful village, the mines have been haunted. I'd rather stay away from any kind of danger. But I heard Viola could need your help, adventurer." },
		{ "time", text = "It is exactly |TIME|." },
	},
})
