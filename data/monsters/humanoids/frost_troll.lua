monster("Frost Troll", {
	health = 55, experience = 23, speed = 70,
	outfit = { look = 53 },
	corpse = 5998,
	mana = 300, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 53, class = "humanoid", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Ice Islands, Svargrond and Edron.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },

	says = { "Brrr", "Broar!" },

	loot = {
		{ "gold coin", chance = 50.84, count = 12 },
		{ 3130, chance = 8.3 }, -- twigs
		{ "rapier", chance = 15.5 },
		{ "spear", chance = 21.5 },
		{ 3412, chance = 15.85 }, -- wooden shield
		{ "coat", chance = 1.2 },
		{ 3578, chance = 18 }, -- fish
		{ "frosty ear of a troll", chance = 2 },
	},

	resists = { energy = -15, earth = -10, fire = 40, holy = 10, death = -10 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
	},

	armor = 7, defense = 15, mitigation = 0.35,
})
