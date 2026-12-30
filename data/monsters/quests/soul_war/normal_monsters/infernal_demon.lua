monster("Infernal Demon", {
	health = 32000, experience = 17430, speed = 200,
	outfit = { look = 1313 },
	corpse = 33901,
	pushes_creatures = false,

	bestiary = {
		number = 1938, class = "demon", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Claustrophobic Inferno.",
	},

	retarget = false,
	avoids = { "energy" },

	says = { "The smell of fear follows you.", "Your soul will burn." },

	loot = {
		{ "crystal coin", chance = 64 },
		{ "gold ingot", chance = 18.86 },
		{ "ultimate health potion", chance = 17.8, count = 5 },
		{ "red crystal fragment", chance = 7.43 },
		{ "small diamond", chance = 6.71 },
		{ "blue crystal shard", chance = 5.71 },
		{ "cyan crystal fragment", chance = 5.55 },
		{ "onyx chip", chance = 2.86 },
		{ "blue gem", chance = 2.38 },
		{ "magma boots", chance = 2.29 },
		{ "green crystal fragment", chance = 2.25 },
		{ "magma amulet", chance = 1.77 },
		{ "mercenary sword", chance = 1.55 },
		{ "giant sword", chance = 1.47 },
		{ "war axe", chance = 1.27 },
		{ "stone skin amulet", chance = 0.57 },
		{ "bag you desire", chance = 0.012 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 30, fire = 40, ice = -20, holy = -25, death = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1450 } },
		{ element = "fire", damage = { 1150, 1400 }, chance = 15, range = 7, effect = "fire area", missile = "fire" },
		{ element = "fire", damage = { 800, 1250 }, chance = 10, length = 8, effect = "explosion hit" },
		{ element = "death", damage = { 1000, 1350 }, chance = 20, radius = 4, effect = "death area" },
		{ "death chain", damage = { 1100, 1380 }, chance = 20 },
	},

	armor = 120, defense = 120, mitigation = 5.36,
})
