monster("White Deer", {
	health = 195, experience = 0, speed = 104,
	outfit = { look = 400 },
	illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 720, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1, occurrence = "rare",
		places = "Around AbDendriel, Carlin east from Lothar, Femor Hills and Ferngrims Gate, usually in pairs. They will appear when they're not overhunted.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 195,
	avoids = { "fire", "energy", "poison" },
	events = { "WhiteDeerDeath" },

	says = { "*bell*", "*sniff*", "*wheeze*" },
	shouts = { "ROOOAAARR!!" },

	armor = 2, defense = 5, mitigation = 0.56,
})
