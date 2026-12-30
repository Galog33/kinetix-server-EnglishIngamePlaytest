monster("Sheep", {
	health = 20, experience = 0, speed = 58,
	outfit = { look = 14 },
	corpse = 5991,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 14, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "In Rookgaard Sheep field, Greenshore and other farms like the one in Thais, east of Carlin. They can also be found wandering the fields of Edron, and some can be found along with a Black Sheep with the Hunter in Femor Hills.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = { "Maeh" },

	loot = {
		{ "meat", chance = 70, count = 4 },
		{ "wool", chance = 1 },
	},

	resists = { fire = -5 },

	attacks = {
		{ "melee", damage = { 0, 1 } },
	},

	armor = 1, defense = 5, mitigation = 0.08,
})
