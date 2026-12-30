monster("Evil Sheep", {
	health = 350, experience = 240, speed = 78,
	outfit = { look = 14 },
	corpse = 5991,
	pushable = true, prey = false,

	bestiary = {
		number = 555, class = "mammal", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Isle of Evil.",
	},

	retarget = { every = 2, chance = 20 },
	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "Grrrr" },

	loot = {
		{ "gold coin", chance = 79.8, count = 50 },
	},

	resists = { physical = 10, fire = -10, ["life drain"] = 100, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 } },
		{ element = "physical", damage = { 0, 50 }, every = 4, chance = 30, range = 7, missile = "snowball" },
	},

	armor = 18, defense = 35, mitigation = 1.22,
})
