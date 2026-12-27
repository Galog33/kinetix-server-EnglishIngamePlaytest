monster("Dwarf Miner", {
	health = 120, experience = 60, speed = 85,
	outfit = { look = 160, head = 77, body = 101, legs = 97, feet = 115 },
	corpse = 6007,
	mana = 420, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_creatures = false,

	retarget = false,
	steady = 80,
	avoids = { "fire", "energy", "poison" },

	says = { "Work, work!", "Intruders in the mines!", "Mine, all mine!" },

	loot = {
		{ "gold coin", chance = 33.333, count = 10 },
		{ 3097, chance = 0.793 }, -- dwarven ring
		{ "axe", chance = 14.285 },
		{ "studded armor", chance = 6.666 },
		{ 3456, chance = 11.111 }, -- pick
		{ "leather legs", chance = 9.09 },
		{ "meat", chance = 3.846 },
		{ "iron ore", chance = 0.793 },
	},

	attacks = {
		{ "melee", damage = { 0, 35 } },
	},

	armor = 7, defense = 10, mitigation = 0.51,
})
