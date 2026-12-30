-- ASSUMED(15.40): how often each attack comes, its armor, like the Zevelon Duskbringer.
monster("Arthei", {
	description = "Arthei",
	health = 4200, experience = 4000, speed = 135,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	corpse = 8109,
	prey = false,

	boss = { number = 480, rank = "bane" },

	avoids = { "fire", "energy", "poison" },

	says = {
		"Marziel! Lersatio! Boreth! Come join me in this fight!",
		"Now that you're here, you'll stay forever.",
		"You have no idea who you're messing with.",
		"I don't regret anything.",
		"I will revenge my brothers!",
		"Stupid little human - I'm glad I'm past that pitiful stadium of my life.",
	},

	loot = {
		{ "gold coin", count = 100 },
		{ "blood preservation", chance = 88.5 },
		{ "strong health potion", chance = 19.3 },
		{ 3098, chance = 10.2 }, -- ring of healing
		{ "platinum coin", chance = 9.43, count = 5 },
		{ "vampire shield", chance = 0.41 },
		{ "dreaded cleaver", chance = 0.2 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 50, earth = 100, fire = 20, ice = 10, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 560 } },
		{ element = "life drain", damage = { 80, 160 }, chance = 18, range = 7, effect = "blood", missile = "sudden death" },
		{ element = "physical", damage = { 0, 120 }, chance = 20, range = 7, effect = "explosion hit", missile = "sniper arrow" },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 3, effect = "stun" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 100, 200 }, chance = 15, effect = "blue magic" },
		{ invisible = 5, chance = 10, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Vampire", every = 2, chance = 20, most = 3 },
	},
})
