monster("Quara Plunderer", {
	health = 13500, experience = 10800, speed = 205,
	outfit = { look = 1758 },
	race = "undead",
	corpse = 48389,

	bestiary = {
		number = 2542, class = "aquatic", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Podzilla Bottom, Podzilla Underwater",
	},

	retarget = { every = 2, chance = 10 },
	prefers = { nearest = 100 },

	says = { "Tssssh!!!", "BLUP! BLUP!", "Burp!" },

	loot = {
		{ "platinum coin", chance = 10, count = 25 },
		{ "Amber Souvenir", chance = 7.04 },
		{ "Resinous Fish Fin", chance = 6.46 },
		{ 3039, chance = 4.94 }, -- red gem
		{ 3041, chance = 4.9 }, -- blue gem
		{ "Haunted Blade", chance = 1.33 },
		{ "quara eye", chance = 0.985 },
		{ "spellbook of mind control", chance = 0.889 },
		{ "demon shield", chance = 0.572 },
		{ "demonrage sword", chance = 0.318 },
		{ "preserved purple seed", chance = 0.0635 },
	},

	resists = { physical = -5, energy = -10, earth = -10, fire = 20, ice = 100, holy = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 350, 500 } },
		{ element = "ice", damage = { 800, 1100 }, chance = 25, range = 7, radius = 4, effect = "ice area", missile = "ice" },
		{ "quaracrossdeath", damage = { 1100, 1700 }, chance = 20 },
		{ "quarasmokedeath", damage = { 850, 1150 }, chance = 20 },
	},

	armor = 90, defense = 95, mitigation = 3.92,
})
