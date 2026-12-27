monster("Pig", {
	health = 25, experience = 0, speed = 57,
	outfit = { look = 60 },
	corpse = 6000,
	mana = 255, summonable = true, convinceable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 60, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Rookgaard, Orc Fort, under Femor Hills with Goblins, some farms like Donald McRonaldThe McRonalds Farm, Liberty Bay slums and Nargor, Foreigner Quarter in Yalahar, Isle of the Kings, cells in The Pits of Inferno QuestTafariels throneroom in Pits of Inferno, Gardens of Night Mapper Coords129.18126.125104texthere, unreachable.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	says = { "Oink oink", "Oink" },

	loot = {
		{ "meat", chance = 64, count = 4 },
		{ "pig foot", chance = 0.95 },
	},

	armor = 2, defense = 5, mitigation = 0.05,
})
