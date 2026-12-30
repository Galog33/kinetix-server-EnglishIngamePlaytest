monster("Furious Troll", {
	health = 245, experience = 185, speed = 90,
	outfit = { look = 281 },
	corpse = 5960,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 540, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Old Beregar mines.",
	},

	retarget = { every = 2, chance = 5 },
	prefers = { nearest = 100 },

	says = { "Slice! Slice!" },
	shouts = { "DIE!!!" },

	loot = {
		{ "gold coin", chance = 93, count = 146 },
		{ "platinum coin", chance = 6 },
		{ "war hammer", chance = 0.75 },
		{ "bunch of troll hair", chance = 4.4 },
	},

	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
	},

	armor = 15, defense = 15, mitigation = 1.61,

	summons = {
		most = 2,
		{ "Mechanical Fighter", chance = 90 },
	},
})
