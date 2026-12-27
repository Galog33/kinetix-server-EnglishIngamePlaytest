monster("Werewolf", {
	health = 1955, experience = 1900, speed = 140,
	outfit = { look = 308 },
	corpse = 18099,
	pushes_creatures = false,

	bestiary = {
		number = 510, class = "lycanthrope", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Vengoth Castle, Vengoth Werewolf Cave, Grimvale, were-beasts cave south-west of Edron.",
	},

	prefers = { nearest = 100 },
	flees_below = 300, steady = 80,
	avoids = { "fire" },

	shouts = { "GRRR", "GRROARR" },

	loot = {
		{ 3031, chance = 98, count = 230 }, -- gold coin
		{ 3053, chance = 0.8 }, -- time ring
		{ "platinum amulet", chance = 0.87 },
		{ "stone skin amulet", chance = 1 },
		{ "halberd", chance = 3 },
		{ "epee", chance = 0.56 },
		{ "plate shield", chance = 10.34 },
		{ "brown mushroom", chance = 6.94 },
		{ "troll green", chance = 1.9 },
		{ "wolf paw", chance = 5.2 },
		{ "relic sword", chance = 0.48 },
		{ "dreaded cleaver", chance = 0.16 },
		{ "bonebreaker", chance = 0.4 },
		{ "berserk potion", chance = 1.2 },
		{ "strong health potion", chance = 5 },
		{ "ultimate health potion", chance = 2.4 },
		{ 8895, chance = 0.21 }, -- rusted armor
		{ 22052, chance = 15 }, -- werewolf fangs
		{ "werewolf fur", chance = 10.65 },
	},

	resists = { energy = 15, earth = 75, fire = -5, ice = -5, holy = -5, death = 55 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ becomes = { monster = "werewolf", lasts = 2 }, chance = 1, radius = 1, effect = "blue sound", aim = "target" },
		{ element = "life drain", damage = { 80, 200 }, chance = 10, length = 4, spread = 2, effect = "red sound" },
		{ element = "physical", damage = 0, chance = 40, radius = 3, effect = "white sound" },
		{ element = "physical", damage = 0, chance = 10, radius = 1, effect = "green sound" },
		{ "werewolf skill reducer", chance = 15, range = 1 },
	},

	armor = 36, defense = 40, mitigation = 0.83,
	defenses = {
		{ heals = { 120, 225 }, chance = 15, effect = "green magic" },
		{ hastens = { by = 0.4, lasts = 5 }, chance = 15, range = 7, effect = "purple sound" },
	},

	summons = {
		most = 2,
		{ "war wolf", chance = 40 },
	},
})
