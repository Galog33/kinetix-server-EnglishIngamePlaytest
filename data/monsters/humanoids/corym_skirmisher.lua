monster("Corym Skirmisher", {
	health = 450, experience = 260, speed = 100,
	outfit = { look = 533, body = 76, legs = 83 },
	corpse = 17446,
	mana = 695, convinceable = true, illusionable = true,

	bestiary = {
		number = 917, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Venore Corym Cave, Tiquanda Corym Cave, Corym Black Market, Carlin Corym Cave/Dwarf Mines Diggers Depths Mine, Upper Spike.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Squeak! Squeak!", "<sniff> <sniff> <sniff>" },

	loot = {
		{ "gold coin", chance = 50, count = 45 },
		{ 3607, chance = 20 }, -- cheese
		{ "bola", chance = 7.692 },
		{ "spike shield", chance = 0.645 },
		{ "ratana", chance = 2.702 },
		{ "life preserver", chance = 2.941 },
		{ "cheese cutter", chance = 8.333 },
		{ "cheesy figurine", chance = 0.854 },
		{ "earflap", chance = 9.09 },
		{ "soft cheese", chance = 14.285 },
		{ "rat cheese", chance = 16.666 },
		{ "rat god doll", chance = 0.012 },
		{ "leather harness", chance = 0.561 },
	},

	resists = { energy = 15, earth = 25, holy = -5, death = 20 },

	attacks = {
		{ "melee", damage = { 0, 110 } },
		{ element = "physical", damage = { 0, 90 }, chance = 20, range = 7, missile = "whirling club" },
	},

	armor = 25, defense = 15, mitigation = 0.96,
})
