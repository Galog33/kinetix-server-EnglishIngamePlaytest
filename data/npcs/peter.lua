local yalahar = include("quests/yalahar")

npc("Peter", {
	job = "sailor",
	outfit = { look = 131, head = 58, body = 43, legs = 38, feet = 76 },
	trades = false,
	messages = {
		farewell = "Goodbye citizen!",
		greet = "Hello. Unless you have official business here or want to pass the gate, please move on.",
	},
	answers = {
		yalahar.report("Peter", "A report? What do they think is happening here? <gives an angry and bitter report>."),
		-- Travel without the need to say "pass", remove or comment this two lines if you want to keep the rpg
		{ "factory", travel = Position(32859, 31302, 7) },
		{ "trade", travel = Position(32854, 31302, 7) },
		{ "alchemist quarter", text = "There it's even more smelly than in the factory quarter. Smells a bit like rotten eggs." },
		{ "arena quarter", text = "You don't look as if you would last one second there." },
		{ "augur", text = "One day I will walk into the office of my superior and announce my resignment. Probably not long from now." },
		{ "cemetery quarter", text = "Good idea. Go for a walk there. Preferably six feet down." },
		{ "factory quarter", text = "It's too noisy and smelly." },
		{ "foreign quarter", text = "Go there if you wanna get beaten up." },
		{ "job", also = { "official" }, text = "Sergeant first class of the Yalaharian Guard Force. But I don't care about ranks and titles." },
		{ "magician quarter", text = "I can't stand those arrogant fools." },
		{ "mission", text = "Leave me alone with your 'mission' unless you have precise orders from my superiors." },
		{ "name", text = "Peter." },
		{ "sunken quarter", text = "That quara brood should be extinguished." },
		{ "trade quarter", text = "The leader of their pack is the biggest criminal among them all." },
		{ "quarter", text = "Count them yourself." },
		{ "yalahar", text = "You're here. So what?" },
		{
			"pass",
			also = { "gate" },
			text = "Pass the gate? If it must be. Are you headed for the {factory} or the former {trade quarter}?",
		},
		{ "", text = "Listen, I don't get paid enough to chat with citizens. Move on." },
	},
})
