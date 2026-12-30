monster("Wasp", {
	health = 35, experience = 24, speed = 160,
	outfit = { look = 44 },
	race = "venom",
	corpse = 5989,
	mana = 280, summonable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 44, class = "vermin", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "South of Thais, west of Ab'Dendriel, northeastern Cormaya, Green Claw Swamp between Kazordoon and Venore, Wasp Tower in Rookgaard, Wasp Towers in Darashia, all over Tiquanda, and all over Vandura, roaming around Marapur.",
	},

	prefers = { nearest = 60, random = 40 },
	avoids = { "fire", "energy" },

	says = { "Bssssss" },

	loot = {
		{ "honeycomb", chance = 3 },
	},

	resists = { earth = 100, fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 20 }, every = 1.5, over_time = { condition = "poison", total = 20, every = 4 } },
	},

	armor = 4, defense = 10, mitigation = 0.32,
})
