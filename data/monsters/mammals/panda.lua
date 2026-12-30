monster("Panda", {
	health = 80, experience = 23, speed = 78,
	outfit = { look = 123 },
	corpse = 6049,
	pushes_items = false, mana = 300, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 123, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "South of Port Hope around Trapwood, as well as a lone specimen in the Arena Quarter.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy" },

	says = { "Groar", "Grrrr" },

	loot = {
		{ "meat", chance = 70.5, count = 4 },
		{ "ham", chance = 39, count = 2 },
		{ "bamboo stick", chance = 10 },
	},

	resists = { earth = 100, fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 20 } },
	},

	armor = 8, defense = 10, mitigation = 0.32,
})
