monster("Salamander Trainer", {
	health = 220, experience = 70, speed = 145,
	outfit = { look = 15 },
	corpse = 5960,
	pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 9689, chance = 1.05 }, -- bunch of troll hair
		{ 3031, chance = 65.3, count = 12 }, -- gold coin
		{ 3577, chance = 15.2 }, -- meat
		{ 3003, chance = 7.96 }, -- rope
		{ 3277, chance = 12.97, count = 3 }, -- spear
	},

	resists = { energy = 15, earth = 15, fire = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 25 },
	},

	armor = 7, defense = 13, mitigation = 0.38,
	defenses = {
		{ heals = { 10, 25 }, chance = 25, effect = "green magic" },
		{ "salamander trainer summon", chance = 30 },
	},
})
