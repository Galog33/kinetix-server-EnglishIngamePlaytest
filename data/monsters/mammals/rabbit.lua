monster("Rabbit", {
	health = 15, experience = 0, speed = 90,
	outfit = { look = 74 },
	corpse = 6017,
	mana = 220, summonable = true, convinceable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 74, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "In most grass areas of Tibia, for example on Tutorial Island.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 15,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "meat", chance = 85.62, count = 2 },
		{ 3595, chance = 10, count = 2 }, -- carrot
	},

	armor = 1, defense = 5, mitigation = 0.05,
})
