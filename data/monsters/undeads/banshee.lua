monster("Banshee", {
	health = 1000, experience = 900, speed = 110,
	outfit = { look = 78 },
	race = "undead",
	corpse = 6019,

	bestiary = {
		number = 78, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Single one under the White Flower Temple in Thais (respawn takes about 20-25 minutes), Banshee Quest area in Ghostlands (also accesible by Isle of the Kings), Demon Quest Room, Drefia, Ancient Ruins Tomb, Desert Dungeon (unreachable), Pits of Inferno in Tafariel's Throne room, Cemetery Quarter in Yalahar, Vengoth Castle, one in Robson Isle.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	flees_below = 500,
	avoids = { "energy" },

	says = {
		"Dance for me your dance of death!",
		"Let the music play!",
		"I will mourn your death!",
		"Are you ready to rock?",
		"Feel my gentle kiss of death.",
		"That's what I call easy listening!",
		"IIIIEEEeeeeeehhhHHHH!",
	},

	loot = {
		{ "candlestick", chance = 70 },
		{ "wedding ring", chance = 0.46 },
		{ 3007, chance = 0.06 }, -- crystal ring
		{ "silver brooch", chance = 1.25 },
		{ "white pearl", chance = 1.01 },
		{ "black pearl", chance = 2.03 },
		{ "gold coin", chance = 30, count = 80 },
		{ "silver amulet", chance = 8.7 },
		{ 3059, chance = 0.52 }, -- spellbook
		{ "life crystal", chance = 0.07 },
		{ "stone skin amulet", chance = 0.82 },
		{ 3098, chance = 0.73 }, -- ring of healing
		{ 2949, chance = 0.91 }, -- lyre
		{ "poison dagger", chance = 1.35 },
		{ "red robe", chance = 0.15 },
		{ "blue robe", chance = 0.7 },
		{ "simple dress", chance = 6.05 },
		{ "strong mana potion", chance = 0.68 },
		{ "terra mantle", chance = 0.34 },
		{ "petrified scream", chance = 4.15 },
		{ "hair of a banshee", chance = 4.81 },
		{ "sweet smelling bait", chance = 0.04 },
	},

	resists = { earth = 100, fire = 100, ["life drain"] = 100, drown = 100, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 3, every = 4 } },
		{ element = "life drain", damage = { 100, 200 }, chance = 15, radius = 4, effect = "red sound" },
		{ element = "death", damage = { 55, 350 }, chance = 5, range = 1, radius = 1, effect = "small clouds", aim = "target" },
		{ slows = { by = 0.3, lasts = 15 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 25, defense = 25, mitigation = 1.74,
	defenses = {
		{ heals = { 120, 190 }, chance = 15, effect = "blue magic" },
	},
})
