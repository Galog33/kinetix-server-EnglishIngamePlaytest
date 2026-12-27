monster("Bat", {
	health = 30, experience = 10, speed = 100,
	outfit = { look = 122 },
	corpse = 6053,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 122, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Dark Cathedral, Tiquanda, Drefia, Mount Sternum, Folda, Ghostlands, Kazordoon, Femor Hills, Thais Bat Dungeon, Thais Bandit Cave and in many other caves.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 3,
	avoids = { "fire", "energy", "poison" },

	says = { "Flap! Flap!" },

	loot = {
		{ "bat wing", chance = 1.22 },
	},

	resists = { earth = -10 },

	attacks = {
		{ "melee", damage = { 0, 8 } },
	},

	armor = 1, defense = 5, mitigation = 0.15,
})
