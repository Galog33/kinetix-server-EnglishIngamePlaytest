monster("The Brainstealer", {
	description = "The Brainstealer",
	health = 300000, experience = 72000, speed = 425,
	outfit = { look = 1412, head = 94, body = 88, legs = 88, feet = 114 },
	race = "undead",
	corpse = 36843,
	reward_boss = true, shy = true,

	boss = { number = 2055, rank = "archfoe" },

	prefers = {},

	says = {
		"Feel the power of death unleashed!",
		"I will rule again and my realm of death will span the world!",
		"My lich-knights will conquer this world for me!",
	},

	loot = {
		{ "platinum coin", count = { 10, 50 } },
		{ "crystal coin", count = 5 },
		{ "violet gem", chance = 50 },
		{ "mastermind potion", chance = 50 },
		{ 49271, chance = 50 }, -- transcendence potion
		{ "moonstone", chance = 50 },
		{ "ultimate spirit potion", chance = 50 },
		{ "white gem", chance = 50 },
		{ "brainstealer's tissue", chance = 6 },
		{ "brainstealer's brain", chance = 5 },
		{ "brainstealer's brainwave", chance = 2.5 },
		{ "eldritch breeches", chance = 0.18 },
		{ "eldritch monk boots", chance = 0.18 },
		{ "eldritch cowl", chance = 0.24 },
		{ "eldritch hood", chance = 0.225 },
		{ "eldritch bow", chance = 0.21 },
		{ "eldritch quiver", chance = 0.25 },
		{ "eldritch claymore", chance = 0.13 },
		{ "eldritch greataxe", chance = 0.11 },
		{ "eldritch warmace", chance = 0.32 },
		{ "eldritch crescent moon spade", chance = 0.15 },
		{ "eldritch shield", chance = 0.18 },
		{ "eldritch cuirass", chance = 0.16 },
		{ "eldritch folio", chance = 0.17 },
		{ "eldritch tome", chance = 0.19 },
		{ "eldritch rod", chance = 0.2 },
		{ "eldritch wand", chance = 0.18 },
		{ "gilded eldritch claymore", chance = 0.14 },
		{ "gilded eldritch greataxe", chance = 0.12 },
		{ "gilded eldritch warmace", chance = 0.1 },
		{ "gilded eldritch wand", chance = 0.08 },
		{ "gilded eldritch rod", chance = 0.06 },
		{ "gilded eldritch bow", chance = 0.05 },
		{ "gilded eldritch crescent moon spade", chance = 0.06 },
		{ "eldritch crystal", chance = 0.03 },
	},

	resists = { physical = 10, energy = 3, fire = 5, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 900 } },
		{ element = "death", damage = { 1200, 1900 }, chance = 20, range = 7, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "life drain", damage = { 700, 1000 }, chance = 20, radius = 4, effect = "blood" },
		{ element = "life drain", damage = { 1200, 1600 }, chance = 10, length = 8, effect = "electric spark" },
	},

	armor = 78, defense = 78, mitigation = 3.27,
	defenses = {
		{ heals = { 1450, 5350 }, chance = 15, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "brain parasite", every = 4, chance = 20, most = 1 },
	},
})
