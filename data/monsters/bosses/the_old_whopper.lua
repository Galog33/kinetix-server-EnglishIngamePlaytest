-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Cyclops Smith.
monster("The Old Whopper", {
	description = "The Old Whopper",
	health = 785, experience = 750, speed = 102,
	outfit = { look = 277 },
	corpse = 656,
	prey = false,

	boss = { number = 422, rank = "nemesis" },

	says = {
		"Han oydar hot auden oydar",
		"Other humy, other taste",
		"Cyclops methron!",
		"Gnothi se authon!",
	},

	loot = {
		{ "gold coin", chance = 80, count = 106 }, -- ASSUMED(15.40): the chance
		{ 3582, chance = 27 }, -- ham. ASSUMED(15.40): the chance
		{ "meat", chance = 25 }, -- ASSUMED(15.40): the chance
		{ "plate shield", chance = 8.7 }, -- ASSUMED(15.40): the chance
		{ "cyclops toe", chance = 4.9 }, -- ASSUMED(15.40): the chance
		{ "spiked squelcher", chance = 1 }, -- ASSUMED(15.40): the chance
		{ 7398, chance = 0.1 }, -- cyclops trophy. ASSUMED(15.40): the chance
	},

	resists = { energy = 20, earth = -10, fire = 10, holy = 20, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 175 } },
		{ drunk = 15, chance = 18, length = 3, spread = 3, effect = "white sound" },
	},

	armor = 29, defense = 29, mitigation = 1.52,
})
