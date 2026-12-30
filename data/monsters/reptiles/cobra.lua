monster("Cobra", {
	health = 65, experience = 30, speed = 60,
	outfit = { look = 81 },
	corpse = 4188,
	pushes_items = false, pushable = true, mana = 275, summonable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 81, class = "reptile", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ankrahmun Library Tomb, Tarpit Tomb, Mountain Tomb, Peninsula Tomb, Darama, Tiquanda, Drefia, Forbidden Lands, Arena Quarter, Lion's Rock.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Fsssss", "Zzzzzz" },

	loot = {
		{ "cobra tongue", chance = 5 },
	},

	resists = { earth = 100, fire = -10 },

	attacks = {
		{ "melee", damage = 0, over_time = { condition = "poison", total = 100, every = 4 } }, -- poison
		{ over_time = { condition = "poison", total = { 20, 40 }, every = 2 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 1, defense = 5, mitigation = 0.24,
})
