monster("Fire Elemental", {
	health = 280, experience = 220, speed = 95,
	outfit = { look = 49 },
	race = "fire",
	corpse = 8136,
	pushable = true,
	light = { level = 4, color = 208 },
	mana = 690, summonable = true, illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 49, class = "elemental", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Cyclopolis, Hero Cave in Edron, Ankrahmun tombs, Serpentine Tower, Factory Quarter in Yalahar, Deeper Banuta, Goroma inside the volcano and beneath Fenrock.",
	},

	prefers = { nearest = 80, random = 20 },
	avoids = { "energy", "poison" },

	resists = { fire = 100, ["life drain"] = 100, ice = -25, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "fire", damage = { 45, 160 }, chance = 20, range = 7, radius = 2, effect = "fire area", missile = "fire", aim = "target" },
		{ leaves = "fire field", chance = 25, range = 7, radius = 1, missile = "fire", aim = "target" },
	},

	armor = 18, defense = 15, mitigation = 0.8,
})
