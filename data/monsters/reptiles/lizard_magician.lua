-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Lizard Magician", {
	health = 62, experience = 75, speed = 80,
	outfit = { look = 1928, head = 117, body = 4, legs = 20, feet = 57 },
	corpse = 53082,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2782, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Hidden Lizard Temple and east Trapwood.",
	},

	distance = 4, avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, chance = 64.83, count = 14 }, -- gold coin
		{ "mana potion", chance = 31.55 },
		{ "cape", chance = 8.54 },
		{ "lizard tail", chance = 4.23 },
		{ "lizard leather", chance = 1.23 },
		{ "lizard scale", chance = 1.16 },
		{ "charmer's tiara", chance = 0.97 },
	},

	resists = { physical = -10, energy = 5, earth = 20, fire = -5, ice = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 8 } },
		{ element = "physical", damage = { 0, 20 }, chance = 20, range = 7, missile = "small stone" },
		{ element = "earth", damage = { 4, 15 }, chance = 20, range = 7, effect = "poison hit", missile = "poison" },
	},

	armor = 1, defense = 5, mitigation = 0.16,
})
