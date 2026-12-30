monster("Lost Soul", {
	health = 5800, experience = 4000, speed = 190,
	outfit = { look = 232 },
	race = "undead",
	corpse = 6309,

	bestiary = {
		number = 283, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Pits of Inferno, Formorgar Mines, Helheim, Roshamuul Prison and in The Arcanum Part of the Inquisition quest, Oramond Fury Dungeon",
	},

	retarget = { every = 4, chance = 15 },
	prefers = { nearest = 100 },
	flees_below = 425,
	avoids = { "energy" },

	says = { "Mouuuurn meeee!", "Forgive Meee!", "Help meee!" },

	loot = {
		{ "gold coin", count = 198 },
		{ "platinum coin", count = 7 },
		{ "blank rune", chance = 35.25, count = 3 },
		{ "unholy bone", chance = 33.01 },
		{ "soul orb", chance = 15 },
		{ "great mana potion", chance = 14.2, count = 2 },
		{ "black pearl", chance = 12, count = 3 },
		{ "white pearl", chance = 10, count = 3 },
		{ "great health potion", chance = 8.8, count = 2 },
		{ "demonic essence", chance = 7.5 },
		{ 5806, chance = 4.95 }, -- silver goblet
		{ 8896, chance = 3.5 }, -- slightly rusted armor
		{ 6299, chance = 2.17 }, -- death ring
		{ 3039, chance = 1.69 }, -- red gem
		{ "ruby necklace", chance = 1.5 },
		{ "skeleton decoration", chance = 1.25 },
		{ "titan axe", chance = 1 },
		{ "skull staff", chance = 0.85 },
		{ "stone skin amulet", chance = 0.843 },
		{ "tower shield", chance = 0.74 },
		{ "haunted blade", chance = 0.74 },
		{ "skull helmet", chance = 0.17 },
		{ "rusted armor", chance = 0.0024 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 10, earth = 100, fire = 100, ["life drain"] = 100, ice = 50, holy = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 420 } },
		{ element = "death", damage = { 40, 210 }, chance = 10, length = 3, effect = "red magic" },
		{ slows = { by = 0.8, lasts = 4 }, chance = 20, radius = 6, effect = "small clouds" },
	},

	armor = 28, defense = 30, mitigation = 2.54,
})
