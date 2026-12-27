monster("Nightmare", {
	health = 2700, experience = 1800, speed = 232,
	outfit = { look = 245 },
	corpse = 6339,

	bestiary = {
		number = 299, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Pits of Inferno, Formorgar Mines, Cemetery Quarter, Edron (In multiple places during The Inquisition Quest), Alchemist Quarter, Vengoth Castle, Deeper Banuta, Krailos Ruins, Grounds of Deceit.",
	},

	flees_below = 300,
	avoids = { "fire", "energy" },

	says = {
		"Close your eyes... I want to show you something.",
		"I will haunt you forever!",
		"Pffffrrrrrrrrrrrr.",
		"I will make you scream.",
		"Take a ride with me.",
		"Weeeheeheeeheee!",
	},

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 55 },
		{ "platinum coin", chance = 2.564, count = 3 },
		{ "boots of haste", chance = 0.337 },
		{ "war axe", chance = 0.095 },
		{ "knight legs", chance = 0.961 },
		{ "ancient shield", chance = 0.99 },
		{ "power bolt", chance = 9.09, count = 4 },
		{ "ham", chance = 29, count = 2 },
		{ "mysterious voodoo skull", chance = 0.123 },
		{ "soul orb", chance = 20 },
		{ 6299, chance = 1.298 }, -- death ring
		{ "demonic essence", chance = 10 },
		{ "skeleton decoration", chance = 0.337 },
		{ "flask of demonic blood", chance = 19.666, count = 2 },
		{ "essence of a bad dream", chance = 15.24 },
		{ "scythe leg", chance = 9.09 },
	},

	resists = { energy = 20, earth = 100, fire = 20, ["life drain"] = 100, ice = 10, holy = -25, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 150 } },
		{ element = "death", damage = { 120, 170 }, chance = 10, range = 7, radius = 1, effect = "small clouds", missile = "death", aim = "target" },
		{ element = "earth", damage = { 150, 350 }, chance = 20, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
	},

	armor = 25, defense = 25, mitigation = 0.7,
	defenses = {
		{ heals = { 60, 100 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.42, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
