-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Lizard Zaogun.
monster("Lizard Gate Guardian", {
	description = "Lizard Gate Guardian",
	health = 5000, experience = 2500, speed = 138,
	outfit = { look = 343 },
	corpse = 10367,
	prey = false,

	boss = { number = 626, rank = "nemesis" },

	loot = {
		{ "gold coin", count = 73 },
		{ "ultimate health potion", chance = 56.2 },
		{ "platinum coin", chance = 21.9 },
		{ "lizard leather", chance = 15.6 },
		{ "lizard scale", chance = 12.5 },
		{ "zaoan shoes", chance = 9.38 },
		{ "zaoan legs", chance = 3.12 },
		{ "zaoan armor", chance = 3.12 },
		{ "zaoan sword", chance = 0.34 }, -- ASSUMED(15.40): the chance
		{ "zaoan helmet", chance = 0.23 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 5, energy = 20, earth = 100, fire = 10, ice = 15, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "earth", damage = { 100, 250 }, chance = 15, range = 7, radius = 2, effect = "poison hit", missile = "poison", aim = "target" },
	},

	armor = 42, defense = 42, mitigation = 2.18,
	defenses = {
		{ heals = { 200, 300 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Lizard Chosen", every = 2, chance = 20, most = 2 },
	},
})
