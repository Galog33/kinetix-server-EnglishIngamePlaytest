-- ASSUMED(15.40): how often each attack comes, its health, speed, armor, like the Instable Breach Brood.
monster("Burster", {
	description = "Burster",
	health = 10000, experience = 10000, speed = 135,
	outfit = { look = 878 },
	race = "venom",
	corpse = 23392,
	prey = false,

	boss = { number = 1278, rank = "nemesis" },

	loot = {
		{ "spark sphere", chance = 90 }, -- ASSUMED(15.40): the chance
		{ "platinum coin", chance = 86, count = 10 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = 44 }, -- ASSUMED(15.40): the chance
		{ "great spirit potion", chance = 26 }, -- ASSUMED(15.40): the chance
		{ "energy bar", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "energy drink", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "crystallized anger", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "curious matter", chance = 11 }, -- ASSUMED(15.40): the chance
		{ "great health potion", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "plasma pearls", chance = 9.6 }, -- ASSUMED(15.40): the chance
		{ 23543, chance = 8.3 }, -- collar of green plasma. ASSUMED(15.40): the chance
		{ "blue crystal splinter", chance = 7.7 }, -- ASSUMED(15.40): the chance
		{ 23544, chance = 6.6 }, -- collar of red plasma. ASSUMED(15.40): the chance
		{ "green crystal shard", chance = 6.4 }, -- ASSUMED(15.40): the chance
		{ "blue crystal shard", chance = 6.3 }, -- ASSUMED(15.40): the chance
		{ "cyan crystal fragment", chance = 6 }, -- ASSUMED(15.40): the chance
		{ 23542, chance = 5.2 }, -- collar of blue plasma. ASSUMED(15.40): the chance
		{ 23533, chance = 5 }, -- ring of red plasma. ASSUMED(15.40): the chance
		{ 23529, chance = 3.5 }, -- ring of blue plasma. ASSUMED(15.40): the chance
		{ 23531, chance = 3.5 }, -- ring of green plasma. ASSUMED(15.40): the chance
		{ "lightning legs", chance = 1.7 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 100, earth = -15, fire = 40, ice = 30, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ element = "energy", damage = { 0, 300 }, chance = 18, length = 7, effect = "energy area" },
	},

	armor = 43, defense = 43, mitigation = 2.09,
})
