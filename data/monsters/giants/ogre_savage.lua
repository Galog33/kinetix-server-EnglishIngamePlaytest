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
		{ 22188, chance = 19.5 }, -- ogre ear stud
		{ 22189, chance = 18 }, -- ogre nose ring
		{ 236, chance = 15 }, -- strong health potion
		{ 22191, chance = 9.62 }, -- skull fetish
		{ 3598, chance = 8.2, count = 5 }, -- cookie
		{ 3078, chance = 6.55 }, -- mysterious fetish
		{ 8016, chance = 3.56, count = 2 }, -- jalapeno pepper
		{ 22193, chance = 3.2, count = 2 }, -- onyx chip
		{ 9057, chance = 3.19, count = 2 }, -- small topaz
		{ 3030, chance = 2.98, count = 3 }, -- small ruby
		{ 22194, chance = 2.11, count = 2 }, -- opal
		{ 3279, chance = 1.46 }, -- war hammer
		{ "ogre choppa", chance = 1 },
		{ 7439, chance = 0.493 }, -- berserk potion
		{ 22192, chance = 0.3 }, -- shamanic mask
		{ "dreaded cleaver", chance = 0.0154 },
	},

	resists = { energy = -10, earth = 100, fire = 20, ice = 20, holy = 50, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 32, defense = 20, mitigation = 1.87,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},
})
