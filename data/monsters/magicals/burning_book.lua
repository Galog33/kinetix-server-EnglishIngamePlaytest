monster("Burning Book", {
	health = 18000, experience = 13200, speed = 220,
	outfit = { look = 1061, head = 79, body = 113, legs = 78, feet = 112 },
	race = "ink",
	corpse = 28754,

	bestiary = {
		number = 1663, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (fire section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	says = { "Your game is over!", "rooshhhhh roooshhhh!" },

	loot = {
		{ "platinum coin", chance = 61.5, count = 28 },
		{ "book page", chance = 49, count = 4 },
		{ "flask of demonic blood", chance = 41.8, count = 3 },
		{ "silken bookmark", chance = 19.7 },
		{ "demonic essence", chance = 18.9 },
		{ "magma coat", chance = 11.9 },
		{ "guardian shield", chance = 9.36 },
		{ "small amethyst", chance = 5.45, count = 7 },
		{ "soul orb", chance = 5.14 },
		{ 3307, chance = 4.44 }, -- scimitar
		{ "necrotic rod", chance = 3 },
		{ 6299, chance = 2.31 }, -- death ring
		{ "magma monocle", chance = 1.5 },
		{ 3049, chance = 0.768 }, -- stealth ring
		{ "shadow sceptre", chance = 0.409 },
	},

	resists = { fire = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 700 } },
		{ element = "fire", damage = { 500, 780 }, every = 1, chance = 15, range = 7, effect = "burning", missile = "flaming arrow" },
		{ element = "physical", damage = { 500, 900 }, every = 1.5, chance = 12, radius = 3, effect = "explosion" },
		{ element = "life drain", damage = { 400, 850 }, chance = 10, length = 5, effect = "red magic" },
		{ element = "fire", damage = { 400, 775 }, chance = 12, radius = 3, effect = "burning" },
	},

	armor = 82, defense = 33, mitigation = 3.45,
})
