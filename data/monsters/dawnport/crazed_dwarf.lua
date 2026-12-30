monster("Crazed Dwarf", {
	health = 105, experience = 50, speed = 78,
	outfit = { look = 69 },
	corpse = 6007,
	mana = 320, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },

	loot = {
		{ 3031, count = 4 }, -- gold coin
		{ 3723, chance = 47.14 }, -- white mushroom
		{ 3276, chance = 25.71 }, -- hatchet
		{ 3410, chance = 17.14 }, -- plate shield
		{ 3274, chance = 12.86 }, -- axe
		{ 3559, chance = 8.57 }, -- leather legs
		{ 3456, chance = 8.57 }, -- pick
		{ 3378, chance = 8.57 }, -- studded armor
		{ 3505, chance = 4.29 }, -- letter
		{ 3097, chance = 1 }, -- dwarven ring. ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 26 },
	},

	armor = 9, defense = 10,
})
