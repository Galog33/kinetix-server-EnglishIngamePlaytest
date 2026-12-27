monster("Iron Servant", {
	health = 350, experience = 210, speed = 95,
	outfit = { look = 395 },
	race = "venom",
	corpse = 12497,
	illusionable = true, prey = false,

	bestiary = {
		number = 700, class = "construct", kills = { 2, 3, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "Edron.",
	},

	flees_below = 50,
	avoids = { "fire" },

	says = { "Error. LOAD 'PROGRAM',8,1", "Remain. Obedient." },

	loot = {
		{ "gold coin", chance = 82, count = 55 },
		{ "halberd", chance = 1 },
		{ "gear wheel", chance = 4.84 },
		{ 8894, chance = 0.2 }, -- heavily rusted armor
		{ "slime mould", chance = 0.31 },
	},

	resists = { energy = 25, earth = -10, fire = 25, holy = 20, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 45 } },
		{ element = "physical", damage = { 0, 60 }, chance = 15, range = 7, effect = "explosion", missile = "small stone" },
		{ drunk = 2, chance = 10, range = 7, effect = "stun", missile = "explosion" },
	},

	armor = 17, defense = 15, mitigation = 0.62,
})
