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
		{ 3115, chance = 50 }, -- bone
		{ "gold coin", chance = 43.5, count = 10 },
		{ "white mushroom", chance = 24 },
		{ "pelvis bone", chance = 10.63 },
		{ "mace", chance = 2 },
		{ "brown mushroom", chance = 1.7 },
		{ 3264, chance = 1.5 }, -- sword
	},

	resists = { holy = -25, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "life drain", damage = { 7, 13 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 5, defense = 15, mitigation = 0.4,
})
