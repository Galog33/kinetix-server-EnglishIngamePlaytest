monster("Winter Wolf", {
	health = 30, experience = 20, speed = 85,
	outfit = { look = 52 },
	corpse = 5997,
	pushes_items = false, pushable = true, mana = 260, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 52, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Ice Islands.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Yoooohhuuuu!" },

	loot = {
		{ "meat", chance = 30, count = 2 },
		{ "winter wolf fur", chance = 10 },
	},

	resists = { energy = -5, fire = 10, ice = 20, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
	},

	armor = 2, defense = 5, mitigation = 0.24,
})
