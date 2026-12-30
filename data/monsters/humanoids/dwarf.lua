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
		{ "white mushroom", chance = 50 },
		{ "gold coin", chance = 35, count = 8 },
		{ "hatchet", chance = 25 },
		{ "axe", chance = 15 },
		{ "copper shield", chance = 10 },
		{ 3456, chance = 10 }, -- pick
		{ "leather legs", chance = 10 },
		{ "studded armor", chance = 8 },
		{ 3505, chance = 8 }, -- letter
		{ 3097, chance = 0.1 }, -- dwarven ring
		{ "iron ore", chance = 0.0856 },
	},

	resists = { earth = 10, fire = -5, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 8, defense = 10, mitigation = 0.56,
})
