monster("Iks Yapunac", {
	health = 3125, experience = 2340, speed = 120,
	outfit = { look = 1702 },
	corpse = 44447,

	bestiary = {
		number = 2437, class = "undead", kills = { 100, 500, 2500 }, points = 50, stars = 4,
		places = "Iksupan Waterways",
	},

	prefers = { nearest = 100 },

	says = { "MIT-MAH!", "Grrrmh...", "CHAHAAAR!!!" },

	loot = {
		{ "platinum coin", count = 10 },
		{ "gold coin", count = 50 },
		{ 281, chance = 14.83 }, -- giant shimmering pearl
		{ "great health potion", chance = 14.53 },
		{ "yapunac dagger", chance = 13.8 },
		{ "tiger eye", chance = 4.82 },
		{ "green crystal splinter", chance = 4.19 },
		{ "brown crystal splinter", chance = 4.16 },
		{ "opal", chance = 3.45, count = 2 },
		{ "gearwheel chain", chance = 3.15 },
		{ "onyx chip", chance = 2.49 },
		{ "ritual tooth", chance = 2.41 },
		{ "spiked squelcher", chance = 1.7 },
		{ 11514, chance = 1.5 }, -- colorful feather
		{ "ancient iks ritual chalice", chance = 0.175 },
		{ "stone skin amulet", chance = 0.0825 },
	},

	resists = { physical = 15, energy = -10, earth = 10, fire = 10, ice = -5, holy = 15, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 }, effect = "purple energy" },
		{ "iksyapunacwave", damage = { 175, 300 }, chance = 20 },
		{ element = "death", damage = { 140, 260 }, chance = 17, range = 5, effect = "death area" },
	},

	armor = 45, defense = 45, mitigation = 3.22,
})
