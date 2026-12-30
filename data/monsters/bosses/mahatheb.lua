-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Mummy.
monster("Mahatheb", {
	description = "Mahatheb",
	health = 650, experience = 600, speed = 75,
	outfit = { look = 65 },
	race = "undead",
	corpse = 6004,
	prey = false,

	boss = { number = 1133, rank = "nemesis" },

	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 80 }, -- ASSUMED(15.40): the chance
		{ "flask of embalming fluid", chance = 12 }, -- ASSUMED(15.40): the chance
		{ "worm", chance = 10, count = 3 }, -- ASSUMED(15.40): the chance
		{ 3046, chance = 10 }, -- magic light wand. ASSUMED(15.40): the chance
		{ "gauze bandage", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "strange talisman", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "silver brooch", chance = 4 }, -- ASSUMED(15.40): the chance
		{ 3007, chance = 1.5 }, -- crystal ring. ASSUMED(15.40): the chance
	},

	resists = { earth = 100, ice = 20, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 120 } },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 3, effect = "stun" },
		{ element = "death", damage = { 80, 100 }, chance = 15, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "life drain", damage = { 20, 47 }, chance = 15, radius = 3, effect = "blood" },
	},

	armor = 14, defense = 14, mitigation = 0.93,
	defenses = {
		{ heals = { 50, 80 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 9,
		{ "Blue Djinn", every = 60, chance = 2 },
	},
})
