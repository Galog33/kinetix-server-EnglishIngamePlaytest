monster("Raging Fire", {
	health = 1800, experience = 1500, speed = 100,
	outfit = { look = 242 },
	race = "fire",
	corpse = 21815,
	light = { level = 5, color = 206 },
	prey = false,

	bestiary = {
		number = 1121, class = "elemental", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Jaccus Maxxen's Dungeon.",
	},

	retarget = { every = 2, chance = 10 },
	prefers = { nearest = 80, random = 20 },

	resists = { fire = 100, ice = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 60, attack = 100 },
		{ element = "fire", damage = { 65, 605 }, chance = 9, length = 7, effect = "fire area" },
		{ "massive fire elemental soulfire", chance = 12 },
		{ leaves = "fire field", chance = 11, range = 7, radius = 3, effect = "explosion hit", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 11, radius = 3, effect = "burning" },
	},

	armor = 50, defense = 20, mitigation = 2.09,
})
