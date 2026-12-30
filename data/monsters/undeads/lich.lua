monster("Lich", {
	health = 880, experience = 900, speed = 105,
	outfit = { look = 99 },
	race = "undead",
	corpse = 6028,

	bestiary = {
		number = 99, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Ankrahmun Library Tomb, Ancient Ruins Tomb, Oasis Tomb, Mountain Tomb, Drefia, Kharos, Pits of Inferno, Lich Hell in Ramoa, Cemetery Quarter in Yalahar, underground of Fenrock (on the way to Beregar). Can also be seen during an undead raid in Darashia or Carlin.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 80,
	avoids = { "fire" },

	says = {
		"Doomed be the living!",
		"Death awaits all!",
		"Thy living flesh offends me!",
		"Death and Decay!",
		"You will endure agony beyond thy death!",
		"Pain sweet pain!",
		"Come to me my children!",
	},

	loot = {
		{ "gold coin", count = 139 },
		{ "platinum coin", chance = 19.72 },
		{ 3059, chance = 10 }, -- spellbook
		{ "strong mana potion", chance = 7.5 },
		{ "black pearl", chance = 5.96, count = 3 },
		{ "white pearl", chance = 5 },
		{ "small topaz", chance = 2.43, count = 3 },
		{ "ancient shield", chance = 2.422 },
		{ "small emerald", chance = 2.23, count = 3 },
		{ 3098, chance = 1.54 }, -- ring of healing
		{ "strange helmet", chance = 0.74 },
		{ "yellow gem", chance = 0.69 },
		{ "platinum amulet", chance = 0.45 },
		{ "mind stone", chance = 0.35 },
		{ "castle shield", chance = 0.35 },
		{ "skull staff", chance = 0.271 },
		{ "lightning boots", chance = 0.2 },
		{ "blue robe", chance = 0.15 },
		{ "stone skin amulet", chance = 0.106 },
		{ "maxilla maximus", chance = 0.1 },
	},

	resists = { energy = 80, earth = 100, ["life drain"] = 100, holy = -20, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 75 } },
		{ element = "life drain", damage = { 140, 190 }, chance = 10, length = 7, effect = "red magic" }, -- poison
		{ over_time = { condition = "poison", total = { 300, 400 }, every = 2 }, chance = 10, length = 7, effect = "poison hit" },
		{ element = "life drain", damage = { 200, 245 }, chance = 10, range = 1, effect = "red magic" },
		{ slows = { by = 0.3, lasts = 30 }, chance = 15, range = 7, effect = "red magic" },
		{ element = "life drain", damage = { 130, 195 }, chance = 10, radius = 3, effect = "red magic" },
	},

	armor = 50, defense = 25, mitigation = 2.54,
	defenses = {
		{ heals = { 80, 100 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Bonebeast", chance = 10 },
	},
})
