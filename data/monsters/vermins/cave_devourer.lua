monster("Cave Devourer", {
	health = 4500, experience = 3380, speed = 120,
	outfit = { look = 1036 },
	corpse = 27559,
	mana = 305, convinceable = true,

	bestiary = {
		number = 1544, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Warzone 5",
	},

	retarget = { every = 5, chance = 10 },

	loot = {
		{ "cave devourer eyes", chance = 24.58 },
		{ "cave devourer maw", chance = 27.54 },
		{ "small enchanted sapphire", chance = 8.05 },
		{ "small enchanted ruby", chance = 6.78 },
		{ "crystalline arrow", chance = 23.52, count = 40 },
		{ "blue crystal shard", chance = 10.59 },
		{ "violet crystal shard", chance = 7.63 },
		{ "green crystal shard", chance = 8.9 },
		{ "cyan crystal fragment", chance = 5.72 },
		{ "slime heart", chance = 13.77, count = 4 },
		{ "cave devourer legs", chance = 17.16 },
		{ 3049, chance = 2.54 }, -- stealth ring
		{ "suspicious device", chance = 0.85 },
	},

	resists = { fire = -20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ "stalagmite rune", damage = { 190, 300 }, chance = 15, range = 7 },
		{ element = "death", damage = { 70, 160 }, chance = 15, range = 3, length = 6, spread = 3, effect = "death area" },
		{ element = "fire", damage = { 90, 160 }, chance = 15, range = 3, length = 6, spread = 3, effect = "burning" },
		{ "stone shower rune", damage = { 230, 450 }, chance = 10, range = 7 },
	},

	armor = 70, defense = 5, mitigation = 2.02,
})
