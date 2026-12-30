monster("Parrot", {
	health = 25, experience = 0, speed = 160,
	outfit = { look = 217 },
	corpse = 6056,
	pushes_items = false, pushable = true, mana = 250, summonable = true, convinceable = true, illusionable = true, hostile = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 217, class = "bird", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "In the jungle of Tiquanda, Liberty Bay, the Shattered Isles, and as a house pet in Meriana.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	says = {
		"You advanshed, you advanshed!",
		"Neeewbiiieee!",
		"Screeech!",
		"Hunterrr ish PK!",
		"Hope you die and loooosh it!",
		"You powerrrrrrabuserrrrr!",
		"You are corrrrupt! Corrrrupt!",
		"Tarrrrp?",
		"Blesshhh my stake! Screeech!",
		"Leeave orrr hunted!!",
		"Shhtop whining! Rraaah!",
		"I'm heeerrre! Screeeech!",
	},
	shouts = { "BR? PL? SWE?" },

	attacks = {
		{ "melee", damage = { 0, 5 } },
	},

	armor = 2, defense = 5, mitigation = 0.24,
})
