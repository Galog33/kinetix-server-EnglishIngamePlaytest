monster("Thieving Squirrel", {
	health = 55, experience = 15, speed = 500,
	outfit = { look = 274 },
	corpse = 276,
	mana = 220, summonable = true, convinceable = true, illusionable = true, hostile = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 55, steady = 95,
	avoids = { "fire", "energy", "poison" },

	says = { "Chchch" },

	loot = {
		{ 9843 }, -- flask with beaver bait
		{ 841, chance = 4.55 }, -- peanut
	},

	immune = { "paralysis", "invisibility" },

	armor = 5, defense = 5, mitigation = 0.16,
	defenses = {
		{ invisible = 10, chance = 10, effect = "blue magic" },
	},
})
