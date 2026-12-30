-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Enlightened of the Cult.
monster("Tzumrah The Dazzler", {
	description = "Tzumrah The Dazzler",
	health = 1700, experience = 1700, speed = 100,
	outfit = { look = 193 },
	corpse = 18110,
	prey = false,

	boss = { number = 1154, rank = "nemesis" },

	distance = 4,

	says = {
		"Your beating heart will burst into flames!",
		"Your reeking carcass will feed the sharks!",
		"Your living soul will serve my master!",
		"Your warm blood will quench my thirst!",
	},

	loot = {
		{ "gold coin", chance = 80, count = 120 }, -- ASSUMED(15.40): the chance
		{ 3051, chance = 4.5 }, -- energy ring. ASSUMED(15.40): the chance
		{ "protection amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "cultish symbol", chance = 0.09 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -5, energy = -5, earth = 20, fire = 20, ice = 20, holy = 20, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "life drain", damage = { 200, 300 }, chance = 15, range = 1, effect = "holy area" },
		{ element = "fire", damage = { 0, 250 }, chance = 15, length = 6, effect = "fire area" },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 3, effect = "stun" },
		{ drunk = 6, chance = 12, range = 7, effect = "white sound" },
	},

	armor = 40, defense = 40, mitigation = 1.87,
	defenses = {
		{ heals = { 200, 230 }, chance = 25, effect = "blue magic" },
		{ invisible = 5, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Crypt Shambler", every = 2, chance = 20, most = 2 },
		{ "Fire Elemental", every = 2, chance = 20, most = 2 },
	},
})
