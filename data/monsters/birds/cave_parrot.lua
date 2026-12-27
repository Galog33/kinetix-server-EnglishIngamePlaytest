monster("Cave Parrot", {
	health = 30, experience = 0, speed = 160,
	outfit = { look = 217 },
	corpse = 6056,
	mana = 250, convinceable = true, pushable = true, hostile = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 1307, class = "bird", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Desecrated Glade",
	},

	retarget = { every = 2, chance = 10 },
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 10, attack = 5 },
	},

	armor = 2, defense = 6, mitigation = 0.15,
})
