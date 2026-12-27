monster("Memory of a Carnisylvan", {
	health = 3800, experience = 1850, speed = 52,
	outfit = { look = 1418, head = 23, body = 98, legs = 22, feet = 61, addons = 1 },
	corpse = 36890,

	prefers = { nearest = 100 },
	distance = 4,

	loot = {
		{ "gold coin", chance = 70, count = 75 },
		{ "emerald bangle", chance = 4.97 },
		{ "small topaz", chance = 6.81, count = 2 },
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "earth", damage = { 0, 100 }, chance = 40, range = 5, radius = 4, effect = "poison area", missile = "small earth", aim = "target" },
		{ element = "earth", damage = { 0, 100 }, chance = 20, range = 5, effect = "poison area", missile = "small earth" },
	},

	armor = 37, defense = 37, mitigation = 1.3,
	defenses = {
		{ hastens = { by = 0.25, lasts = 5 }, chance = 8, effect = "green magic" },
	},
})
