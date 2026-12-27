monster("Training Machine", {
	health = 1000000, experience = 0, speed = 0,
	outfit = { look = 1142 },
	race = "venom",
	shy = true,

	retarget = false,
	prefers = {},
	steady = 100,

	says = {
		"I hope you are enjoying your sparring Sir or Ma'am!",
		"Threat level rising!",
		"Engaging in hostile interaction!",
		"Rrrtttarrrttarrrtta",
		"Please feel free to hit me Sir or Ma'am!",
		"klonk klonk klonk",
		"Self-diagnosis running.",
		"Battle simulation proceeding.",
		"Repairs initiated!",
	},

	attacks = {
		{ "melee", damage = { 2, 7 } },
	},

	armor = 7, defense = 10,
	defenses = {
		{ heals = { 10000, 50000 }, chance = 15, effect = "blue magic" },
	},
})
