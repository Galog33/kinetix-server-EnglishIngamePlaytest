monster("Skeleton Warrior", {
	health = 65, experience = 45, speed = 77,
	outfit = { look = 298 },
	race = "undead",
	corpse = 5972,
	mana = 350, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 446, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Island of Destiny, Drefia, Ghostland and beneath Fenrock.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 43.5, count = 10 },
		{ 3115, chance = 50 }, -- bone
		{ 3264, chance = 1.5 }, -- sword
		{ "mace", chance = 2 },
		{ "white mushroom", chance = 24, count = 3 },
		{ "brown mushroom", chance = 1.7 },
		{ "pelvis bone", chance = 10.63 },
	},

	resists = { holy = -25, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "life drain", damage = { 7, 13 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 5, defense = 15, mitigation = 0.25,
})
