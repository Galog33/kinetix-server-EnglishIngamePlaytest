-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Stone Rhino.
monster("Museum Stone Rhino", {
	description = "a museum stone rhino",
	health = 3000, experience = 1800, speed = 145,
	outfit = { look = 936 },
	corpse = 25082,
	prey = false,

	flees_below = 50,

	loot = {
		{ "raw meat", chance = 10.8 },
		{ "hardened bone", chance = 10.8 },
		{ 24388, chance = 5.41 }, -- rhino hide
	},

	resists = { physical = 10, earth = 20, fire = 10, ice = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 263 } },
	},

	armor = 72, defense = 72, mitigation = 2.99,
	defenses = {
		{ heals = { 50, 195 }, chance = 15, effect = "blue magic" },
	},
})
