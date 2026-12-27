monster("Darklight Source", {
	health = 31550, experience = 20870, speed = 220,
	outfit = { look = 1660 },
	race = "undead",
	corpse = 43840,

	bestiary = {
		number = 2398, class = "magical", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core",
	},

	loot = {
		{ "crystal coin", chance = 4.693 },
		{ "yellow darklight matter", chance = 8.457 },
		{ "dark obsidian splinter", chance = 11.894 },
		{ "darklight core", chance = 6.813 },
		{ "small sapphire", chance = 5.08, count = 2 },
		{ "blue gem", chance = 11.618 },
		{ "twiceslicer", chance = 10.436 },
		{ "white gem", chance = 12.568 },
	},

	resists = { physical = -15, energy = 55, earth = -10, fire = -10, ice = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "energy", damage = { 1400, 1650 }, every = 2.5, chance = 20, length = 8, spread = 3, effect = "blue spark" },
		{ element = "holy", damage = { 1500, 1600 }, every = 2.5, chance = 20, radius = 5, effect = "ghostly bite" },
		{ element = "energy", damage = { 1300, 1500 }, every = 2.5, chance = 15, radius = 5, effect = "electric spark" },
		{ "darkfield", chance = 10, range = 7 },
	},

	armor = 115, defense = 115, mitigation = 3.19,
})
