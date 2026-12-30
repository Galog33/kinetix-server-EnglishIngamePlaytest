monster("Energetic Book", {
	health = 18500, experience = 12034, speed = 220,
	outfit = { look = 1061, head = 15, body = 91, legs = 85 },
	race = "ink",
	corpse = 28778,

	bestiary = {
		number = 1665, class = "inkborn", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Secret Library (energy section).",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	avoids = { "poison" },

	says = { "Flood the room with curious energy!", "zup zup zup zuuuuup!" },

	loot = {
		{ "platinum coin", count = 28 },
		{ 28570, chance = 60.3, count = 7 }, -- glowing rune
		{ 28569, chance = 45.3, count = 8 }, -- book page
		{ "ultimate mana potion", chance = 15.6 },
		{ 28566, chance = 12.8 }, -- silken bookmark
		{ "energy ball", chance = 11.4 },
		{ "ultimate health potion", chance = 10 },
		{ "lightning headband", chance = 3.17 },
		{ "lightning pendant", chance = 2.56 },
		{ "wand of defiance", chance = 1.82 },
		{ "lightning legs", chance = 1.71 },
		{ "lightning boots", chance = 1.59 },
		{ "spellweaver's robe", chance = 0.826 },
		{ "haunted blade", chance = 0.55 },
		{ "might ring", chance = 0.5 },
	},

	resists = { energy = 100, earth = -10, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 100, 200 } },
		{ element = "energy", damage = { 200, 680 }, chance = 14, range = 7, missile = "energy" },
		{ element = "energy", damage = { 200, 505 }, chance = 40, radius = 3, effect = "energy area" },
		{ element = "physical", damage = { 200, 700 }, every = 1.5, chance = 30, length = 8, effect = "stun" },
	},

	armor = 82, defense = 40, mitigation = 3.45,
})
