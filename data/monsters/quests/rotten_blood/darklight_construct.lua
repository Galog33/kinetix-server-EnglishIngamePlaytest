monster("Darklight Construct", {
	health = 32200, experience = 22050, speed = 220,
	outfit = { look = 1622 },
	race = "undead",
	corpse = 43840,

	bestiary = {
		number = 2378, class = "magical", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core",
	},

	loot = {
		{ "crystal coin", chance = 8.942 },
		{ "dark obsidian splinter", chance = 10.086 },
		{ 3039, chance = 6.955 }, -- red gem
		{ "small emerald", chance = 5.264, count = 3 },
		{ "zaoan shoes", chance = 6.822 },
		{ "darklight core", chance = 4.482 },
		{ "darklight obsidian axe", chance = 8.814 },
		{ "magma amulet", chance = 10.486 },
		{ "small ruby", chance = 9.867, count = 3 },
	},

	resists = { physical = -15, energy = -5, earth = 10, fire = 55, ice = -5, holy = 40, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1050 } },
		{ element = "fire", damage = { 1300, 1500 }, chance = 20, length = 8, spread = 3, effect = "burning" },
		{ element = "fire", damage = { 1100, 1400 }, chance = 25, radius = 5, effect = "burning" },
		{ element = "holy", damage = { 1500, 1600 }, chance = 20, radius = 5, effect = "holy area", aim = "target" },
		{ "extended fire chain", damage = { 800, 1200 }, chance = 15 },
		{ "largefirering", damage = { 1000, 1300 }, every = 2.8, chance = 20 },
	},

	armor = 117, defense = 117, mitigation = 2.98,
})
