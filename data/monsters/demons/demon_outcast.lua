monster("Demon Outcast", {
	health = 6900, experience = 6200, speed = 148,
	outfit = { look = 590 },
	corpse = 20215,

	bestiary = {
		number = 1019, class = "demon", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Roshamuul Prison.",
	},

	avoids = { "energy" },

	says = {
		"Back in the evil business!",
		"This prison break will have casualties!",
		"At last someone to hurt",
		"No one will imprison me again!",
	},

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", count = 6 },
		{ "fire mushroom", chance = 20.6, count = 6 },
		{ "ultimate health potion", chance = 20.5, count = 3 },
		{ "great mana potion", chance = 18, count = 2 },
		{ "small ruby", chance = 12, count = 5 },
		{ "small diamond", chance = 10, count = 5 },
		{ "small sapphire", chance = 10, count = 5 },
		{ "small emerald", chance = 10, count = 5 },
		{ "small topaz", chance = 9.3, count = 5 },
		{ "assassin star", chance = 8.34, count = 10 },
		{ 3098, chance = 3 }, -- ring of healing
		{ "giant sword", chance = 2 },
		{ 3049, chance = 1.3 }, -- stealth ring
		{ "ice rapier", chance = 0.865 },
		{ "crusader helmet", chance = 0.74 },
		{ "crown shield", chance = 0.74 },
		{ "might ring", chance = 0.663 },
		{ "platinum amulet", chance = 0.651 },
		{ "devil helmet", chance = 0.546 },
		{ 5906, chance = 0.517 }, -- demon dust
		{ "cluster of solace", chance = 0.464 },
		{ "demon shield", chance = 0.444 },
		{ "crown armor", chance = 0.283 },
		{ "demonrage sword", chance = 0.0847 },
	},

	resists = { physical = 15, energy = -8, earth = 40, fire = 100, ice = 5, holy = -6, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "energy", damage = { 250, 450 }, chance = 10, length = 6, effect = "purple energy" },
		{ element = "energy", damage = { 350, 550 }, chance = 10, length = 8, effect = "yellow energy" },
		{ element = "energy", damage = { 100, 250 }, chance = 20, radius = 3, effect = "energy hit", aim = "target" },
		{ "demon outcast skill reducer", chance = 10, range = 5 },
		{ element = "mana drain", damage = { 80, 150 }, chance = 10, radius = 4, effect = "green magic" },
	},

	armor = 49, defense = 40, mitigation = 2.54,
	defenses = {
		{ heals = { 250, 425 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "energy elemental", chance = 10 },
	},
})
