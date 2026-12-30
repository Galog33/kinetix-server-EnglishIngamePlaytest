-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Spidris.
monster("The Manhunter", {
	description = "The Manhunter",
	health = 4500, experience = 3000, speed = 195,
	outfit = { look = 457 },
	race = "venom",
	corpse = 13870,
	prey = false,

	boss = { number = 1126, rank = "nemesis" },

	avoids = { "fire" },

	loot = {
		{ "platinum coin", chance = 86, count = { 2, 4 } }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80, count = { 57, 136 } }, -- ASSUMED(15.40): the chance
		{ "compound eye", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13, count = 2 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.4 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -5, earth = 100, fire = 15, ice = -3, holy = -10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 300 } },
		{ element = "earth", damage = { 0, 300 }, chance = 18, range = 7, radius = 2, effect = "green rings", missile = "poison arrow", aim = "target" },
	},

	armor = 53, defense = 53, mitigation = 2.58,
	defenses = {
		{ heals = { 200, 260 }, chance = 15, effect = "blue magic" },
	},
})
