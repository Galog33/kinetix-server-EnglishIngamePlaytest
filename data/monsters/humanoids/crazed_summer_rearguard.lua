monster("Crazed Summer Rearguard", {
	health = 5300, experience = 4700, speed = 200,
	outfit = { look = 1136, head = 114, body = 94, legs = 3, feet = 121 },
	corpse = 30081,

	bestiary = {
		number = 1733, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Court of Summer, Dream Labyrinth.",
	},

	says = { "Is this real life?", "Weeeuuu weeeuuu!!!" },

	loot = {
		{ "power bolt", chance = 1000 },
		{ "platinum coin", chance = 85, count = 11 },
		{ 5921, chance = 10.5 }, -- heaven blossom
		{ "dream essence egg", chance = 8.5 },
		{ "elvish talisman", chance = 7.2 },
		{ "small enchanted ruby", chance = 6 },
		{ "leaf star", chance = 5.34, count = 8 },
		{ "violet crystal shard", chance = 4.5 },
		{ "red crystal fragment", chance = 4.5 },
		{ 23529, chance = 2.5 }, -- ring of blue plasma
		{ "wood cape", chance = 1.3 },
		{ "yellow gem", chance = 1 },
		{ 23542, chance = 0.9 }, -- collar of blue plasma
		{ "sun fruit", chance = 0.89 },
		{ "small enchanted sapphire", chance = 0.79, count = 2 },
		{ "small diamond", chance = 0.6 },
		{ "crystal crossbow", chance = 0.5 },
	},

	resists = { physical = -10, fire = 40, ice = -25, holy = 20 },
	reflects = { fire = 70 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 450 } },
		{ element = "fire", damage = { 150, 300 }, every = 2.5, chance = 30, range = 6, effect = "fire attack" },
		{ element = "fire", damage = { 200, 300 }, every = 3, chance = 30, range = 6, radius = 2, effect = "fire area", aim = "target" },
	},

	armor = 76, defense = 20, mitigation = 3.36,
})
