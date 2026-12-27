monster("Mooh'Tah Master", {
	health = 185, experience = 0, speed = 125,
	outfit = { look = 611 },
	corpse = 21091,

	avoids = { "fire", "energy", "poison" },

	says = { "Kirll Karrrl!", "Kaplar!" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ "energy beam", damage = { 0, 500 }, chance = 10, range = 1 },
		{ "berserk", damage = { 0, 100 }, chance = 10, range = 1 },
	},

	armor = 20, defense = 20,
})
