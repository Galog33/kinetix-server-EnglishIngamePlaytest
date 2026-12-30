monster("The Count", {
	description = "The Count",
	health = 1250, experience = 450, speed = 185,
	outfit = { look = 287 },
	race = "undead",
	corpse = 8109,

	retarget = { every = 5, chance = 10 },

	loot = {
		{ 7924 }, -- ring of the count
		{ 3031, chance = 40, count = 98 }, -- gold coin
		{ "vampire shield", chance = 4.5 }, -- ASSUMED(15.40): the chance
		{ 3279, chance = 2.3 }, -- war hammer
	},

	resists = { physical = 60, earth = 100, ["life drain"] = 100, holy = -1, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 80, 135 } },
		{ element = "life drain", damage = { 0, 300 }, every = 1, chance = 9, radius = 4, effect = "red magic" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 100, 195 }, every = 1, chance = 25, effect = "blue magic" },
		{ invisible = 10, every = 3, chance = 30, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "Banshee", every = 4, chance = 50 },
	},
})
