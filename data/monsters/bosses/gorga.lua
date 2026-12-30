-- ASSUMED(15.40): how it attacks, its speed, armor, like the Medusa.
monster("Gorga", {
	description = "Gorga",
	health = 15000, experience = 13000, speed = 125,
	outfit = { look = 330 },
	corpse = 9607,
	prey = false,

	boss = { number = 2561, rank = "bane" },

	avoids = { "fire", "energy" },

	loot = {
		{ "strand of medusa hair" }, -- ASSUMED(15.40): the chance
		{ "platinum coin", chance = 86, count = 6 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15, count = 2 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small emerald", chance = 8.3, count = 4 }, -- ASSUMED(15.40): the chance
		{ "slightly rusted armor", chance = 6.3 }, -- ASSUMED(15.40): the chance
		{ "terra amulet", chance = 3.2 }, -- ASSUMED(15.40): the chance
		{ "knight armor", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "sacred tree amulet", chance = 2.6 }, -- ASSUMED(15.40): the chance
		{ "medusa shield", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "titan axe", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "terra mantle", chance = 0.91 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -5, earth = 100, fire = -5, ice = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 728 }, over_time = { condition = "poison", total = 840, every = 4 } },
		{ element = "life drain", damage = { 33, 566 }, chance = 20, range = 7, effect = "biting plant", missile = "earth" },
		{ element = "earth", damage = { 404, 809 }, chance = 15, length = 8, effect = "biting plant" },
		{ hastens = { by = 0, lasts = 10 }, chance = 25, radius = 7, effect = "poff", aim = "target" },
		{ becomes = { monster = "clay guardian", lasts = 3 }, chance = 1, range = 7, aim = "target" },
	},

	armor = 42, defense = 42, mitigation = 2.76,
	defenses = {
		{ heals = { 150, 300 }, chance = 25, effect = "blue magic" },
	},
})
