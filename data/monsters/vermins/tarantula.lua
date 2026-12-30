monster("Tarantula", {
	health = 225, experience = 120, speed = 107,
	outfit = { look = 219 },
	race = "venom",
	corpse = 6060,
	mana = 485, summonable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 219, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Tiquanda Tarantula Caves, Spider Caves, Trapwood ground level and underground, in 2 small caves South of Thais, Dark Cathedral, single spawn on top of Crocodile den north of Port Hope, Plains of Havoc, underground Liberty Bay, Nargor Undead Cave and other constituents of the Shattered Isles, Green Claw Swamp, first floor up in the big building in the Cemetery Quarter, Robson Isle, Vengoth. After the summer update of 2876, tarantulas can be seen on the beginner's island of Rookgaard.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 79, count = 40 },
		{ "tarantula egg", chance = 10 },
		{ "spider fangs", chance = 4.82 },
		{ "brass legs", chance = 3.05 },
		{ "plate shield", chance = 2 },
		{ "steel helmet", chance = 0.99 },
		{ "monk robe", chance = 0.328 },
		{ 3053, chance = 0.12 }, -- time ring
	},

	resists = { energy = 10, earth = 100, fire = -15, ice = -10 },
	immune = { "outfit" },

	attacks = {
		{ "melee", damage = { 0, 90 }, over_time = { condition = "poison", total = 40, every = 4 } },
		{ element = "earth", damage = 0, chance = 10, range = 1, radius = 1, effect = "biting plant", missile = "poison", aim = "target" },
	},

	armor = 20, defense = 10, mitigation = 0.8,
	defenses = {
		{ hastens = { by = 0.22, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
