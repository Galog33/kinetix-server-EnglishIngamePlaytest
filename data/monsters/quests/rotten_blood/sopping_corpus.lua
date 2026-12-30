monster("Sopping Corpus", {
	health = 33400, experience = 22465, speed = 210,
	outfit = { look = 1659 },
	race = "undead",
	corpse = 43836,
	pushes_creatures = false,

	bestiary = {
		number = 2397, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Jaded Roots.",
	},

	retarget = false,

	says = { "*Lessshhh!*" },

	loot = {
		{ "crystal coin", chance = 61.4 },
		{ "ultimate mana potion", chance = 25.9, count = 4 },
		{ "organic acid", chance = 20.5 },
		{ "ultimate health potion", chance = 10.815, count = 2 },
		{ "blue gem", chance = 7.423 },
		{ 7385, chance = 6.83 }, -- crimson sword
		{ "emerald bangle", chance = 6.477 },
		{ "underworld rod", chance = 6.342 },
		{ "skullcracker armor", chance = 5.502 },
		{ "relic sword", chance = 5.27 },
		{ "rotten roots", chance = 5.23 },
		{ "violet gem", chance = 3.848 },
		{ 23531, chance = 2.326 }, -- ring of green plasma
		{ "stone skin amulet", chance = 0.496 },
	},

	resists = { physical = 40, energy = -20, earth = 50, fire = 30, ice = -10, holy = -5, death = 10 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1600 } },
		{ element = "physical", damage = { 1300, 1600 }, chance = 15, length = 8, spread = 3, effect = "groundshaker" },
		{ element = "physical", damage = { 1200, 1500 }, chance = 20, effect = "big scratch" },
		{ element = "physical", damage = { 1400, 1600 }, chance = 15, radius = 5, effect = "groundshaker", aim = "target" },
		{ element = "earth", damage = { 1200, 1500 }, chance = 20, length = 8, spread = 3, effect = "green rings" },
		{ "largepoisonring", damage = { 1000, 1200 }, chance = 10 },
	},

	armor = 112, defense = 112, mitigation = 5.21,
})
