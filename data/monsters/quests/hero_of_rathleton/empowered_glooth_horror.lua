monster("Empowered Glooth Horror", {
	health = 25000, experience = 2150, speed = 100,
	outfit = { look = 677 },
	race = "venom",
	corpse = 21907,

	retarget = false,
	flees_below = 200,

	loot = {
		{ "platinum coin", chance = 82 }, -- ASSUMED(15.40): the chance
		{ "glooth bag", chance = 55 }, -- ASSUMED(15.40): the chance
		{ 21905, chance = 10 }, -- glooth glider hinge
		{ "slightly rusted armor", chance = 4.7 }, -- ASSUMED(15.40): the chance
		{ "rusted armor", chance = 3.1 }, -- ASSUMED(15.40): the chance
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 150, attack = 100 },
		{ element = "death", damage = { 400, 600 }, chance = 10, range = 1, missile = "poison" },
		{ drunk = 15, chance = 8, radius = 8, effect = "poison hit" },
		-- poison
		{ over_time = { condition = "poison", total = { 600, 900 }, every = 2 }, chance = 12, radius = 8, effect = "poison hit" },
	},

	armor = 15, defense = 25,
	defenses = {
		{ heals = { 500, 700 }, chance = 15, effect = "green magic" },
	},
})
