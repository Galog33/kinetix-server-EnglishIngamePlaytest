monster("Feverish Citizen", {
	health = 125, experience = 30, speed = 73,
	outfit = { look = 425, addons = 2 },
	corpse = 18114,
	pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 719, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "rare",
		places = "Venore.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = {
		"Arrrgh!",
		"I am the king of the world!",
		"Die Ferumbras!",
		"Tigerblood is running through my veins!",
		"You! It's you again!",
		"Stand still you tasty morsel!",
		"<giggle>",
		"Burn heretic! Burn!",
		"Harrr!",
		"This is Venore!",
	},

	loot = {
		{ "gold coin", chance = 30.3, count = 35 },
		{ 3115, chance = 4.92 }, -- bone
		{ "worm", chance = 25.73, count = 3 },
		{ "ominous piece of cloth", chance = 1.66 },
		{ "dubious piece of cloth", chance = 1.72 },
		{ "voluminous piece of cloth", chance = 2.29 },
		{ "obvious piece of cloth", chance = 2.006 },
		{ "ludicrous piece of cloth", chance = 2.06 },
		{ "luminous piece of cloth", chance = 2.29 },
	},

	resists = { physical = -15, energy = -10, earth = 10, fire = -15, ice = 10, holy = 75, death = 10 },

	attacks = {
		{ "melee", damage = { 0, 18 } },
		{ drunk = 3, chance = 15, length = 3, spread = 2, effect = "poison area" },
	},

	armor = 14, defense = 15, mitigation = 0.25,
	defenses = {
		{ becomes = { monster = "bog raider", lasts = 5 }, chance = 1, radius = 3, effect = "green rings" },
	},
})
