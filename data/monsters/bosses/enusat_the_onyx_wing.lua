-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Manticore.
monster("Enusat the Onyx Wing", {
	description = "Enusat the Onyx Wing",
	health = 25000, experience = 21500, speed = 150,
	outfit = { look = 1189, head = 95, body = 114, legs = 94, feet = 76, addons = 1 },
	corpse = 31390,
	prey = false,

	boss = { number = 2106, rank = "bane" },

	distance = 4,

	loot = {
		{ "crystal coin", chance = 49.3 },
		{ "dagger", chance = 25.4 },
		{ "manticore ear", chance = 13.4 },
		{ "terra boots", chance = 13.4 },
		{ "terra rod", chance = 11.9 },
		{ "violet gem", chance = 11.9 },
		{ "small diamond", chance = 7.46 },
		{ "manticore tail", chance = 7.46 },
		{ "guardian halberd", chance = 7.46 },
		{ "springsprout rod", chance = 7.46 },
		{ "small emerald", chance = 5.97 },
		{ "sacred tree amulet", chance = 5.97 },
		{ "gold ingot", chance = 5.97 },
		{ "onyx chip", chance = 4.48 },
		{ "knight armor", chance = 4.48 },
		{ "fire sword", chance = 4.48 },
		{ "wand of inferno", chance = 2.99 },
		{ "lightning headband", chance = 2.99 },
		{ "rusted armor", chance = 1.49 },
		{ "terra hood", chance = 1.49 },
		{ "lightning legs", chance = 1.49 },
		{ "titan axe", chance = 1.49 },
		{ 23533, chance = 1.49 }, -- ring of red plasma
	},

	resists = { fire = 20, ice = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 650 } },
		{ element = "fire", damage = { 300, 600 }, chance = 16, range = 7, radius = 3, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "earth", damage = { 300, 600 }, chance = 14, length = 5, spread = 3, effect = "green rings" },
	},

	armor = 78, defense = 78, mitigation = 3.45,
})
