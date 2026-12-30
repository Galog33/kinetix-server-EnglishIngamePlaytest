monster("Diamond Servant", {
	health = 1000, experience = 700, speed = 86,
	outfit = { look = 397 },
	race = "venom",
	corpse = 12496,
	illusionable = true, prey = false,

	bestiary = {
		number = 702, class = "construct", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Edron.",
	},

	flees_below = 100,
	avoids = { "fire" },

	says = { "Error. LOAD 'PROGRAM',8,1", "Remain. Obedient." },

	loot = {
		{ "gold coin", chance = 44, count = 100 },
		{ "gold coin", chance = 50, count = 79 },
		{ "yellow gem", chance = 0.55 },
		{ "might ring", chance = 0.94 },
		{ "life crystal", chance = 9.15 },
		{ "wand of cosmic energy", chance = 0.53 },
		{ "soul orb", chance = 45 },
		{ "bonebreaker", chance = 0.01 },
		{ "mastermind potion", chance = 0.4 },
		{ "strong health potion", chance = 5.79 },
		{ "strong mana potion", chance = 5.98 },
		{ "lightning pendant", chance = 0.71 },
		{ "crystalline armor", chance = 0.02 },
		{ "gear wheel", chance = 5 },
		{ 9063, chance = 5.32 }, -- crystal pedestal
		{ "shockwave amulet", chance = 0.11 },
		{ "gear crystal", chance = 5 },
		{ "slime mould", chance = 0.48 },
	},

	resists = { energy = 100, earth = 75, fire = 10, holy = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "energy", damage = { 80, 120 }, chance = 20, radius = 3, effect = "yellow energy" },
		{ element = "energy", damage = { 125, 170 }, chance = 15, length = 5, spread = 2, effect = "energy hit", missile = "energy" },
		{ drunk = 3, chance = 10, range = 7, effect = "stun", missile = "death" },
	},

	armor = 25, defense = 25, mitigation = 1.31,
})
