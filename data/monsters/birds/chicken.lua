monster("Chicken", {
	health = 15, experience = 0, speed = 64,
	outfit = { look = 111 },
	corpse = 6042,
	mana = 220, summonable = true, convinceable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 111, class = "bird", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Sabrehaven, Rookgaard, The McRonalds Farm in Thais, Northport, Fibula, Carlin (killable but unreachable), Greenshore, Krimhorn, Orc Fortress, Factory Quarter, also theres one in the farm near Edron.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	says = { "Cluck Cluck", "Gokgoooook" },

	loot = {
		{ "meat", chance = 2.12, count = 2 },
		{ 3606, chance = 0.95 }, -- egg
		{ "worm", chance = 10, count = 3 },
		{ "chicken feather", chance = 20 },
	},

	armor = 1, defense = 5, mitigation = 0.05,
})
