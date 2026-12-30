monster("Rogue Naga", {
	health = 6200, experience = 4510, speed = 182,
	outfit = { look = 1543, head = 75, body = 13, legs = 95, feet = 109, addons = 3 },
	corpse = 39221,

	prefers = { nearest = 100 },
	distance = 4,

	says = {
		"The Moon Goddess has forsaken us!",
		"You underestimated us!",
		"Death is too good for them.",
		"Die, you fools!",
	},

	loot = {
		{ "rogue naga scales", chance = 15.45, count = 5 },
	},

	resists = { energy = 30, fire = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ element = "physical", damage = { 95, 390 }, chance = 50, range = 6, effect = "purple energy", missile = "explosion" }, -- basic_attack
		{ "nagadeathattack", damage = { 430, 505 }, every = 2.5, chance = 20, range = 6 }, -- death_strike
		{ "nagadeath", damage = { 380, 470 }, every = 3, chance = 20 }, -- short_death_wave
		{ "death chain", damage = { 460, 520 }, every = 3.5, chance = 20, range = 6 }, -- death_chain
		{ element = "physical", damage = { 85, 190 }, every = 4, chance = 20, range = 6, effect = "purple energy", missile = "explosion" }, -- explosion_strike
	},

	defense = 110,
})
