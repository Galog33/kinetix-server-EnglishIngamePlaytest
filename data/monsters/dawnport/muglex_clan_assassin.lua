monster("Muglex Clan Assassin", {
	health = 75, experience = 48, speed = 70,
	outfit = { look = 296 },
	corpse = 6002,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 1078, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "uncommon",
		places = "Dawnport.",
	},
	prey = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3115, chance = 10.76 }, -- bone
		{ 3337, chance = 4.89 }, -- bone club
		{ 3267, chance = 18.09 }, -- dagger
		{ 3578, chance = 11, count = 2 }, -- fish
		{ 3031, count = 18 }, -- gold coin
		{ 3361, chance = 6.46 }, -- leather armor
		{ 3355, chance = 8.07 }, -- leather helmet
		{ 3120, chance = 6.85 }, -- mouldy cheese
		{ 3294, chance = 9.78 }, -- short sword
		{ 3462, chance = 9.54 }, -- small axe
		{ 1781, chance = 11.98, count = 3 }, -- small stone
		{ 3378, chance = 1.71 }, -- studded armor
	},

	attacks = {
		{ "melee", skill = 10, attack = 15 },
		{ drunk = 3, chance = 11, effect = "poison area", missile = "poison" },
		{ element = "physical", damage = { 0, 30 }, chance = 9, range = 6, missile = "throwing knife" },
	},

	armor = 3, defense = 5,
	defenses = {
		{ invisible = 10, chance = 11, effect = "blue magic" },
		{ hastens = { by = 0.145, lasts = 4 }, chance = 10, effect = "red magic" },
	},
})
