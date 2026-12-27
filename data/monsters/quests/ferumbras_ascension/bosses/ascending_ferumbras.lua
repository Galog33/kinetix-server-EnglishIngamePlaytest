monster("Ascending Ferumbras", {
	description = "Ascending Ferumbras",
	health = 150000, experience = 12000, speed = 0,
	outfit = { look = 844 },
	race = "venom",
	corpse = 6078,
	reward_boss = true,

	boss = { number = 1204, rank = "nemesis" },

	retarget = { every = 5, chance = 20 },

	says = { "Witness my rise to godhood you fools!" },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", skill = 90, attack = 200 },
		{ element = "mana drain", damage = { 425, 810 }, chance = 20, radius = 9, effect = "blue magic" },
		{ element = "energy", damage = { 400, 650 }, chance = 21, radius = 9, effect = "energy hit" },
	},

	armor = 10, defense = 5,
})
