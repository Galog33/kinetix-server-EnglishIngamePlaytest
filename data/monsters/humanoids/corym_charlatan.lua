monster("Corym Charlatan", {
	health = 250, experience = 150, speed = 95,
	outfit = { look = 532, body = 78, legs = 59 },
	corpse = 17445,
	mana = 490, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 916, class = "humanoid", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Venore Corym Cave, Tiquanda Corym Cave, Corym Black Market, Carlin Corym Cave/Dwarf Mines Diggers Depths Mine, Upper Spike.",
	},

	retarget = false,
	avoids = { "fire", "energy", "poison" },

	says = { "Mehehe!", "Beware! Me hexing you!" },

	loot = {
		{ "gold coin", chance = 81.6, count = 35 },
		{ "rat cheese", chance = 14.285 },
		{ "soft cheese", chance = 12.5 },
		{ 3607, chance = 10 }, -- cheese
		{ "bola", chance = 7.692 },
		{ "earflap", chance = 7.142 },
		{ "cheese cutter", chance = 5.882 },
		{ "ratana", chance = 0.61 },
		{ "life preserver", chance = 0.563 },
		{ "leather harness", chance = 0.537 },
		{ "cheesy figurine", chance = 0.518 },
		{ "spike shield", chance = 0.492 },
		{ "rat god doll", chance = 0.00368 },
	},

	resists = { energy = 25, earth = 25, holy = -5, death = 15 },

	attacks = {
		{ "melee", damage = { 0, 105 } },
	},

	armor = 17, defense = 10, mitigation = 0.97,
})
