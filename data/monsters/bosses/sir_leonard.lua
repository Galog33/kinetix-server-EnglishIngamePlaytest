-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Crusader.
monster("Sir Leonard", {
	description = "Sir Leonard",
	health = 22000, experience = 26000, speed = 120,
	outfit = { look = 1847, body = 19, legs = 100, feet = 95, addons = 3 },
	race = "ink",
	corpse = 51497,
	prey = false,

	boss = { number = 2680, rank = "bane" },

	says = {
		"Joran! Each pen is indeed mightier than *your* sword!",
		"Miserable wretch! You won't save Tibia's colours!",
		"Yvette! Your annoying fiddling will not save you and your would-be lover!",
		"Surrender or die!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = 20 }, -- ASSUMED(15.40): the chance
		{ "proficiency catalyst", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "white gem", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "green gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "gearwheel chain", chance = 3.1 }, -- ASSUMED(15.40): the chance
		{ "knight armor", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "knight legs", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "knight axe", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "protection amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "silver amulet", chance = 2.1 }, -- ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ 3092, chance = 1.6 }, -- axe ring. ASSUMED(15.40): the chance
		{ 3053, chance = 1.5 }, -- time ring. ASSUMED(15.40): the chance
		{ "warrior helmet", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ "ancient shield", chance = 0.99 }, -- ASSUMED(15.40): the chance
		{ "stone skin amulet", chance = 0.73 }, -- ASSUMED(15.40): the chance
		{ "blank imbuement scroll", chance = 0.52 }, -- ASSUMED(15.40): the chance
		{ 51273, chance = 0.3 }, -- ink vine. ASSUMED(15.40): the chance
		{ 51271, chance = 0.3 }, -- ink quill. ASSUMED(15.40): the chance
		{ 51272, chance = 0.3 }, -- ink claw. ASSUMED(15.40): the chance
		{ 51274, chance = 0.3 }, -- ink brush. ASSUMED(15.40): the chance
		{ 51270, chance = 0.3 }, -- ink blade. ASSUMED(15.40): the chance
		{ "bronze amulet", chance = 0.12 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = -5, earth = 5, ice = -10, holy = 10, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 633 } },
		{ element = "physical", damage = { 422, 1213 }, chance = 14, length = 3, spread = 3, effect = "slash" },
		{ element = "death", damage = { 316, 1002 }, chance = 14, range = 7, radius = 2, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 52, defense = 52, mitigation = 2.22,
})
