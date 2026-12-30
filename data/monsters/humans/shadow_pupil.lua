monster("Shadow Pupil", {
	health = 450, experience = 410, speed = 85,
	outfit = { look = 551 },
	corpse = 18937,

	bestiary = {
		number = 960, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Drefia.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = {
		"When I'm finished with you, you'll be a shadow of your former self.",
		"Come forth from the shadows, my minions...",
		"The shadows follow your every step...",
		"The shadows will swallow you...",
	},

	loot = {
		{ "gold coin", count = 64 },
		{ "boots of haste", chance = 0.06 },
		{ "clerical mace", chance = 0.29 },
		{ "mystic turban", chance = 0.58 },
		{ "brown mushroom", chance = 5.17 },
		{ "strong mana potion", chance = 0.47 },
		{ "spellbook of enlightenment", chance = 0.29 },
		{ "book of necromantic rituals", chance = 6.92 },
		{ "horoscope", chance = 15 },
		{ "incantation notes", chance = 9.13 },
		{ "pieces of magic chalk", chance = 4.3 },
	},

	resists = { physical = -5, energy = 10, earth = 100, fire = -5, drown = 100, ice = 20, holy = -5, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 70 }, over_time = { condition = "poison", total = 90, every = 4 } },
		{ element = "death", damage = { 60, 80 }, chance = 20, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 30, 60 }, chance = 15, radius = 3, effect = "death area" },
	},

	armor = 32, defense = 25, mitigation = 1.65,

	summons = {
		most = 4,
		{ "Skeleton", chance = 10 },
		{ "Ghost", chance = 5 },
	},
})
