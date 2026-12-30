-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Jaracal", {
	health = 3200, experience = 2460, speed = 180,
	outfit = { look = 1961, head = 82, body = 97, legs = 76, feet = 76 },
	corpse = 54386,

	bestiary = {
		number = 2856, class = "mammal", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Emerald Gardens in Marapur.",
	},

	says = { "Grrrrr.", "Roarrr!", "Rawww!" },

	loot = {
		{ 3035, chance = 89.46, count = 16 }, -- platinum coin
		{ "strong health potion", chance = 13.77 },
		{ "furry club", chance = 3.85 },
		{ "beastslayer axe", chance = 3 },
		{ 3582, chance = 2.08 }, -- ham
	},

	resists = { physical = 5, energy = -5, earth = -5, fire = 15, ice = -10, holy = 10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 280 } },
		{ element = "physical", damage = { 150, 320 }, chance = 18, range = 7, radius = 1, effect = "big scratch", missile = "whirling sword", aim = "target" },
		{ element = "fire", damage = { 130, 280 }, chance = 12, length = 4, spread = 3, effect = "fire area" },
	},

	armor = 65, defense = 65, mitigation = 3.08,
})
