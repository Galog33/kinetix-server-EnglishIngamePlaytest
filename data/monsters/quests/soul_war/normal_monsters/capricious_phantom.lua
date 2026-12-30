monster("Capricious Phantom", {
	health = 30000, experience = 17230, speed = 240,
	outfit = { look = 1298, head = 81, body = 114, legs = 85, feet = 83 },
	race = "undead",
	corpse = 34121,
	pushes_creatures = false,

	bestiary = {
		number = 1932, class = "undead", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Ebb and Flow.",
	},

	retarget = false,
	distance = 4,

	says = { "I hope you can't swim.", "Troubled Water. Troubled you!", "You should shiver!", "You will leak blood." },

	loot = {
		{ "crystal coin", chance = 88.521 },
		{ "great spirit potion", chance = 70.007, count = 5 },
		{ "blue gem", chance = 10.727 },
		{ "gold ingot", chance = 10.727 },
		{ "capricious heart", chance = 5.79 },
		{ "violet gem", chance = 5.369 },
		{ "capricious robe", chance = 2.679 },
		{ 23529, chance = 2.143 }, -- ring of blue plasma
		{ "fur armor", chance = 1.881 },
		{ "wood cape", chance = 1.607 },
		{ 23542, chance = 1.345 }, -- collar of blue plasma
		{ "glacial rod", chance = 1.072 },
		{ "ornate crossbow", chance = 1.072 },
		{ "stone skin amulet", chance = 0.162 },
		{ "bag you desire", chance = 0.0059 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -10, earth = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "earth", damage = { 850, 1200 }, every = 3, chance = 20, range = 7, radius = 3, effect = "green rings", missile = "poison arrow", aim = "target" },
		{ element = "earth", damage = { 700, 1050 }, chance = 10, length = 6, spread = 4, effect = "green rings" },
		{ element = "ice", damage = { 850, 900 }, every = 3, chance = 20, radius = 3, effect = "ice tornado" },
		{ element = "ice", damage = { 850, 1100 }, every = 3, chance = 20, range = 7, radius = 4, effect = "ice attack", aim = "target" },
		{ "ice chain", damage = { 1100, 1300 }, chance = 15, range = 7 },
	},

	armor = 100, defense = 100, mitigation = 3.92,
})
