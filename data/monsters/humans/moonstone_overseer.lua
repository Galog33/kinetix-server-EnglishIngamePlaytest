-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Moonstone Overseer", {
	health = 5450, experience = 4920, speed = 125,
	outfit = { look = 1956 },
	corpse = 54678,

	bestiary = {
		number = 2858, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Moonstone Crater in Thalassara.",
	},

	says = { "The holy mission will not be delayed!", "The moonsilver must flow!" },

	loot = {
		{ 3035, chance = 64.19, count = 10 }, -- platinum coin
		{ 3039, chance = 4.95 }, -- red gem
		{ "blue gem", chance = 4.3 },
		{ "yellow gem", chance = 4.09 },
		{ "green gem", chance = 3.87 },
		{ "crystal sword", chance = 2.15 },
		{ "plate armor", chance = 1.08 },
		{ "iron ore", chance = 0.97 },
		{ "moonstone", chance = 0.65 },
		{ "diamond", chance = 0.54 },
	},

	resists = { physical = -5, energy = -10, earth = 30, fire = -10, ice = 5, holy = 15, death = 25 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 380 } },
		{ element = "physical", damage = { 350, 1000 }, chance = 12, radius = 3, effect = "explosion hit" },
		{ element = "holy", damage = { 250, 500 }, chance = 16, range = 7, radius = 2, effect = "holy area", missile = "holy", aim = "target" },
	},

	armor = 45, defense = 45, mitigation = 2.44,
	defenses = {
		{ heals = { 100, 250 }, chance = 10, effect = "blue magic" },
	},
})
