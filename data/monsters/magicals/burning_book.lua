monster("Burning Book", {
	health = 18000, experience = 13200, speed = 220,
	outfit = { look = 1061, head = 79, body = 113, legs = 78, feet = 112 },
	race = "ink",
	corpse = 28754,

	bestiary = {
		number = 1663, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (fire section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },

	loot = {
		{ "platinum coin", chance = 89.96, count = 28 },
		{ "book page", chance = 3, count = 7 },
		{ "demonic essence", chance = 3, count = 5 },
		{ "flask of demonic blood", chance = 3, count = 3 },
		{ "small amethyst", chance = 2, count = 4 },
		{ 3307, chance = 3 }, -- scimitar
		{ "silken bookmark", chance = 2, count = 2 },
		{ "magma coat", chance = 2 },
		{ "guardian shield", chance = 1.5 },
		{ "soul orb", chance = 3, count = 4 },
		{ "necrotic rod", chance = 3 },
		{ "magma monocle", chance = 1.5 },
		{ 6299, chance = 1.2 }, -- death ring
		{ 3049, chance = 1.8 }, -- stealth ring
		{ "shadow sceptre", chance = 8.99 },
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

	armor = 82, defense = 33, mitigation = 2.16,
})
