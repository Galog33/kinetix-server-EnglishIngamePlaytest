monster("Orc Warlord", {
	health = 950, experience = 670, speed = 117,
	outfit = { look = 2 },
	corpse = 6008,

	bestiary = {
		number = 2, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Orc Fortress, Foreigner Quarter, Zao Orc Land.",
	},

	prefers = { nearest = 70, weakest = 15, most_harmful = 15 },
	avoids = { "energy", "poison" },

	says = { "Ikem rambo zambo!", "Orc buta bana!", "Ranat Ulderek!", "Futchi maruk buta!" },

	loot = {
		{ "gold coin", chance = 18, count = 45 },
		{ 3049, chance = 0.09 }, -- stealth ring
		{ "gold ring", chance = 0.03 },
		{ "protection amulet", chance = 2.19 },
		{ "two handed sword", chance = 1.68 },
		{ "throwing star", chance = 13.92, count = 18 },
		{ 3307, chance = 3.45 }, -- scimitar
		{ "orcish axe", chance = 5.4 },
		{ "dragon hammer", chance = 0.32 },
		{ "plate armor", chance = 5.21 },
		{ "brass armor", chance = 0.74 },
		{ "dark helmet", chance = 1.26 },
		{ "crusader helmet", chance = 0.28 },
		{ "plate legs", chance = 4.28 },
		{ 3578, chance = 10.8, count = 2 }, -- fish
		{ "hunting spear", chance = 5.26 },
		{ 7395, chance = 0.05 }, -- orc trophy
		{ "health potion", chance = 0.47 },
		{ "magma boots", chance = 0.28 },
		{ "orc tooth", chance = 9.64 },
		{ "broken helmet", chance = 24.35 },
		{ "orc leather", chance = 20.62 },
		{ "skull belt", chance = 4.61 },
	},

	resists = { energy = 20, earth = -10, fire = 80, holy = 10, death = -5 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "physical", damage = { 0, 200 }, chance = 20, range = 7, missile = "throwing star" },
	},

	armor = 28, defense = 35, mitigation = 1.46,
	defenses = {
		{ invisible = 10, chance = 5, effect = "blue magic" },
	},
})
