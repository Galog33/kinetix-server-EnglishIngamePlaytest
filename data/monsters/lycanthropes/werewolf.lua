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
	flees_below = 150, steady = 80,
	avoids = { "fire" },

	shouts = { "GRRR", "GRROARR" },

	loot = {
		{ 3031, chance = 98, count = 230 }, -- gold coin
		{ 22052, chance = 15 }, -- werewolf fangs
		{ "werewolf fur", chance = 10.65 },
		{ "plate shield", chance = 10.34 },
		{ 8895, chance = 8.35 }, -- rusted armor
		{ "brown mushroom", chance = 6.94 },
		{ "wolf paw", chance = 5.2 },
		{ "troll green", chance = 5.05 },
		{ "strong health potion", chance = 5 },
		{ "halberd", chance = 3 },
		{ "ultimate health potion", chance = 2.4 },
		{ "moonlight crystals", chance = 1.43 },
		{ "berserk potion", chance = 1.2 },
		{ "stone skin amulet", chance = 1 },
		{ "platinum amulet", chance = 0.87 },
		{ 3053, chance = 0.8 }, -- time ring
		{ "epee", chance = 0.56 },
		{ "relic sword", chance = 0.48 },
		{ "bonebreaker", chance = 0.4 },
		{ "dreaded cleaver", chance = 0.16 },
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

	armor = 34, defense = 40, mitigation = 1.31,
	defenses = {
		{ heals = { 120, 225 }, chance = 15, effect = "green magic" },
		{ hastens = { by = 0.4, lasts = 5 }, chance = 15, range = 7, effect = "purple sound" },
	},

	summons = {
		most = 2,
		{ "war wolf", chance = 40 },
	},
})
