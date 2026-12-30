monster("Control Tower", {
	health = 7500, experience = 3000, speed = 0,
	outfit = { item = 20894 },
	race = "venom",
	corpse = 21940,
	pushes_creatures = false, hides_health = true,

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3035, count = 5 }, -- platinum coin
		{ 238, chance = 14.285 }, -- great mana potion
		{ 239, chance = 14.285 }, -- great health potion
		{ "gearwheel chain", chance = 4.29 },
		{ "flask of rust remover", chance = 3.81 },
		{ "gear wheel", chance = 2.86 },
		{ "war crystal", chance = 2.86 },
		{ "metal spats", chance = 2.38 },
		{ "heat core", chance = 2.38 },
		{ "metal bat", chance = 1.43 },
		{ 9063, chance = 1.43 }, -- crystal pedestal
		{ "mastermind potion", chance = 0.952 },
		{ "iron ore", chance = 0.952 },
		{ "steel boots", chance = 0.952 },
		{ "bonebreaker", chance = 0.476 },
		{ "alloy legs", chance = 0.476 },
	},

	resists = { energy = 55, earth = 55, fire = 55, holy = 55 },
	immune = { "paralysis", "invisibility" },

	armor = 10, defense = 10,
})
