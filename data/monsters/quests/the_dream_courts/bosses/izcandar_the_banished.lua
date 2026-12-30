monster("Izcandar the Banished", {
	description = "Izcandar the Banished",
	health = 320000, experience = 55000, speed = 125,
	outfit = { look = 1137, head = 19, body = 95, legs = 76, feet = 38, addons = 2 },
	corpse = 6068,
	reward_boss = true,

	boss = { number = 1699, rank = "nemesis" },

	loot = {
		{ "energy bar" },
		{ "platinum coin", count = 9 },
		{ "silver token", count = 2 },
		{ "energy bar", chance = 93.75 },
		{ "mysterious remains", chance = 93.75 },
		{ "piggy bank", chance = 93.75 },
		{ "gold token", chance = 71.88 },
		{ "supreme health potion", chance = 66.67, count = 14 },
		{ "ultimate spirit potion", chance = 66.67, count = 5 },
		{ "ultimate mana potion", chance = 56.25, count = 20 },
		{ "blue gem", chance = 50 },
		{ "royal star", chance = 50, count = 199 },
		{ "yellow gem", chance = 34.38, count = 2 },
		{ 23542, chance = 33.33 }, -- collar of blue plasma
		{ 3039, chance = 33.33 }, -- red gem
		{ "crystal coin", chance = 33.33, count = 3 },
		{ 282, chance = 33.33 }, -- giant shimmering pearl
		{ "gold ingot", chance = 33.33 },
		{ "huge chunk of crude iron", chance = 33.33 },
		{ "bullseye potion", chance = 25 },
		{ "green gem", chance = 21.88, count = 2 },
		{ "berserk potion", chance = 18.75 },
		{ 23531, chance = 16.67 }, -- ring of green plasma
		{ "magic sulphur", chance = 16.67 },
		{ "pomegranate", chance = 16.67 },
		{ "soul stone", chance = 16.67 },
		{ 23543, chance = 12.5 }, -- collar of green plasma
		{ "ring of the sky", chance = 12.5 },
		{ 23542, chance = 9.38 }, -- collar of blue plasma
		{ 23544, chance = 9.38 }, -- collar of red plasma
		{ "chaos mace", chance = 9.38 },
		{ "mastermind potion", chance = 9.38 },
		{ "ornate locket", chance = 6.82 },
		{ 23529, chance = 6.25 }, -- ring of blue plasma
		{ "skull staff", chance = 6.25 },
		{ "winterblade", chance = 6.25 },
		{ 23533, chance = 5.68 }, -- ring of red plasma
		{ "abyss hammer", chance = 4 },
		{ 23531, chance = 3.13 }, -- ring of green plasma
		{ 3341, chance = 3.13 }, -- arcane staff
		{ "giant sapphire", chance = 3.13 },
		{ "izcandar's snow globe", chance = 3.13 },
		{ "izcandar's sundial", chance = 3.13 },
		{ "summerblade", chance = 3.13 },
		{ "violet gem", chance = 3.13 },
		{ "giant ruby", chance = 2.27 },
		{ "turquoise tendril lantern", chance = 2 },
	},

	resists = { energy = 5, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1000 } },
		{ element = "fire", damage = { 500, 1500 }, every = 3.6, chance = 17, length = 5, spread = 2, effect = "fire area" },
		{ element = "fire", damage = { 500, 2000 }, every = 4.1, chance = 20, length = 8, effect = "fire area" },
		{ element = "ice", damage = { 500, 1500 }, every = 4.7, chance = 17, length = 5, spread = 2, effect = "ice attack" },
		{ element = "ice", damage = { 500, 2000 }, every = 3.1, chance = 20, length = 8, effect = "ice tornado" },
		{ slows = { by = 0.7, lasts = 30 }, chance = 15, radius = 1, effect = "red magic", aim = "target" },
	},

	armor = 60, defense = 60,
})
