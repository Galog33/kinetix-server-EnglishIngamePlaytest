monster("Rift Invader", {
	health = 6250, experience = 100, speed = 128,
	outfit = { look = 290 },
	race = "venom",

	retarget = { every = 2, chance = 10 },
	events = { "RiftInvaderDeath" },

	resists = { ice = 10, holy = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 70, attack = 130 },
		{ element = "energy", damage = { 450, 550 }, chance = 33, range = 7, radius = 5, effect = "energy area" },
		{ element = "energy", damage = { 210, 300 }, chance = 7, range = 1, radius = 2, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "death", damage = { 200, 300 }, chance = 14, range = 7, radius = 3, effect = "death area", missile = "fire", aim = "target" },
		{ element = "mana drain", damage = { 180, 280 }, chance = 10 },
	},

	armor = 35, defense = 65,
	defenses = {
		{ heals = { 150, 250 }, chance = 14, effect = "blue magic" },
		{ hastens = { by = 0.388, lasts = 4 }, chance = 10, effect = "red magic" },
	},
})
