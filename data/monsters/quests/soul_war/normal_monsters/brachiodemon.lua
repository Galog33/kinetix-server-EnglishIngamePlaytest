monster("Brachiodemon", {
	health = 25000, experience = 15770, speed = 220,
	outfit = { look = 1299 },
	corpse = 33817,
	pushes_creatures = false,

	bestiary = {
		number = 1930, class = "demon", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Claustrophobic Inferno.",
	},

	retarget = false,
	events = { "FourthTaintBossesPrepareDeath" },

	says = { "Feel the heat!", "Hand over your life.", "I can give you a hand... or two." },

	loot = {
		{ "crystal coin", chance = 58.99 },
		{ "ultimate health potion", chance = 29.11, count = 4 },
		{ 33936, chance = 5.49 }, -- hand
		{ 33937, chance = 3.71 }, -- head brachiodemon
		{ "epee", chance = 3.29 },
		{ "crystal mace", chance = 1.69 },
		{ "noble axe", chance = 1.6 },
		{ "spellbook of mind control", chance = 1.18 },
		{ "skull staff", chance = 0.93 },
		{ 23531, chance = 0.93 }, -- ring of green plasma
		{ "royal helmet", chance = 0.84 },
		{ "jade hammer", chance = 0.84 },
		{ "metal bat", chance = 0.76 },
		{ "diabolic skull", chance = 0.59 },
		{ "fire axe", chance = 0.59 },
		{ "crystalline sword", chance = 0.42 },
		{ "butcher's axe", chance = 0.42 },
		{ "mastermind shield", chance = 0.42 },
		{ "assassin dagger", chance = 0.34 },
		{ "alloy legs", chance = 0.17 },
		{ "bag you desire", chance = 0.015 },
	},

	resists = { fire = 30, ice = -25, holy = -35, death = 50 },
	immune = { "paralysis", "outfit", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 950 } },
		{ element = "fire", damage = { 1100, 1550 }, chance = 24, radius = 4, effect = "explosion" },
		{ element = "death", damage = { 900, 1280 }, chance = 22, radius = 4, effect = "explosion hit" },
		{ element = "death", damage = { 1150, 1460 }, chance = 10, range = 7, effect = "stun" },
		{ element = "death", damage = { 950, 1100 }, chance = 15, range = 7, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ "destroy magic walls", every = 1, chance = 30 },
	},

	armor = 100, defense = 100, mitigation = 2.75,

	on_think = function(monster, interval)
		monster:tryTeleportToPlayer("Burn in hell!")
	end,
})
