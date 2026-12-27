monster("The Halloween Hare", {
	description = "The Halloween Hare",
	health = 2000, experience = 0, speed = 75,
	outfit = { look = 74 },
	pushes_creatures = false,

	retarget = { every = 2, chance = 95 },
	distance = 2, steady = 10,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = 0 },
		-- 100 minutes, counted only while the player is online
		{ becomes = { monster = "vampire", lasts = 6000 }, chance = 15, radius = 3, effect = "blocked hit" },
		{ becomes = { monster = "skeleton", lasts = 6000 }, chance = 15, radius = 3, effect = "blocked hit" },
		{ becomes = { monster = "ghost", lasts = 6000 }, chance = 15, radius = 3, effect = "blocked hit" },
		{ becomes = { monster = "witch", lasts = 6000 }, chance = 15, radius = 3, effect = "blocked hit" },
		{ becomes = { monster = "mummy", lasts = 6000 }, chance = 15, radius = 3, effect = "blocked hit" },
		{ becomes = { item = 2977, lasts = 6000 }, chance = 15, radius = 3, effect = "blocked hit" }, -- pumpkinhead
	},

	armor = 1244, defense = 1244,
	defenses = {
		{ heals = { 1500, 2000 }, every = 1, chance = 50, effect = "blue magic" },
	},
})
