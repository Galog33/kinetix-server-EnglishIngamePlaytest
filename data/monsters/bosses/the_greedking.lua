-- ASSUMED(15.40): how it attacks, its speed, armor.
monster("The Greedking", {
	description = "The Greedking",
	health = 75000, experience = 100000, speed = 140,
	outfit = { look = 2001 },
	race = "undead",
	corpse = 55877,
	prey = false, reward_boss = true,

	boss = { number = 2871, rank = "archfoe" },

	resists = { physical = -12, energy = -18, earth = 15, fire = 15, ice = -18, death = -18 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "physical", damage = { 500, 1000 }, chance = 16, range = 7, radius = 2, effect = "explosion hit", missile = "large rock", aim = "target" },
		{ element = "death", damage = { 500, 950 }, chance = 14, length = 5, spread = 3, effect = "death area" },
		{ element = "energy", damage = { 450, 900 }, chance = 12, radius = 4, effect = "energy area" },
	},

	armor = 85, defense = 85, mitigation = 1.65,
})
