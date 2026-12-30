monster("Quara Raider", {
	health = 12500, experience = 8150, speed = 215,
	outfit = { look = 1759 },
	race = "undead",
	corpse = 48393,

	bestiary = {
		number = 2541, class = "aquatic", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Podzilla Bottom, Podzilla Underwater",
	},

	retarget = { every = 2, chance = 11 },
	prefers = { nearest = 100 },

	says = { "<blubber>", "Gloh! Gloooh!", "Boohacha!!!" },

	loot = {
		{ "platinum coin", chance = 10, count = 25 },
		{ "Amber Souvenir", chance = 7.33 },
		{ 3039, chance = 5.34 }, -- red gem
		{ "Resinous Fish Fin", chance = 4.09 },
		{ "Skull Staff", chance = 1.48 },
		{ 3041, chance = 1.14 }, -- blue gem
		{ "Glacier Robe", chance = 0.91 },
		{ "Crystalline Armor", chance = 0.51 },
		{ "Quara Pincers", chance = 0.51 },
		{ "Abyss Hammer", chance = 0.17 },
		{ "Preserved Light Blue Seed", chance = 0.11 },
		{ "Preserved Purple Seed", chance = 0.11 },
		{ "preserved violet seed", chance = 0.0437 },
	},

	resists = { physical = 5, energy = -10, earth = -15, fire = 20, ice = 100, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 250, 320 } },
		{ "quaralargeicering", damage = { 1250, 1400 }, chance = 20 },
		{ "quararaidershoot", damage = { 650, 900 }, chance = 35, range = 7 },
		{ "quarawatersplash", damage = { 1350, 1600 }, chance = 18 },
		{ "quaraseamonster", damage = { 1350, 1600 }, chance = 18 },
	},

	armor = 95, defense = 95, mitigation = 4.39,
	defenses = {
		{ heals = { 800, 1000 }, chance = 7, effect = "blue magic" },
	},
})
