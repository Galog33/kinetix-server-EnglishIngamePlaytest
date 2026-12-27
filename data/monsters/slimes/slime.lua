monster("Slime", {
	health = 150, experience = 160, speed = 60,
	outfit = { look = 19 },
	race = "venom",
	corpse = 2127,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 19, class = "slime", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ancient Temple under the Rotworm area, under White Flower Temple, Mount Sternum Undead Cave on the last floor, Thais Troll Cave, Bonelord cave in Drefia, Green Claw Swamp, Dwarf Mines, Villa Scapula, Ankrahmun Tombs, Dark Cathedral, north of Port Hope, Deeper Banuta, on Folda on the floor above the Water Elementals, Hellgate, Vengoth, Alchemist Quarter, Yalahar and Carlin sewers, Ghostlands, Desert Dungeon, Dusalk's Troll Clan Cave, Nargor, and in a cave northeast of Ab'Dendriel.",
	},

	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Blubb" },

	resists = { energy = -10, earth = 100, fire = -10, ice = 20 },

	attacks = {
		{ "melee", damage = { 0, 110 } },
	},

	armor = 3, defense = 15, mitigation = 0.25,

	summons = {
		most = 3,
		{ "Slime", chance = 10 },
	},
})
