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
		{ 3031, chance = 92, count = 90 }, -- gold coin
		{ 237, chance = 14.4 }, -- strong mana potion
		{ 22188, chance = 14 }, -- ogre ear stud
		{ 22191, chance = 11.1 }, -- skull fetish
		{ 22184, chance = 10.5 }, -- shamanic talisman
		{ 22189, chance = 9.93 }, -- ogre nose ring
		{ 22185, chance = 8.53, count = 2 }, -- prickly pear
		{ 11452, chance = 7.66 }, -- broken shamanic staff
		{ 17831, chance = 4.66 }, -- bone fetish
		{ 3030, chance = 3.29, count = 3 }, -- small ruby
		{ 3027, chance = 2.54 }, -- black pearl
		{ 3069, chance = 2.29 }, -- necrotic rod
		{ 2901, chance = 2.05 }, -- waterskin
		{ 3072, chance = 1.68 }, -- wand of decay
		{ "onyx chip", chance = 1.42, count = 2 },
		{ 22194, chance = 1.2, count = 2 }, -- opal
		{ 3114, chance = 1.2 }, -- skull
		{ 22192, chance = 0.717 }, -- shamanic mask
		{ 2965, chance = 0.455, count = 2 }, -- didgeridoo
		{ 22183, chance = 0.3 }, -- ogre scepta
		{ 3002, chance = 0.1 }, -- voodoo doll
	},

	resists = { energy = 20, earth = 100, fire = 20, ice = 20, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 269 }, over_time = { condition = "fire", total = 6, every = 9 } },
		{ element = "fire", damage = { 70, 180 }, chance = 15, range = 7, missile = "poison" },
		{ becomes = { monster = "chicken", lasts = 4 }, chance = 8, range = 7, effect = "blue magic" },
		{ element = "earth", damage = { 15, 120 }, chance = 20, length = 8, effect = "biting plant" },
	},

	armor = 30, defense = 20, mitigation = 1.65,
	defenses = {
		{ heals = { 80, 95 }, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Dworc Fleshhunter", every = 1, chance = 30, most = 1 },
		{ "Terror Bird", every = 1, chance = 30, most = 1 },
	},
})
