monster("Rootthing Nutshell", {
	health = 13500, experience = 9200, speed = 190,
	outfit = { look = 1760 },
	race = "venom",
	corpse = 48397,
	pushes_creatures = false,

	bestiary = {
		number = 2540, class = "plant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Podzilla Stalk",
	},

	shouts = { "<CREEAK>", "<KNARRR>", "<KNOORRR>" },

	loot = {
		{ "platinum coin", chance = 88, count = 41 },
		{ "demon root", chance = 7.16 },
		{ "resin parasite", chance = 3.94 },
		{ "small emerald", chance = 3.03 },
		{ "epee", chance = 0.83 },
		{ "green gem", chance = 0.73 },
		{ "swamplair armor", chance = 0.55 },
		{ "ruthless axe", chance = 0.09 },
		{ "terra helmet", chance = 0.03 },
		{ "Preserved Pink Seed", chance = 0.11 },
		{ "Preserved Red Seed", chance = 0.11 },
		{ "Preserved Yellow Seed", chance = 0.11 },
	},

	resists = { physical = 25, energy = 15, earth = 100, fire = -15, ice = -5, holy = 5, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 670 } },
		{ "rotthligulus", damage = { 750, 1100 }, chance = 20 },
		{ "rotthingwave", chance = 20 },
		{ element = "physical", damage = { 400, 700 }, chance = 17, range = 6, effect = "bite" },
	},

	armor = 85, defense = 85, mitigation = 2.31,
})
