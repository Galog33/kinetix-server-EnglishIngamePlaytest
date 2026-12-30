monster("Werebadger", {
	health = 1700, experience = 1600, speed = 130,
	outfit = { look = 729 },
	corpse = 22067,

	bestiary = {
		number = 1144, class = "lycanthrope", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Grimvale: -1 floor from ground level, also seen on surface during full moon (12th-14th of every month). Also in the were-beasts cave south-west of Edron and in the Last Sanctum.",
	},

	flees_below = 275, steady = 80,

	says = { "Sniff Sniff" },
	shouts = { "SNUFFLE" },

	loot = {
		{ 3035, chance = 100, count = 3 }, -- platinum coin
		{ 3031, chance = 97, count = 75 }, -- gold coin
		{ 8017, chance = 25.7 }, -- beetroot
		{ 22051, chance = 15.2 }, -- werebadger claws
		{ 22055, chance = 14.7 }, -- werebadger skull
		{ 3725, chance = 7.15 }, -- brown mushroom
		{ 268, chance = 5.35 }, -- mana potion
		{ 3741, chance = 5.1 }, -- troll green
		{ 237, chance = 3.92 }, -- strong mana potion
		{ 22083, chance = 2.12 }, -- moonlight crystals
		{ "great mana potion", chance = 1.83 },
		{ "small enchanted amethyst", chance = 1.46, count = 2 },
		{ 22086, chance = 0.941 }, -- badger boots
		{ 3098, chance = 0.842 }, -- ring of healing
		{ 22060, chance = 0.616 }, -- werewolf amulet
		{ 3055, chance = 0.587 }, -- platinum amulet
		{ 8082, chance = 0.22 }, -- underworld rod
		{ 8094, chance = 0.2 }, -- wand of voodoo
		{ 22101, chance = 0.1 }, -- werebadger trophy
	},

	resists = { physical = 5, energy = 10, earth = 50, fire = -5, ice = -5, holy = -5, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 50, attack = 60, over_time = { condition = "poison", total = 140, every = 4 } },
		{ element = "life drain", damage = { 21, 150 }, chance = 20, range = 7, effect = "biting plant", missile = "earth" },
		{ element = "earth", damage = { 10, 100 }, chance = 15, length = 8, effect = "biting plant" },
		{ hastens = { by = 0, lasts = 10 }, every = 4, chance = 20, radius = 7, effect = "poff", aim = "target" },
	},

	armor = 31, defense = 30, mitigation = 1.18,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
