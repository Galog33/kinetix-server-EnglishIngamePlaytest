monster("Bear", {
	health = 80, experience = 23, speed = 78,
	outfit = { look = 16 },
	corpse = 5975,
	mana = 300, summonable = true, convinceable = true, illusionable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 16, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Several spawns near Kazordoon, Femor Hills, north of Thais, near the White Flower Temple, Rookgaard Bear Cave, Bear Room Quest in Rookgaard, Rookgaard Bear Mountain, South of Villa Scapula, Ferngrims Gate, North of Carlin, Fields of Glory, Edron Troll Cave, south of Venore, Desert Dungeon, first floor of the Orc Fort mountain and west of Outlaw Camp.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Grrrr", "Groar" },

	loot = {
		{ "meat", chance = 39.75, count = 4 },
		{ "ham", chance = 20, count = 3 },
		{ "bear paw", chance = 2 },
		{ "honeycomb", chance = 0.46 },
	},

	resists = { ice = -10, holy = 10, death = -5 },

	attacks = {
		{ "melee", damage = { 0, 25 } },
	},

	armor = 6, defense = 10, mitigation = 0.24,
})
