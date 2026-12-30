monster("Darklight Striker", {
	health = 29700, experience = 20650, speed = 210,
	outfit = { look = 1661 },
	race = "undead",
	corpse = 43844,

	bestiary = {
		number = 2399, class = "magical", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core",
	},

	loot = {
		{ "crystal coin", chance = 49.3 },
		{ "unstable darklight matter", chance = 13.043 },
		{ "small topaz", chance = 10.026, count = 3 },
		{ "darklight core", chance = 8.805 },
		{ "ice rapier", chance = 4.594 },
		{ "dark obsidian splinter", chance = 3.69 },
		{ "blue gem", chance = 0.994 },
		{ "crystal mace", chance = 0.91 },
		{ "white gem", chance = 0.443 },
		{ "zaoan helmet", chance = 0.107 },
	},

	resists = { physical = 10, energy = 35, earth = -15, fire = -15, ice = 30, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1100 }, every = 2.5 },
		{ element = "energy", damage = { 1400, 1650 }, every = 2.5, chance = 15, length = 8, spread = 3, effect = "electric spark" },
		{ element = "holy", damage = { 1100, 1600 }, every = 2.5, chance = 15, radius = 5, effect = "ghostly bite" },
		{ element = "energy", damage = { 1300, 1500 }, every = 2.5, chance = 10, radius = 5, effect = "electric spark" },
		{ "extended holy chain", damage = { 800, 1200 }, chance = 15 },
		{ "largepinkring", damage = { 1500, 1900 }, every = 2.5, chance = 10 },
		{ "darkfield", chance = 10, range = 7 },
	},

	armor = 112, defense = 112, mitigation = 4.97,
})
