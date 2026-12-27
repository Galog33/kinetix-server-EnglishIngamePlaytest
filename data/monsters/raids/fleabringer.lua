monster("Fleabringer", {
	description = "Fleabringer",
	health = 265, experience = 100, speed = 140,
	outfit = { look = 341 },
	corpse = 10333,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 640, rank = "nemesis" },

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ "meat", chance = 25, count = 3 },
		{ "worm", chance = 75, count = 3 },
		{ "shaggy tail", chance = 99.99 },
	},

	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 } },
	},

	armor = 10, defense = 10,
})
