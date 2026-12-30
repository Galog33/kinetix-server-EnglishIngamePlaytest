monster("Candy Floss Elemental", {
	health = 3700, experience = 3850, speed = 105,
	outfit = { look = 1749 },
	race = "undead",
	corpse = 48345,
	pushes_creatures = false,

	bestiary = {
		number = 2533, class = "elemental", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Dessert Dungeons.",
	},

	distance = 4,

	says = {
		"Come into my fluffy embrace!",
		"Want fairy floss? I will feed you up.",
		"Did you have to come here, little one? I just wanted to lay around and take it easy.",
	},

	loot = {
		{ "gold coin", chance = 95.86, count = 149 },
		{ "platinum coin", chance = 86.66, count = 11 },
		{ "fairy wings", chance = 6.4 },
		{ "energy bar", chance = 4.1 },
		{ "gummy rotworm", chance = 3.41, count = 3 },
		{ "opal", chance = 3.26 },
		{ "rainbow quartz", chance = 3.03, count = 2 },
		{ "violet crystal shard", chance = 2.45 },
		{ "might ring", chance = 2.15 },
		{ "wad of fairy floss", chance = 1.69 },
		{ "violet gem", chance = 1.5 },
		{ "milk chocolate coin", chance = 0.92, count = 10 },
		{ "springsprout rod", chance = 0.65 },
		{ 3093, chance = 0.31 },
		{ "silver amulet", chance = 0.12 },
	},

	resists = { physical = 40, energy = 15, earth = -10, fire = -15, ice = 15, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "energy", damage = { 150, 250 }, chance = 20, range = 7, effect = "starburst", missile = "cherry bomb" },
		{ element = "ice", damage = { 160, 300 }, chance = 20, range = 6, effect = "ice attack", missile = "small ice" },
		{ element = "energy", damage = { 160, 300 }, chance = 20, range = 6, radius = 2, effect = "pixie explosion", missile = "small ice", aim = "target" },
	},

	armor = 45, defense = 45, mitigation = 2,
})
