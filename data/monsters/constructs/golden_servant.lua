monster("Golden Servant", {
	health = 550, experience = 450, speed = 105,
	outfit = { look = 396 },
	race = "venom",
	corpse = 12500,
	illusionable = true, prey = false,

	bestiary = {
		number = 701, class = "construct", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Edron.",
	},

	flees_below = 50,
	avoids = { "fire" },

	says = { "Error. LOAD 'PROGRAM',8,1", "Remain. Obedient." },

	loot = {
		{ "gold coin", chance = 40, count = 100 },
		{ "gold coin", chance = 45, count = 40 },
		{ 3049, chance = 0.45 }, -- stealth ring
		{ "gold ring", chance = 0.01 },
		{ "halberd", chance = 3.003 },
		{ "golden armor", chance = 0.01 },
		{ "green mushroom", chance = 1.45 },
		{ "health potion", chance = 4.93 },
		{ "mana potion", chance = 4.95 },
		{ "spellbook of enlightenment", chance = 0.52 },
		{ "gear wheel", chance = 0.94 },
		{ "slime mould", chance = 0.34 },
		{ "golden can of oil", chance = 0.04 },
	},

	resists = { energy = 25, earth = 80, fire = 15, ice = -5, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "energy", damage = { 60, 100 }, chance = 15, radius = 4, effect = "yellow energy", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 80, 110 }, chance = 15, radius = 4, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 90, 150 }, chance = 10, length = 5, spread = 2, effect = "yellow energy" },
	},

	armor = 29, defense = 20, mitigation = 0.88,
})
