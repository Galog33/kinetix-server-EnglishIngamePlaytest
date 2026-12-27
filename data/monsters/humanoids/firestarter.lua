monster("Firestarter", {
	health = 180, experience = 80, speed = 100,
	outfit = { look = 159, head = 94, body = 77, legs = 78, feet = 79 },
	corpse = 18318,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 737, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Shadowthorn, during the Thornfire World Change.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = {
		"DEATH to the FALSE GOD!!",
		"You shall burn in the thornfires!!",
		"DOWN with the followers of the bog!!",
		"Hey, what's that burnt stench... isn't that... YOU?",
		"Set everything on fire!!",
	},
	shouts = { "FIRE!", "BURN!" },

	loot = {
		{ "gold coin", chance = 79, count = 35 },
		{ "longsword", chance = 6 },
		{ "bow", chance = 4 },
		{ "grapes", chance = 20 },
		{ 5921, chance = 0.93 }, -- heaven blossom
		{ "elvish bow", chance = 0.1 },
		{ "flaming arrow", chance = 30, count = 12 },
		{ "elvish talisman", chance = 5 },
		{ 12600, chance = 15.28 }, -- coal
		{ "flintstone", chance = 0.34 },
	},

	resists = { physical = 20, earth = 5, fire = 100, ice = -10, holy = 20, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 15 } },
		{ element = "fire", damage = { 0, 21 }, chance = 15, radius = 1, effect = "explosion hit", missile = "burst arrow", aim = "target" },
		{ leaves = "fire field", chance = 10, radius = 1, missile = "fire", aim = "target" },
	},

	armor = 15, defense = 15, mitigation = 0.51,
})
