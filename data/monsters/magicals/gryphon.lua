monster("Gryphon", {
	health = 3200, experience = 1000, speed = 160,
	outfit = { look = 1220, addons = 1 },
	corpse = 31398,
	pushes_creatures = false,

	bestiary = {
		number = 1819, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Kilmaresh Mountains",
	},

	retarget = { every = 2, chance = 5 },
	flees_below = 10,
	prefers = { nearest = 100 },

	says = { "Don't touch our hatchlings!", "SHRIEK", "Why do you disturb our peace?" },

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "holy", damage = { 250, 450 }, chance = 13, radius = 3, effect = "holy area" },
		{ element = "fire", damage = { 200, 300 }, chance = 10, length = 3, effect = "burning" },
	},

	armor = 76, defense = 76, mitigation = 3.5,
})
