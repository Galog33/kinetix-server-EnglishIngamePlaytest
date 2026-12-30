monster("Arachir the Ancient One", {
	description = "Arachir the Ancient One",
	health = 1600, experience = 1800, speed = 143,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	corpse = 8109,
	reward_boss = true,

	boss = { number = 478, rank = "nemesis" },

	retarget = { every = 5, chance = 10 },

	says = {
		"I was the shadow that haunted the cradle of humanity!",
		"Your worthles existence will nourish something greater!",
		"I exist since eons and you want to defy me?",
		"Can you feel the passage of time, mortal?",
	},

	loot = {
		{ 3031, count = 98 }, -- gold coin
		{ 8192 }, -- vampire lord token
		{ 3035, chance = 50, count = 5 }, -- platinum coin
		{ 236, chance = 10 }, -- strong health potion
		{ 3114, chance = 10 }, -- skull
		{ 3027, chance = 8.98 }, -- black pearl
		{ 3434, chance = 6.3 }, -- vampire shield
		{ "blood preservation", chance = 5 }, -- ASSUMED(15.40): the chance
		{ 3098, chance = 3 }, -- ring of healing. ASSUMED(15.40): the chance
		{ 7416, chance = 1.2 }, -- bloody edge
	},

	resists = { physical = 1, energy = 5, earth = 100, fire = -1, ice = 5, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 95 },
		{ element = "death", damage = { 120, 300 }, every = 9, radius = 3, effect = "death area" },
		{ element = "death", damage = { 0, 120 }, every = 1, chance = 12, effect = "death area", missile = "sudden death" },
	},

	armor = 30, defense = 30, mitigation = 1.66,
	defenses = {
		{ heals = { 100, 235 }, every = 1, chance = 12, effect = "blue magic" },
		{ invisible = 10, every = 3, chance = 25, effect = "blue magic" },
		{ becomes = { monster = "bat", lasts = 4 }, every = 4.5, chance = 30 },
	},

	summons = {
		most = 2,
		{ "Lich", every = 9 },
	},
})
