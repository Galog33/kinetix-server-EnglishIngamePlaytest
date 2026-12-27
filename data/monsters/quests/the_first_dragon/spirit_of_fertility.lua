monster("Spirit of Fertility", {
	health = 1250, experience = 1100, speed = 65,
	outfit = { look = 11 },
	race = "undead",
	pushes_creatures = false,

	retarget = { every = 2, chance = 3 },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 60, over_time = { condition = "poison", total = 300, every = 4 } },
		{ element = "drown", damage = { 130, 250 }, chance = 17, radius = 5, effect = "energy loss", missile = "snowball", aim = "target" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 60, 75 }, chance = 15, effect = "blue magic" },
	},
})
