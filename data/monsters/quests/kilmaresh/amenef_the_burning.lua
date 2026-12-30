monster("Amenef the Burning", {
	description = "Amenef the Burning",
	health = 26000, experience = 21500, speed = 115,
	outfit = { look = 541, head = 113, body = 95, legs = 96, feet = 113, addons = 1 },
	corpse = 31646,
	reward_boss = true,

	boss = { number = 2103, rank = "archfoe" },

	prefers = { nearest = 100 },
	steady = 70,

	loot = {
		{ "crystal coin", chance = 4.494 },
		{ "slightly rusted legs", chance = 1.392 },
		{ "slightly rusted armor", chance = 1.203 },
		{ "guardian halberd", chance = 1.139 },
		{ "tagralt-inlaid scabbard", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "sea horse figurine", chance = 0.91 }, -- ASSUMED(15.40): the chance
		{ 3097, chance = 0.886 }, -- dwarven ring
		{ "mastermind potion", chance = 0.823 },
		{ "doublet", chance = 0.633 },
		{ "knight armor", chance = 0.57 },
		{ 23529, chance = 0.506 }, -- ring of blue plasma
		{ "epee", chance = 0.443 },
		{ "underworld rod", chance = 0.443 },
		{ "knight axe", chance = 0.38 },
		{ "springsprout rod", chance = 0.38 },
		{ "wand of cosmic energy", chance = 0.316 },
		{ "wand of inferno", chance = 0.316 },
		{ 281, chance = 0.253 }, -- giant shimmering pearl (green)
		{ "spellbook of warding", chance = 0.253 },
		{ "violet gem", chance = 0.253 },
		{ "wand of starstorm", chance = 0.253 },
		{ "amber staff", chance = 0.19 },
		{ "assassin dagger", chance = 0.19 },
		{ "blue gem", chance = 0.19 },
		{ "eye-embroidered veil", chance = 0.19 },
		{ "warrior's axe", chance = 0.19 },
		{ "focus cape", chance = 0.127 },
		{ "noble axe", chance = 0.127 },
		{ "sacred tree amulet", chance = 0.127 },
		{ "golden mask", chance = 0.063 },
		{ "mercenary sword", chance = 0.063 },
	},

	resists = { energy = 10, fire = 15, ice = -20 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 510 } },
		{ "firering", damage = { 300, 600 }, chance = 10 },
		{ "firex", damage = { 450, 750 }, chance = 15 },
		{ element = "fire", damage = { 300, 600 }, chance = 17, radius = 2, effect = "fire attack" },
		{ element = "energy", damage = { 500, 750 }, chance = 10, length = 3, effect = "energy hit" },
	},

	armor = 82, defense = 60,
})
