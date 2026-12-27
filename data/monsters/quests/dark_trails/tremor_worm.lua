monster("Tremor Worm", {
	health = 125000, experience = 80000, speed = 85,
	outfit = { look = 295 },

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3035, chance = 33, count = 5 }, -- platinum coin
		{ 239, chance = 10 }, -- great health potion
		{ 238, chance = 10 }, -- great mana potion
	},

	resists = { physical = 75, energy = 75, earth = 75, fire = 75, ["life drain"] = 75, ["mana drain"] = 75, drown = 75, ice = 75, holy = 75, death = 75 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},

	armor = 100, defense = 100,
})
