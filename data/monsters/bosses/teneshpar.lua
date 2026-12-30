-- ASSUMED(15.40): how often each attack comes, its armor, like the Chikhaton.
monster("Teneshpar", {
	description = "Teneshpar",
	health = 15000, experience = 20000, speed = 170,
	outfit = { look = 360 },
	corpse = 11319,
	prey = false,

	boss = { number = 649, rank = "nemesis" },

	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "talon", chance = 5.8 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 100, energy = -10, earth = 20, fire = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ element = "ice", damage = { 0, 300 }, chance = 18, range = 7, radius = 3, effect = "ice area", missile = "ice", aim = "target" },
		{ element = "death", damage = { 0, 400 }, chance = 15, range = 7, effect = "death area", missile = "sudden death" },
		{ drunk = 6, chance = 12, range = 7, effect = "white sound" },
		{ over_time = { condition = "drowning", total = 900, every = 4 }, chance = 10, range = 7, effect = "bubbles" },
	},

	armor = 35, defense = 35,
	defenses = {
		{ heals = { 350, 450 }, chance = 15, effect = "blue magic" },
		{ invisible = 5, chance = 10, effect = "blue magic" },
	},
})
