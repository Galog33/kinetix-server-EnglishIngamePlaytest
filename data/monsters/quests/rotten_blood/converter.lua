monster("Converter", {
	health = 29600, experience = 21425, speed = 250,
	outfit = { look = 1623 },
	race = "undead",
	corpse = 43567,
	pushes_creatures = false,

	bestiary = {
		number = 2379, class = "elemental", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Gloom Pillars.",
	},

	steady = 80,
	avoids = { "fire" },

	says = { "ZZZZRRR!!" },

	loot = {
		{ "crystal coin", chance = 61 },
		{ "darklight obsidian axe", chance = 9.61 },
		{ "darklight core", chance = 8.486 },
		{ "wand of starstorm", chance = 6.967 },
		{ "ultimate health potion", chance = 4.15, count = 5 },
		{ "darklight matter", chance = 2.84 },
		{ "focus cape", chance = 2.55 },
		{ "ultimate mana potion", chance = 1.89, count = 5 },
		{ "might ring", chance = 1.6 },
		{ "blue gem", chance = 0.733 },
		{ "lightning legs", chance = 0.437 },
		{ "white gem", chance = 0.266 },
	},

	resists = { physical = -20, energy = -10, earth = 10, fire = 25, holy = 35, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "energy", damage = { 1400, 1900 }, chance = 10, length = 7, effect = "pink spark" },
		{ element = "holy", damage = { 1500, 1600 }, every = 2.5, chance = 20, radius = 5, effect = "ghostly bite", aim = "target" },
		{ "largeholyring", damage = { 1400, 1900 }, chance = 15 },
		{ "energy chain", damage = { 800, 1200 }, every = 3.2, chance = 20 },
	},

	armor = 100, defense = 100, mitigation = 5.31,
})
