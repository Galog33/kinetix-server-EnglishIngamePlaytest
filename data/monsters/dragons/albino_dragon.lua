-- ASSUMED(15.40): speed and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Albino Dragon", {
	health = 5000, experience = 2250, speed = 140,
	outfit = { look = 1683 },
	corpse = 44178,
	prey = false,

	bestiary = {
		number = 2416, class = "dragon", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Unknown.",
	},

	says = { "GNARRRRL!", "GRRRRAAAWRR!", "FCHHHH!", "RAWWWRRG!" },

	loot = {
		{ 3031, chance = 97.3, count = 176 }, -- gold coin
		{ "dragon ham", chance = 54.05, count = 2 },
		{ 3035, chance = 37.84, count = 3 }, -- platinum coin
		{ 3450, chance = 27.03, count = 6 }, -- power bolt
		{ "royal spear", chance = 16.22, count = 3 },
		{ 3051, chance = 8.11 }, -- energy ring
		{ "golden mug", chance = 8.11 },
		{ "green mushroom", chance = 6.76 },
		{ 2821, chance = 5.41 }, -- book
		{ "small sapphire", chance = 2.7 },
		{ "strong health potion", chance = 2.7 },
		{ "fire sword", chance = 2.2 }, -- ASSUMED(15.40): the chance
		{ "life crystal", chance = 1.35 },
		{ 44157, chance = 1 }, -- albino dragon leather. ASSUMED(15.40): the chance
		{ "tower shield", chance = 0.97 }, -- ASSUMED(15.40): the chance
		{ "royal helmet", chance = 0.91 }, -- ASSUMED(15.40): the chance
		{ "strange helmet", chance = 0.81 }, -- ASSUMED(15.40): the chance
		{ "dragon slayer", chance = 0.77 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 20, earth = 80, fire = 100, ice = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "fire", damage = { 150, 200 }, chance = 20, range = 7, radius = 3, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 10, range = 7, radius = 1, missile = "fire", aim = "target" },
		{ element = "fire", damage = { 200, 300 }, chance = 15, length = 8, spread = 3, effect = "fire area" },
	},

	armor = 35, defense = 35, mitigation = 2.09,
	defenses = {
		{ heals = { 75, 125 }, chance = 10, effect = "blue magic" },
	},
})
