monster("Nightstalker", {
	description = "a Nightstalker",
	health = 700, experience = 500, speed = 130,
	outfit = { look = 320 },
	race = "undead",
	corpse = 9001,

	bestiary = {
		number = 520, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Cemetery Quarter, Vengoth Castle, Vandura Mountain, Robson Isle.",
	},

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	says = {
		"The sunlight is so depressing.",
		"Come with me, my child.",
		"I've been in the shadow under your bed last night.",
		"You never know what hides in the night.",
		"I remember your face - and I know where you sleep.",
		"Only the sweetest and cruelest dreams for you, my love.",
	},

	loot = {
		{ 3007, chance = 1.03 }, -- crystal ring
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 10 },
		{ "platinum amulet", chance = 0.121 },
		{ "boots of haste", chance = 0.121 },
		{ "protection amulet", chance = 0.847 },
		{ "shadow herb", chance = 4.761 },
		{ "haunted blade", chance = 0.318 },
		{ "chaos mace", chance = 0.121 },
		{ "strong mana potion", chance = 1.612 },
		{ "spirit cloak", chance = 0.52 },
		{ "crystal of balance", chance = 0.127 },
	},

	resists = { physical = -5, energy = -5, ice = 20, holy = 20, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 90 }, over_time = { condition = "poison", total = 80, every = 4 } },
		{ element = "life drain", damage = { 60, 170 }, chance = 20, range = 7, effect = "holy area" },
		{ "nightstalker paralyze", chance = 15, range = 7 },
	},

	armor = 40, defense = 15, mitigation = 1.18,
	defenses = {
		{ hastens = { by = 0.24, lasts = 5 }, chance = 15, effect = "red magic" },
		{ invisible = 10, chance = 10, effect = "yellow rings" },
		{ becomes = { monster = "nightstalker", lasts = 4 }, every = 5, chance = 10 },
		{ becomes = { monster = "werewolf", lasts = 4 }, every = 5, chance = 10 },
		{ becomes = { monster = "the count", lasts = 4 }, every = 5, chance = 10 },
		{ becomes = { monster = "grim reaper", lasts = 4 }, every = 5, chance = 10 },
		{ becomes = { monster = "tarantula", lasts = 4 }, every = 5, chance = 10 },
		{ becomes = { monster = "ferumbras", lasts = 4 }, every = 5, chance = 1 },
	},
})
