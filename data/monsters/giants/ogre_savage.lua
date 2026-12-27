monster("Ogre Savage", {
	health = 1400, experience = 950, speed = 110,
	outfit = { look = 858 },
	corpse = 22147,

	bestiary = {
		number = 1162, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Krailos Steppe.",
	},

	avoids = { "fire", "energy" },

	says = { "You tasty!", "Must! Chop! Food! Raahh!" },
	shouts = { "UGGA UGGA!!" },

	loot = {
		{ 3031, chance = 92, count = 130 }, -- gold coin
		{ 22193, chance = 3.2, count = 2 }, -- onyx chip
		{ 22194, chance = 3.2, count = 3 }, -- opal
		{ 3598, chance = 2.2, count = 7 }, -- cookie
		{ 8016, chance = 1.2, count = 2 }, -- jalapeno pepper
		{ 9057, chance = 1.2, count = 2 }, -- small topaz
		{ 3030, chance = 1.2, count = 2 }, -- small ruby
		{ 7439, chance = 1.2 }, -- berserk potion
		{ 3078, chance = 2.2 }, -- mysterious fetish
		{ 22188, chance = 1.2 }, -- ogre ear stud
		{ 22189, chance = 1.2 }, -- ogre nose ring
		{ 22191, chance = 1.2 }, -- skull fetish
		{ 236, chance = 2.2, count = 3 }, -- strong health potion
		{ 3279, chance = 0.6 }, -- war hammer
		{ 22192, chance = 0.3 }, -- shamanic mask
	},

	resists = { energy = -10, earth = 100, fire = 20, ice = 20, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 32, defense = 20, mitigation = 1.18,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
