monster("Scar Tribe Warrior", {
	health = 125, experience = 85, speed = 80,
	outfit = { look = 7 },
	corpse = 5979,
	illusionable = true, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },

	loot = {
		{ 11453, chance = 6.74 }, -- broken helmet
		{ 3358, chance = 5.62 }, -- chain armor
		{ 3031, count = 8 }, -- gold coin
		{ 3577, chance = 13.48 }, -- meat
		{ 11479, chance = 5.62 }, -- orc leather
		{ 11480, chance = 1.12 }, -- skull belt
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 25 },
	},

	armor = 7, defense = 10, mitigation = 0.33,
})
