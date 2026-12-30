monster("Enraged Squirrel", {
	health = 35, experience = 15, speed = 150,
	outfit = { look = 274 },
	corpse = 276,
	mana = 220, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 2,

	says = { "Chchch" },

	loot = {
		{ 836, chance = 2.68 }, -- walnut
		{ 841, chance = 0.96 }, -- peanut. ASSUMED(15.40): the chance
	},

	attacks = {
		{ "melee", skill = 10, attack = 10 },
	},

	armor = 1, defense = 5,
})
