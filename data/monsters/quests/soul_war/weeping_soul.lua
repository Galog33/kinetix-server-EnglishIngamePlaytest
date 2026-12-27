monster("Weeping Soul", {
	health = 7000, experience = 0, speed = 150,
	outfit = { look = 48 },
	race = "undead",
	corpse = 33876,
	mana = 100,

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 60, weakest = 10, most_harmful = 10, random = 20 },

	resists = { physical = 40 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 220, 650 } },
	},

	armor = 55, defense = 55,
})
