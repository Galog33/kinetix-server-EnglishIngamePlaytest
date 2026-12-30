monster("Betrayed Wraith", {
	health = 4200, experience = 3500, speed = 173,
	outfit = { look = 233 },
	race = "undead",
	corpse = 6315,

	bestiary = {
		number = 284, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Pits of Inferno, Helheim, The Inquisition Quest, Roshamuul Prison, Oramond Fury Dungeon",
	},

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 100 },
	flees_below = 300,

	says = { "Rrrah!", "Gnarr!", "Tcharrr!" },

	loot = {
		{ "gold coin", count = 200 },
		{ "platinum coin", count = 8 },
		{ "flask of demonic blood", chance = 65.25 },
		{ "power bolt", chance = 50, count = 15 },
		{ "demonic essence", chance = 19.43 },
		{ "unholy bone", chance = 18.41 },
		{ "ultimate health potion", chance = 15.41 },
		{ "great mana potion", chance = 15, count = 3 },
		{ "small diamond", chance = 11.8, count = 4 },
		{ "assassin star", chance = 10.78, count = 5 },
		{ "soul orb", chance = 10 },
		{ "orichalcum pearl", chance = 8, count = 2 },
		{ "mercenary sword", chance = 1.89 },
		{ "skull helmet", chance = 0.39 },
		{ 6299, chance = 0.39 }, -- death ring
		{ "golden figurine", chance = 0.16 },
		{ "bloody edge", chance = 0.08 },
		{ "stone skin amulet", chance = 0.00639 },
	},

	resists = { energy = 10, earth = 100, fire = 100, ["life drain"] = 100, ice = 50, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ "betrayed wraith skill reducer", chance = 10 },
		{ slows = { by = 0.6, lasts = 3 }, chance = 20, range = 7, effect = "small clouds", missile = "sudden death" },
	},

	armor = 42, defense = 55, mitigation = 2.31,
	defenses = {
		{ heals = { 350, 600 }, chance = 30, effect = "blue magic" },
		{ invisible = 10, chance = 10 },
		{ hastens = { by = 0.46, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
