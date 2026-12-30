monster("Nightmare Scion", {
	health = 1400, experience = 1350, speed = 220,
	outfit = { look = 321 },
	corpse = 9005,

	bestiary = {
		number = 518, class = "magical", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Cemetery Quarter, Alchemist Quarter and in the Arena and Zoo Quarter (unreachable), Vengoth Castle, Formorgar Mines, Lower Spike, Robson Isle (single respawn), Krailos Ruins.",
	},

	flees_below = 300,
	avoids = { "fire", "energy" },

	says = { "Weeeheeheee!", "Pffffrrrrrrrrrrrr.", "Peak a boo, I killed you!" },

	loot = {
		{ "gold coin", chance = 50, count = 100 },
		{ "gold coin", chance = 50, count = 53 },
		{ "platinum coin", chance = 0.961, count = 3 },
		{ "crown helmet", chance = 0.666 },
		{ "meat", chance = 50, count = 4 },
		{ 6299, chance = 0.25 }, -- death ring
		{ "bar of chocolate", chance = 0.28 },
		{ "diamond sceptre", chance = 0.34 },
		{ "shadow sceptre", chance = 0.27 },
		{ "focus cape", chance = 0.34 },
		{ "crystal of focus", chance = 0.1 },
		{ "essence of a bad dream", chance = 7.692 },
		{ "scythe leg", chance = 4.761 },
	},

	resists = { energy = 20, earth = 100, fire = 20, ice = 10, holy = -25, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
		{ element = "earth", damage = { 115, 180 }, chance = 20, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "death", damage = { 70, 130 }, chance = 10, range = 7, radius = 1, effect = "small clouds", missile = "sudden death", aim = "target" },
	},

	armor = 25, defense = 20, mitigation = 1.09,
	defenses = {
		{ heals = { 60, 95 }, chance = 5, effect = "blue magic" },
	},
})
