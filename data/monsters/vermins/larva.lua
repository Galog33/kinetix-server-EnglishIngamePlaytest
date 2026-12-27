monster("Larva", {
	health = 70, experience = 44, speed = 62,
	outfit = { look = 82 },
	race = "venom",
	corpse = 6023,
	mana = 355, summonable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 82, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Larva Caves, Ankrahmun Tombs, Lions Rock, Gardens of Night (unreachable)",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 63, count = 15 },
		{ "meat", chance = 14.666 },
	},

	resists = { energy = 10, earth = 100, fire = -10, ice = -5 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 35 }, over_time = { condition = "poison", total = 15, every = 4 } },
	},

	armor = 5, defense = 10, mitigation = 0.28,
})
