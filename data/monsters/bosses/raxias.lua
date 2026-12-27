monster("Raxias", {
	health = 1100, experience = 900, speed = 25,
	outfit = { look = 980, head = 79, body = 95, legs = 81, feet = 79 },
	corpse = 25814,
	reward_boss = true,

	boss = { number = 1624, rank = "nemesis" },

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "This is a nightmare and you won't wake up!", "This was your last chance!", "Blood, fight and rage!" },

	loot = {
		{ "gold coin", count = 60 },
		{ "gold coin", count = 40 },
	},

	resists = { ice = -1 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "physical", damage = { 0, 180 }, every = 1, chance = 15, range = 7, effect = "poff", missile = "snowball" },
		{ element = "energy", damage = { 0, 175 }, every = 1, chance = 12, length = 3, spread = 3, effect = "poff" },
	},

	armor = 28, defense = 33,
})
