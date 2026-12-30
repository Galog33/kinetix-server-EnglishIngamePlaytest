monster("Usurper Commander", {
	health = 8500, experience = 7200, speed = 125,
	outfit = { look = 1317, head = 40, body = 95, legs = 40, feet = 95, addons = 3 },

	prefers = { nearest = 100 },
	side = "lion usurper", fights = { "player", "lion" },

	shouts = { "FORMATION!" },

	loot = {
		{ "platinum coin" },
		{ "fur shred", chance = 16.2 },
		{ "axe", chance = 15.5 },
		{ "lion cloak patch", chance = 10.6 },
		{ "lion crest", chance = 8.76 },
		{ 281, chance = 8.29 }, -- giant shimmering pearl
		{ 282, chance = 8.29 }, -- giant shimmering pearl
		{ "bow", chance = 8.09 },
		{ "gold ingot", chance = 8.07 },
		{ "spellbook of warding", chance = 5.34 },
		{ "springsprout rod", chance = 4.4 },
		{ "wand of voodoo", chance = 3.69 },
		{ "green gem", chance = 3.02 },
		{ "violet gem", chance = 2.75 },
		{ 23529, chance = 2.28 }, -- ring of blue plasma
		{ 23533, chance = 1.84 }, -- ring of red plasma
		{ "blue crystal shard", chance = 1.39 },
		{ "bullseye potion", chance = 0.334 },
	},

	resists = { physical = 1, holy = 1, death = -1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 }, effect = "blood" },
		{ element = "death", damage = { 150, 300 }, every = 4, chance = 14, radius = 3, effect = "death area" },
		{ element = "ice", damage = { 150, 400 }, every = 4, chance = 20, length = 4, effect = "ice attack" },
		{ "singlecloudchain", damage = { 200, 450 }, every = 6, chance = 17, range = 4 },
		{ "singledeathchain", damage = { 250, 530 }, every = 6, chance = 15, range = 5 },
	},

	armor = 86, defense = 86,

	summons = {
		most = 5,
		{ "hardened usurper archer", every = 600, chance = 0, most = 2 },
		{ "hardened usurper warlock", every = 600, chance = 0, most = 2 },
		{ "hardened usurper knight", every = 600, chance = 0, most = 2 },
	},
})
