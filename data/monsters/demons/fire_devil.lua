monster("Fire Devil", {
	health = 200, experience = 145, speed = 90,
	outfit = { look = 40 },
	corpse = 5985,
	mana = 530, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 40, class = "demon", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Desert Dungeon, Ancient Temple, Magician Tower, Shadow Tomb, Ghostlands, Goroma, Plains of Havoc at Ornamented Shield Quest, Spike Sword Quest.",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "energy", "poison" },

	says = { "Hot, eh?", "Hell, oh, hell!" },

	loot = {
		{ 2920, chance = 10 }, -- torch
		{ 2920, chance = 1.42, count = 2 }, -- torch
		{ "small amethyst", chance = 0.3 },
		{ "necrotic rod", chance = 0.46 },
		{ "blank rune", chance = 10.95 },
		{ "double axe", chance = 1.5 },
		{ 3307, chance = 3 }, -- scimitar
		{ "guardian shield", chance = 0.21 },
		{ "cleaver", chance = 1.1 },
		{ "small pitchfork", chance = 19.77 },
	},

	resists = { physical = 10, energy = 30, earth = 20, fire = 100, ice = -20, holy = -10, death = 20 },

	attacks = {
		{ "melee", damage = { 0, 35 } },
		{ element = "fire", damage = { 60, 90 }, chance = 20, range = 7, radius = 4, effect = "fire area", missile = "fire", aim = "target" },
		{ element = "fire", damage = { 20, 50 }, chance = 15, range = 7, radius = 2, effect = "fire area", missile = "fire", aim = "target" },
	},

	armor = 13, defense = 10, mitigation = 0.38,
})
