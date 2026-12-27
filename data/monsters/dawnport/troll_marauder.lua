monster("Troll Marauder", {
	health = 70, experience = 40, speed = 60,
	outfit = { look = 281 },
	corpse = 861,
	mana = 350, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15, steady = 95,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 21470, chance = 5.19, count = 3 }, -- simple arrow
		{ 9689, chance = 2.6 }, -- bunch of troll hair
		{ 3031, count = 8 }, -- gold coin
		{ 3552, chance = 5.19 }, -- leather boots
		{ 3577, chance = 24.68 }, -- meat
		{ 3054, chance = 1.3 }, -- silver amulet
		{ 3277, chance = 25.97 }, -- spear
		{ 3336, chance = 10.39 }, -- studded club
		{ 3378, chance = 9.09 }, -- studded armor
		{ 11515, chance = 5.19 }, -- trollroot
		{ 3412, chance = 11.69 }, -- wooden shield
	},

	resists = { physical = -15, energy = 10, fire = 10, ice = 10, holy = 10, death = -10 },

	attacks = {
		{ "melee", skill = 10, attack = 25 },
	},

	armor = 8, defense = 4,
})
