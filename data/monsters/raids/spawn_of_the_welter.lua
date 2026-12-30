monster("Spawn of the Welter", {
	description = "Spawn of the Welter",
	health = 1850, experience = 0, speed = 103,
	outfit = { look = 121 },
	corpse = 6048,

	loot = {
		{ 3582, chance = 61.1 }, -- ham
	},

	resists = { physical = -5, energy = -10, earth = 100, ["life drain"] = 100, ice = 50, holy = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 270 } },
		{ leaves = "poison field", chance = 25, range = 7, radius = 3, missile = "poison", aim = "target" },
	},

	armor = 27, defense = 35, mitigation = 1.72,
	defenses = {
		{ heals = { 260, 407 }, chance = 25, effect = "blue magic" },
		{ "spawn of the welter heal", chance = 20 },
	},
})
