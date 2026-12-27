monster("Dragonking Zyrtarch", {
	description = "Dragonking Zyrtarch",
	health = 150000, experience = 1600, speed = 140,
	outfit = { look = 938 },
	race = "fire",
	corpse = 25065,
	reward_boss = true,

	retarget = false,

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 400 } },
		{ element = "fire", damage = { 110, 495 }, chance = 20, range = 7, effect = "fire area", missile = "fire" },
		{ element = "fire", damage = { 110, 495 }, chance = 20, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 110, 495 }, chance = 20, radius = 5, effect = "blocked hit" },
		-- fire
		{ over_time = { condition = "fire", total = 1100, every = 2 }, chance = 15, radius = 5, effect = "fire area" },
		{ element = "fire", damage = { 710, 895 }, chance = 15, length = 9, spread = 4, effect = "fire area" },
		{ element = "fire", damage = { 710, 895 }, chance = 15, length = 9, spread = 3, effect = "burning" },
	},

	armor = 52, defense = 64,
})
