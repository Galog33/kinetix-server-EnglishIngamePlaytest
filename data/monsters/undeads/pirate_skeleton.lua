monster("Pirate Skeleton", {
	health = 190, experience = 85, speed = 88,
	outfit = { look = 195 },
	race = "undead",
	corpse = 6070,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 256, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Nargor Undead Cave, Goroma, Treasure Island, Drefia, The Cave, Chyllfroest.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 48, count = 25 },
		{ 3116, chance = 5.14 }, -- big bone
		{ "spooky blue eye", chance = 4.73 },
		{ 3114, chance = 4.46 }, -- skull
		{ 3115, chance = 4.25 }, -- bone
		{ "stone skin amulet", chance = 3.12 },
		{ "short sword", chance = 1.003 },
		{ "bone club", chance = 0.96 },
		{ 3264, chance = 0.55 }, -- sword
	},

	resists = { holy = -25, death = 100 },

	attacks = {
		{ "melee", damage = { 0, 50 } },
	},

	armor = 12, defense = 15, mitigation = 0.56,
})
