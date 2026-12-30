-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Winged Jaracal", {
	health = 8200, experience = 7830, speed = 180,
	outfit = { look = 1961, head = 113, body = 40, legs = 95, feet = 95, addons = 1 },
	corpse = 54647,

	bestiary = {
		number = 2802, class = "mammal", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Asura Citadel.",
	},

	says = { "Rawww!", "Roarrr!", "Grrrr!" },

	loot = {
		{ 3035, chance = 90.49, count = 16 }, -- platinum coin
		{ "strong health potion", chance = 14.82 },
		{ "crystal coin", chance = 5.73 },
		{ "furry club", chance = 5.5 },
		{ "beastslayer axe", chance = 2.67 },
		{ 3582, chance = 2.19 }, -- ham
		{ "catnip", chance = 1.56 },
		{ 3049, chance = 1.49 }, -- stealth ring
		{ "dark shield", chance = 1.21 },
		{ "fur armor", chance = 0.45 },
		{ "skullcracker armor", chance = 0.25 },
	},

	resists = { physical = 5, energy = -5, earth = -5, fire = 15, ice = -10, holy = 10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 520 } },
		{ element = "physical", damage = { 300, 560 }, chance = 18, range = 7, radius = 1, effect = "big scratch", missile = "whirling sword", aim = "target" },
		{ element = "fire", damage = { 280, 500 }, chance = 14, length = 4, spread = 3, effect = "fire area" },
		{ element = "physical", damage = { 300, 520 }, chance = 12, radius = 3, effect = "explosion hit" },
	},

	armor = 75, defense = 75, mitigation = 3.92,
})
