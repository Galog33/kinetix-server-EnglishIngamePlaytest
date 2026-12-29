monster("Muglex Clan Footman", {
	health = 50, experience = 25, speed = 60,
	outfit = { look = 61 },
	corpse = 6002,
	illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 1067, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "uncommon",
		places = "Dawnport.",
	},
	prey = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3115, chance = 1.41 }, -- bone
		{ 3337, chance = 9.44 }, -- bone club
		{ 3267, chance = 17.04 }, -- dagger
		{ 3578, chance = 159.2, count = 2 }, -- fish
		{ 11539, chance = 1.13 }, -- goblin ear
		{ 3031, count = 6 }, -- gold coin
		{ 3361, chance = 6.06 }, -- leather armor
		{ 3355, chance = 2.68 }, -- leather helmet
		{ 3120, chance = 0.85 }, -- mouldy cheese
		{ 3294, chance = 9.72 }, -- short sword
		{ 3462, chance = 7.75 }, -- small axe
		{ 1781, chance = 15.21 }, -- small stone
	},

	attacks = {
		{ "melee", skill = 10, attack = 10 },
		{ element = "physical", damage = { 0, 22 }, chance = 8, range = 7, missile = "small stone" },
	},

	armor = 2, defense = 4,
})
