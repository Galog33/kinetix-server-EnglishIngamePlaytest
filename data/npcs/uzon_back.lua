-- Travel
local TheNewFrontier = Storage.Quest.U8_54.TheNewFrontier

npc("Uzon Back", {
	name = "Uzon",
	job = "sailor",
	outfit = { look = 130, head = 95, body = 4, legs = 17, feet = 95 },
	says = { "Feel the wind in your hair during one of my carpet rides!" },
	messages = {
		greet = "Daraman's blessings, traveller |PLAYERNAME|.",
		farewell = "Daraman's blessings",
		walkaway = "Daraman's blessings",
	},
	answers = {
		{
			"passage",
			text = "Can we finally leave this cursed place?",
			cost = 60,
			discount = "postman",
			yes = { text = "Hold on!", travel = Position(32535, 31837, 4) },
			no = "You shouldn't miss the experience.",
		},
		{ "name", text = "I am known as Uzon Ibn Kalith." },
		{ "fly", text = "I transport travellers to the continent of Darama for a small fee. So many want to see the wonders of the desert and learn the secrets of Darama." },
		{ "new", text = "I heard too many news to recall them all." },
		{ "rumors", text = "I heard too many news to recall them all." },
		{ "time", text = "It's 3:42 pm right now. The next flight is scheduled soon." },
	},
})
