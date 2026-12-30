-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Radiant Paragon", {
	health = 36000, experience = 34780, speed = 240,
	outfit = { look = 1966, addons = 2 },
	corpse = 54407,

	bestiary = {
		number = 2841, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Radiant Skyhold.",
	},

	distance = 4,

	says = { "Stand and be measured!", "This will not go unpunished!", "Your heresy will not spread!" },

	loot = {
		{ "blue quiver", chance = 5.51 },
		{ "broken arrow", chance = 4.6 },
		{ "gilded bell", chance = 0.37 },
	},

	resists = { physical = 10, energy = -10, earth = -15, fire = 30, ice = 5, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "physical", damage = { 1200, 1700 }, chance = 16, range = 7, effect = "slash", missile = "arrow" },
		{ element = "holy", damage = { 1250, 1800 }, chance = 15, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "holy", damage = { 1200, 1700 }, chance = 13, radius = 4, effect = "holy area" },
	},

	armor = 108, defense = 108, mitigation = 4.63,
})
