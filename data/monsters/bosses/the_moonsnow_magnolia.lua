-- ASSUMED(15.40): it drops nothing yet; the enchanted amulets it is known for are not items here.
-- ASSUMED(15.40): how it attacks, its speed, armor, like the True Midnight Asura.
monster("The Moonsnow Magnolia", {
	description = "The Moonsnow Magnolia",
	health = 52000, experience = 240000, speed = 170,
	outfit = { look = 1068, head = 85, body = 13, legs = 109, feet = 3, addons = 3 },
	corpse = 28617,
	prey = false, reward_boss = true,

	boss = { number = 2806, rank = "archfoe" },

	says = {
		"Freeze to death!",
		"Frost preserves! Night perfects!",
	},

	resists = { energy = -5, earth = -10, fire = -5, ice = 15, holy = 30, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 800 } },
		{ element = "holy", damage = { 600, 1200 }, chance = 16, range = 7, radius = 3, effect = "holy area", missile = "holy", aim = "target" },
		{ element = "ice", damage = { 600, 1200 }, chance = 14, length = 6, spread = 3, effect = "ice area" },
		{ element = "energy", damage = { 550, 1100 }, chance = 14, radius = 4, effect = "energy area" },
	},

	armor = 75, defense = 75, mitigation = 3.45,
	defenses = {
		{ heals = { 50, 100 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.32, lasts = 5 }, chance = 15, effect = "red magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
