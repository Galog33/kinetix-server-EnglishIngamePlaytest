monster("Energy Elemental", {
	health = 500, experience = 550, speed = 115,
	outfit = { look = 293 },
	race = "venom",
	corpse = 8138,
	light = { level = 4, color = 143 },
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 457, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Khazeel, Energy Elemental Lair, Vandura Mountain, Vengoths mountain.",
	},

	steady = 85,
	avoids = { "poison" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 70 },
		{ "mana potion", chance = 11.711 },
		{ 761, chance = 10, count = 10 }, -- flash arrow
		{ "throwing star", chance = 9.9, count = 5 },
		{ "strong mana potion", chance = 7.692 },
		{ "crystal sword", chance = 5.882 },
		{ "small amethyst", chance = 5, count = 2 },
		{ "obsidian lance", chance = 3.571 },
		{ "might ring", chance = 3.29 },
		{ 3007, chance = 2 }, -- crystal ring
		{ "silver amulet", chance = 1.02 },
		{ 3051, chance = 0.892 }, -- energy ring
		{ "wand of cosmic energy", chance = 0.636 },
		{ "guardian shield", chance = 0.243 },
	},

	resists = { physical = 35, energy = 100, earth = -15, fire = 100, ["life drain"] = 100, ice = 100, holy = 5, death = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 175 } },
		{ element = "energy", damage = { 125, 252 }, chance = 10, range = 7, radius = 2, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 100, 130 }, chance = 15, range = 7, effect = "energy hit", missile = "energy ball" },
		{ "energy elemental electrify", chance = 20 },
	},

	armor = 25, defense = 15, mitigation = 1.14,
	defenses = {
		{ heals = { 90, 150 }, chance = 10, effect = "blue magic" },
	},
})
