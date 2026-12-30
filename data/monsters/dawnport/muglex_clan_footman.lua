monster("Muglex Clan Footman", {
	health = 30, experience = 24, speed = 60,
	outfit = { look = 61 },
	corpse = 6002,
	illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 1067, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "uncommon",
		places = "Dawnport.",
	},
	prey = false,

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Take that!", "Hiyahh!!" },

	loot = {
		{ 3031, count = 6 }, -- gold coin
		{ "health potion", chance = 18.6 },
		{ 3267, chance = 17.04 }, -- dagger
		{ 3578, chance = 13.9 }, -- fish
		{ 3294, chance = 9.72 }, -- short sword
		{ 3337, chance = 9.44 }, -- bone club
		{ 3462, chance = 7.75 }, -- small axe
		{ 21470, chance = 6.7, count = 14 }, -- simple arrow
		{ "poison arrow", chance = 6.28, count = 4 },
		{ 3361, chance = 6.06 }, -- leather armor
		{ 1781, chance = 5.91 }, -- small stone
		{ 3355, chance = 2.68 }, -- leather helmet
		{ 3115, chance = 1.41 }, -- bone
		{ "axe", chance = 1.34 },
		{ 11539, chance = 1.13 }, -- goblin ear
		{ 3120, chance = 0.85 }, -- mouldy cheese
		{ "brass legs", chance = 0.792 },
		{ "ranger's cloak", chance = 0.528 },
		{ 3059, chance = 0.227 }, -- spellbook
		{ "plain monk robe", chance = 0.126 },
	},

	resists = { earth = -10, holy = 20, death = -10 },
	attacks = {
		{ "melee", skill = 10, attack = 10 },
		{ element = "physical", damage = { 0, 22 }, chance = 8, range = 7, missile = "small stone" },
	},

	armor = 0, defense = 4, mitigation = 0.04,
})
