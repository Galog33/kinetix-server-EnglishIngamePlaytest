monster("Centipede", {
	health = 70, experience = 34, speed = 83,
	outfit = { look = 124 },
	race = "venom",
	corpse = 6050,
	mana = 335, summonable = true, illusionable = true, pushable = true, pushes_creatures = false,

	bestiary = {
		number = 124, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "All around Port Hope and Tiquanda, Dark Cathedral, Vandura, Meriana, Razzachai, Slime cave east of Venore, Arena and Zoo Quarter, Gnarlhound Caves.",
	},

	retarget = false,
	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", chance = 80, count = 15 },
		{ "centipede leg", chance = 10.3 },
	},

	resists = { energy = 10, earth = 100, fire = -15, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 45 }, over_time = { condition = "poison", total = 20, every = 4 } },
	},

	armor = 8, defense = 10, mitigation = 0.23,
})
