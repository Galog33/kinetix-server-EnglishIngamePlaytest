monster("Barkless Fanatic", {
	health = 3200, experience = 2500, speed = 150,
	outfit = { look = 990, addons = 2 },
	corpse = 6012,
	mana = 390, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1488, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Barkless Cult Trial Zone (below Ab'Dendriel).",
	},

	retarget = { every = 4, chance = 20 },
	steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "DO NOT LEAVE THIS WORLD AS A WIMP!", "PAIN PURIFIES! PAIN PURIFIES!", "PROVE YOUR WORTH, BLEED!" },

	loot = {
		{ 3031, count = 199 }, -- gold coin
		{ 25743, chance = 2.31 }, -- bed of nails
		{ 25742, chance = 12.69 }, -- fig leaf
		{ 24961, chance = 6.92 }, -- tiger eye
	},

	resists = { energy = 1, fire = 1, ice = 1, death = 1 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 230 } },
		{ element = "earth", damage = { 220, 450 }, chance = 20, range = 7, radius = 4, effect = "green rings", missile = "spear", aim = "target" },
		{ element = "earth", damage = { 0, 150 }, chance = 10, radius = 6, effect = "green rings" },
	},

	armor = 35, defense = 35,
})
