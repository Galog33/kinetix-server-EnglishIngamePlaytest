monster("Diblis the Fair", {
	description = "Diblis The Fair",
	health = 1500, experience = 1800, speed = 140,
	outfit = { look = 287, addons = 2 },
	race = "undead",
	corpse = 8109,
	reward_boss = true,

	boss = { number = 477, rank = "nemesis" },

	retarget = { every = 5, chance = 10 },

	says = {
		"Not in my face you barbarian!",
		"I envy you to be slain by someone as beautiful as me.",
		"I will drain your ugly corpses of the last drop of blood.",
		"My brides will feast on your souls!",
	},

	loot = {
		{ "gold coin" },
		{ "vampire lord token" },
		{ "blood preservation", chance = 94 },
		{ "vampire shield", chance = 22 },
		{ "strong health potion", chance = 18 },
		{ "platinum coin", chance = 12, count = 5 },
		{ 3098, chance = 12 }, -- ring of healing
		{ 3114, chance = 12 }, -- skull
		{ "black pearl", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ "spellbook of lost souls", chance = 2 },
	},

	resists = { physical = 40, earth = 100, ["life drain"] = 100, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 95 },
		{ element = "death", damage = { 0, 155 }, every = 1, chance = 12, effect = "death area", missile = "sudden death" },
	},

	armor = 30, defense = 30,
	defenses = {
		{ heals = { 100, 235 }, every = 1, chance = 12, effect = "blue magic" },
		{ invisible = 10, every = 3, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 3,
		{ "Banshee", every = 4.5, chance = 50 },
	},
})
