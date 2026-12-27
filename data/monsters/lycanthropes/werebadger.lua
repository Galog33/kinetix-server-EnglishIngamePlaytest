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
		{ 3031, chance = 97, count = 242 }, -- gold coin
		{ 3035, chance = 18.2, count = 5 }, -- platinum coin
		{ 8017, chance = 2 }, -- beetroot
		{ 3725, chance = 2 }, -- brown mushroom
		{ 268, chance = 2.21 }, -- mana potion
		{ 237, chance = 1.2 }, -- strong mana potion
		{ 3741, chance = 1.9 }, -- troll green
		{ 22051, chance = 0.95 }, -- werebadger claws
		{ 22055, chance = 0.78 }, -- werebadger skull
		{ 22086, chance = 0.2 }, -- badger boots
		{ 3055, chance = 0.16 }, -- platinum amulet
		{ 3098, chance = 0.43 }, -- ring of healing
		{ 8082, chance = 0.22 }, -- underworld rod
		{ 8094, chance = 0.2 }, -- wand of voodoo
		{ 22083, chance = 0.15 }, -- moonlight crystals
		{ 22060, chance = 0.2 }, -- werewolf amulet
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

	armor = 31, defense = 30, mitigation = 0.75,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},
})
