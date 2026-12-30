monster("Gravedigger", {
	health = 1500, experience = 950, speed = 120,
	outfit = { look = 558 },
	corpse = 18962,

	bestiary = {
		number = 975, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Around the higher level areas of Drefia, including the Drefia Grim Reaper Dungeons and the Drefia Vampire Crypt.",
	},

	flees_below = 200, steady = 70,
	avoids = { "fire", "poison" },

	says = { "High Five!", "scrabble", "Put it there!" },

	loot = {
		{ "gold coin", count = 137 },
		{ "platinum coin", chance = 24.47 },
		{ "unholy bone", chance = 9.57 },
		{ "pile of grave earth", chance = 6.65 },
		{ "safety pin", chance = 6 },
		{ "wand of inferno", chance = 5.59 },
		{ "sudden death rune", chance = 4.91, count = 8 },
		{ "strong mana potion", chance = 3.6, count = 2 },
		{ "strong health potion", chance = 2.26, count = 2 },
		{ "yellow gem", chance = 0.8 },
		{ 6299, chance = 0.8 }, -- death ring
		{ "stone skin amulet", chance = 0.684 },
		{ "skull staff", chance = 0.13 },
		{ "mysterious voodoo skull", chance = 0.1 },
	},

	resists = { energy = 100, earth = -5, fire = -10, ice = 100, holy = -5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 320 }, over_time = { condition = "poison", total = 180, every = 4 } },
		{ element = "mana drain", damage = { 40, 250 }, chance = 10, range = 1, effect = "blue magic" },
		{ element = "death", damage = { 175, 300 }, chance = 15, range = 1, missile = "death" },
		{ drunk = 4, chance = 10, radius = 5, effect = "small clouds" },
	},

	armor = 58, defense = 20, mitigation = 2.67,
	defenses = {
		{ invisible = 10, chance = 15, effect = "red magic" },
		{ heals = { 100, 250 }, chance = 20, effect = "blue magic" },
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
