monster("Dwarf", {
	health = 90, experience = 45, speed = 85,
	outfit = { look = 69 },
	corpse = 6007,
	mana = 320, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 69, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Kazordoon Dwarf Mines, Dwarf Bridge, deep Elvenbane, Tiquanda Dwarf Cave, Cormaya Dwarf Cave, Island of Destiny (Knights area), Beregar.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Hail Durin!" },

	loot = {
		{ "gold coin", chance = 35, count = 8 },
		{ 3097, chance = 0.1 }, -- dwarven ring
		{ "axe", chance = 15 },
		{ "hatchet", chance = 25 },
		{ "studded armor", chance = 8 },
		{ "copper shield", chance = 10 },
		{ 3456, chance = 10 }, -- pick
		{ 3505, chance = 8 }, -- letter
		{ "leather legs", chance = 10 },
		{ "white mushroom", chance = 50 },
		{ "iron ore", chance = 0.7 },
	},

	resists = { earth = 10, fire = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 8, defense = 10, mitigation = 0.36,
})
