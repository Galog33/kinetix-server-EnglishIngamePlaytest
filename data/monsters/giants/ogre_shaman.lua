monster("Ogre Shaman", {
	health = 800, experience = 625, speed = 105,
	outfit = { look = 859 },
	corpse = 22139,

	bestiary = {
		number = 1163, class = "giant", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Krailos Steppe.",
	},

	distance = 4,
	avoids = { "fire", "energy" },

	says = {
		"Stay here, soul food!",
		"You more delicate than clomp!",
		"The spirits hunger!",
		"A sacrifice for Great Hunger!",
	},

	loot = {
		{ 3031, chance = 92, count = 130 }, -- gold coin
		{ 22194, chance = 1.2, count = 3 }, -- opal
		{ 22185, chance = 6.2, count = 2 }, -- prickly pear
		{ 3030, chance = 2.2, count = 2 }, -- small ruby
		{ 3027, chance = 1.2, count = 2 }, -- black pearl
		{ 17831, chance = 3.2 }, -- bone fetish
		{ 11452, chance = 1.2 }, -- broken shamanic staff
		{ 3069, chance = 0.8 }, -- necrotic rod
		{ 22188, chance = 3.2 }, -- ogre ear stud
		{ 22189, chance = 2.2 }, -- ogre nose ring
		{ 22184, chance = 1.2 }, -- shamanic talisman
		{ 3114, chance = 1.2 }, -- skull
		{ 22191, chance = 1.2 }, -- skull fetish
		{ 237, chance = 1, count = 3 }, -- strong mana potion
		{ 3072, chance = 0.6 }, -- wand of decay
		{ 2901, chance = 0.5 }, -- waterskin
		{ 22183, chance = 0.3 }, -- ogre scepta
		{ 22192, chance = 0.3 }, -- shamanic mask
		{ 3002, chance = 0.1 }, -- voodoo doll
		{ 2965, chance = 0.1, count = 2 }, -- didgeridoo
	},

	resists = { energy = 20, earth = 100, fire = 20, ice = 20, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
		{ becomes = { monster = "chicken", lasts = 4 }, chance = 8, range = 7, effect = "blue magic" },
		{ element = "earth", damage = { 15, 120 }, chance = 20, length = 8, effect = "biting plant" },
	},

	armor = 30, defense = 20, mitigation = 1.04,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Dworc Fleshhunter", every = 1, chance = 30, most = 1 },
		{ "Terror Bird", every = 1, chance = 30, most = 1 },
	},
})
