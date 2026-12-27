monster("Deer", {
	health = 25, experience = 0, speed = 98,
	outfit = { look = 31 },
	corpse = 5970,
	mana = 260, summonable = true, convinceable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 31, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Darama (Devourer, Kha'labal), in most grassy areas of Tibia, also found in Rookgaard and on Tutorial Island. There are also 2 unreachable Deer found near Fiehonja's protection zone.",
	},

	retarget = { every = 4, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "meat", chance = 80, count = 4 },
		{ "ham", chance = 50, count = 2 },
		{ 10297, chance = 0.87 }, -- antlers
	},

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 2, defense = 5, mitigation = 0.05,
})
