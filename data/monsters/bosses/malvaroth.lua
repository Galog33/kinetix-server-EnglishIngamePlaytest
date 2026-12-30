-- ASSUMED(15.40): how it attacks, its speed, armor, like the Brinebrute Inferniarch.
monster("Malvaroth", {
	description = "Malvaroth",
	health = 40000, experience = 28000, speed = 160,
	outfit = { look = 1794, addons = 1 },
	race = "fire",
	corpse = 49998,
	prey = false,

	boss = { number = 2607, rank = "bane" },

	says = {
		"Tar ... Zhun ...!",
	},

	loot = {
		{ "crystal coin", chance = 47 }, -- ASSUMED(15.40): the chance
		{ "great spirit potion", chance = 26 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "brown crystal splinter", chance = 9.7 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8, count = { 2, 2 } }, -- ASSUMED(15.40): the chance
		{ "blue crystal splinter", chance = 7.7 }, -- ASSUMED(15.40): the chance
		{ "green crystal splinter", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "green crystal shard", chance = 6.4 }, -- ASSUMED(15.40): the chance
		{ "blue crystal shard", chance = 6.3 }, -- ASSUMED(15.40): the chance
		{ "violet crystal shard", chance = 5.9 }, -- ASSUMED(15.40): the chance
		{ "demon shield", chance = 4.2 }, -- ASSUMED(15.40): the chance
		{ "might ring", chance = 1.3 }, -- ASSUMED(15.40): the chance
		{ 49893, chance = 1 }, -- skin of malvaroth. ASSUMED(15.40): the chance
		{ "crusader helmet", chance = 0.74 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 0.73 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 20, energy = 15, earth = -10, ice = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 568, 656 } },
	},

	armor = 80, defense = 80, mitigation = 3.92,
	defenses = {
		{ heals = { 100, 150 }, chance = 5, effect = "blue magic" },
	},
})
