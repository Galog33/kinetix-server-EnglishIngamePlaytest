monster("Necromancer Servant", {
	health = 600, experience = 590, speed = 105,
	outfit = { look = 9 },
	corpse = 18174,
	pushes_creatures = false,

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	distance = 4, flees_below = 10,
	avoids = { "fire", "energy" },

	loot = {
		{ "incantation fragment" },
		{ "gold coin", chance = 74.23, count = 70 },
		{ "poison arrow", chance = 74.23, count = 5 },
		{ "book of necromantic rituals", chance = 74.23 },
		{ "necromantic robe", chance = 54.23 },
		{ "boots of haste", chance = 5 },
		{ "skull staff", chance = 4.8 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -5, energy = 20, earth = 100, fire = -5, drown = 100, holy = -5, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 5, 40 }, every = 1, chance = 10, range = 7, missile = "throwing knife" },
	},

	armor = 11, defense = 11, mitigation = 1.5,
	defenses = {
		{ heals = { 0, 70 }, chance = 25, effect = "blue magic" },
	},
})
