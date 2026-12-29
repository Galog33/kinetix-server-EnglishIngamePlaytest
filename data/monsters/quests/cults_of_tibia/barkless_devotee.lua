monster("Barkless Devotee", {
	health = 2800, experience = 2200, speed = 150,
	outfit = { look = 990, addons = 2 },
	corpse = 6012,
	pushes_creatures = false,

	bestiary = {
		number = 1486, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Barkless Cult Trial Zone (below Ab'Dendriel).",
	},

	retarget = { every = 4, chance = 20 },
	steady = 95,
	avoids = { "fire", "energy" },

	says = { "Prepare yourself!", "You are not loved by this world!", "Pain and suffering!" },

	loot = {
		{ 3031, chance = 48, count = 199 }, -- gold coin
		{ 25743, chance = 1.54 }, -- bed of nails
		{ 25742, chance = 4.05 }, -- fig leaf
		{ 25744, chance = 0.97 }, -- torn shirt
	},

	resists = { energy = 17, fire = 10, ice = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "earth", damage = { 250, 420 }, chance = 20, range = 7, radius = 4, effect = "green rings", missile = "spear", aim = "target" },
		{ element = "earth", damage = { 0, 150 }, chance = 10, radius = 6, effect = "green rings" },
	},

	armor = 30, defense = 35, mitigation = 0.78,
})
