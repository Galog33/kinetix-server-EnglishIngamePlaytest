-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the The Flaming Orchid.
monster("The Winter Bloom", {
	description = "The Winter Bloom",
	health = 4750, experience = 9250, speed = 210,
	outfit = { look = 150, feet = 86, addons = 3 },
	corpse = 21987,
	prey = false,

	boss = { number = 2237, rank = "archfoe" },

	avoids = { "fire" },

	loot = {
		{ "platinum coin", chance = 86 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80 }, -- ASSUMED(15.40): the chance
		{ "great spirit potion", chance = 26 }, -- ASSUMED(15.40): the chance
		{ "golden lotus brooch", chance = 19 }, -- ASSUMED(15.40): the chance
		{ "flask of demonic blood", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "peacock feather fan", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "soul orb", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "demonic essence", chance = 16 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "small diamond", chance = 7.1 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "violet crystal shard", chance = 5.9 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "blue piece of cloth", chance = 3.6 }, -- ASSUMED(15.40): the chance
		{ "hailstorm rod", chance = 3.6 }, -- ASSUMED(15.40): the chance
		{ "northwind rod", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "glacier kilt", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "glacier robe", chance = 1.8 }, -- ASSUMED(15.40): the chance
		{ 3007, chance = 1.5 }, -- crystal ring. ASSUMED(15.40): the chance
		{ "oriental shoes", chance = 0.83 }, -- ASSUMED(15.40): the chance
		{ "crystalline armor", chance = 0.81 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 50, fire = -10, ice = 100, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "ice", damage = { 200, 275 }, chance = 20, range = 7, effect = "ice attack", missile = "ice" },
		{ element = "ice", damage = { 200, 350 }, chance = 14, length = 5, spread = 3, effect = "ice area" },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = { 300, 375 }, chance = 15, effect = "blue magic" },
	},
})
