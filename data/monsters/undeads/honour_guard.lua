monster("Honour Guard", {
	health = 85, experience = 55, speed = 77,
	outfit = { look = 298 },
	race = "undead",
	corpse = 4024,
	illusionable = true, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 712, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Desert north of Ankrahmun.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Horestis curse upon you!", "Vengeance!", "Thy punishment is at hand!", "For the pharao!" },

	loot = {
		{ "gold coin", chance = 50, count = 15 },
		{ "pelvis bone", chance = 8.7 },
		{ "brown mushroom", chance = 6.12, count = 2 },
		{ "mace", chance = 3.76 },
		{ "scarab coin", chance = 2.6 },
		{ 3307, chance = 1.64 }, -- scimitar
		{ "stone skin amulet", chance = 1.3 },
	},

	resists = { holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 40 } },
		{ element = "life drain", damage = { 5, 13 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 4, defense = 15, mitigation = 0.32,
})
