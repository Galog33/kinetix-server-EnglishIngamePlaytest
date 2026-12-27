monster("Seagull", {
	health = 25, experience = 0, speed = 160,
	outfit = { look = 223 },
	corpse = 6076,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 264, class = "bird", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Various locations, sighted in the Shattered Isles, Venore, Thais, Femor Hills, Cormaya, Edron Troll-Goblin Peninsula, Liberty Bay, Port Hope, Fibula, Drefia, Factory Quarter, bordering Orc Fort, Rookgaard Premium Zone (not reachable), AbDendriel elf caves, Northern coast of Tibia between Dalbrect and Northport.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	distance = 11, flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	attacks = {
		{ "melee", damage = { 0, 3 } },
	},

	armor = 2, defense = 5, mitigation = 0.15,
})
