monster("Fleshslicer", {
	description = "Fleshslicer",
	health = 5700, experience = 5500, speed = 280,
	outfit = { look = 457 },
	corpse = 13870,
	reward_boss = true,

	boss = { number = 858, rank = "bane" },

	retarget = { every = 2, chance = 50 },
	steady = 95,
	avoids = { "fire", "energy" },

	loot = {
		{ "platinum coin", chance = 82, count = 5 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 75, count = 172 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "compound eye", chance = 15, count = 2 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13, count = 2 }, -- ASSUMED(15.40): the chance
		{ "white pearl", chance = 7.4, count = 5 }, -- ASSUMED(15.40): the chance
		{ "small ruby", chance = 7.1, count = 5 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ 281, chance = 5.3 }, -- giant shimmering pearl. ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ "titan axe", chance = 1.5 }, -- ASSUMED(15.40): the chance
		{ "ripper lance", chance = 0.85 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 99 } },
	},

	armor = 12, defense = 20,
})
