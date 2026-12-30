monster("Vampire Pig", {
	health = 305, experience = 165, speed = 55,
	outfit = { look = 60 },
	corpse = 6000,
	pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 558, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Isle of Evil on the surface.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 30,
	avoids = { "fire", "energy", "poison" },

	says = { "Oink", "Oink oink" },

	loot = {
		{ "gold coin", chance = 90, count = 40 },
		{ "stone skin amulet", chance = 0.499 },
	},

	resists = { ["life drain"] = 100, drown = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "life drain", damage = { 15, 25 }, chance = 30, radius = 4, effect = "bats", aim = "target" },
		{ element = "life drain", damage = { 35, 55 }, chance = 10, range = 3 },
	},

	armor = 20, defense = 35, mitigation = 0.97,
	defenses = {
		{ becomes = { monster = "mutated bat", lasts = 1.5 }, chance = 20, effect = "blue magic" },
	},
})
