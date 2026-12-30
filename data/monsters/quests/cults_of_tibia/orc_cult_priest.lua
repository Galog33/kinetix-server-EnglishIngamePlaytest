monster("Orc Cult Priest", {
	health = 1300, experience = 1000, speed = 70,
	outfit = { look = 6 },
	corpse = 5978,
	pushes_creatures = false,

	bestiary = {
		number = 1504, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Edron Orc Cave.",
	},

	steady = 95,

	says = { "We will crush all oposition!" },

	loot = {
		{ "gold coin", count = 176 },
		{ "strong health potion", chance = 16.34 },
		{ "shamanic hood", chance = 14.36 },
		{ "small ruby", chance = 12.87, count = 6 },
		{ "green piece of cloth", chance = 12.38 },
		{ "cultish robe", chance = 10.1 },
		{ "broken shamanic staff", chance = 9.51 },
		{ "mysterious fetish", chance = 8.91 },
		{ "orc leather", chance = 8.42 },
		{ "orc tooth", chance = 5.94 },
		{ "black pearl", chance = 1.98, count = 2 },
		{ "heavy old tome", chance = 1.77 },
		{ "berserk potion", chance = 0.981 },
		{ "wand of decay", chance = 0.883 },
	},

	resists = { energy = 50, earth = -10, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 200 } },
		{ element = "energy", damage = { 200, 310 }, chance = 15, range = 7, missile = "energy ball" },
		{ element = "fire", damage = { 200, 250 }, chance = 5, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ becomes = { monster = "orc warlord", lasts = 30 }, every = 4, chance = 15, aim = "target" },
		{ becomes = { monster = "orc shaman", lasts = 30 }, every = 4, chance = 10, aim = "target" },
		{ becomes = { monster = "orc", lasts = 30 }, every = 4, chance = 20, aim = "target" },
	},

	armor = 27, defense = 27, mitigation = 1.87,
	defenses = {
		{ "heal monster", chance = 20 },
	},
})
