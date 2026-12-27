monster("Muglex Clan Scavenger", {
	health = 60, experience = 37, speed = 66,
	outfit = { look = 297 },
	corpse = 6002,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3115, chance = 10.82 }, -- bone
		{ 3337, chance = 11.86 }, -- bone club
		{ 3267, chance = 30.41 }, -- dagger
		{ 3578, chance = 16.75, count = 3 }, -- fish
		{ 3031, count = 12 }, -- gold coin
		{ 3361, chance = 7.99 }, -- leather armor
		{ 3355, chance = 7.99 }, -- leather helmet
		{ 3120, chance = 9.02 }, -- mouldy cheese
		{ 3294, chance = 11.86 }, -- short sword
		{ 3462, chance = 15.21 }, -- small axe
		{ 1781, chance = 22.42, count = 2 }, -- small stone
	},

	attacks = {
		{ "melee", skill = 10, attack = 10 },
		{ element = "physical", damage = { 0, 22 }, chance = 13, range = 7, missile = "spear" },
		{ element = "life drain", damage = { 20, 30 }, chance = 3, range = 1, effect = "death area", missile = "death" },
	},

	armor = 2, defense = 4,
	defenses = {
		{ heals = { 10, 20 }, chance = 1, effect = "blue magic" },
		{ hastens = { by = 0.14, lasts = 4 }, chance = 5, effect = "energy hit" },
	},
})
