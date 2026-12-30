-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Crusader.
monster("Sir Leopold", {
	description = "Sir Leopold",
	health = 81000, experience = 26000, speed = 120,
	outfit = { look = 1847, head = 78, body = 19, legs = 94, feet = 95, addons = 3 },
	race = "ink",
	corpse = 51497,
	prey = false,

	boss = { number = 2694, rank = "nemesis" },

	says = {
		"Four seasons? Ha! Red is for blood, blue is for tears, green is for poison and yellow is for sweat! With those inks I will write your fate.",
	},

	loot = {
		{ "platinum coin", chance = 86, count = 74 }, -- ASSUMED(15.40): the chance
		{ "proficiency catalyst", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "white gem", chance = 6, count = 2 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5, count = 2 }, -- ASSUMED(15.40): the chance
		{ "knight armor", chance = 3 }, -- ASSUMED(15.40): the chance
		{ "protection amulet", chance = 2.3 }, -- ASSUMED(15.40): the chance
		{ "silver amulet", chance = 2.1 }, -- ASSUMED(15.40): the chance
		{ 6299, chance = 1.8 }, -- death ring. ASSUMED(15.40): the chance
		{ 3092, chance = 1.6 }, -- axe ring. ASSUMED(15.40): the chance
		{ "warrior helmet", chance = 1.4 }, -- ASSUMED(15.40): the chance
		{ "blank imbuement scroll", chance = 0.52 }, -- ASSUMED(15.40): the chance
		{ "etcher", chance = 0.51 }, -- ASSUMED(15.40): the chance
		{ "bronze amulet", chance = 0.12 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 10, energy = 10, earth = -5, fire = 5, ice = -10, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 660 } },
		{ element = "physical", damage = { 440, 1265 }, chance = 14, length = 3, spread = 3, effect = "slash" },
		{ element = "death", damage = { 330, 1045 }, chance = 14, range = 7, radius = 2, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 52, defense = 52, mitigation = 1.56,
	defenses = {
		{ heals = { 100, 325 }, chance = 15, effect = "blue magic" },
	},
})
