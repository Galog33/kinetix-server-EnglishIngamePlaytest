monster("Werebear", {
	health = 2400, experience = 2100, speed = 110,
	outfit = { look = 720 },
	corpse = 22010,

	bestiary = {
		number = 1142, class = "lycanthrope", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Grimvale underground, were-beasts cave south-west of Edron and in the Last Sanctum east of Cormaya.",
	},

	flees_below = 275, steady = 80,
	avoids = { "fire" },

	shouts = { "GROOOWL", "GRRR" },

	loot = {
		{ 3031, chance = 97, count = 242 }, -- gold coin
		{ 3035, chance = 18.2, count = 5 }, -- platinum coin
		{ 239, chance = 1.2, count = 2 }, -- great health potion
		{ 7643, chance = 2.21 }, -- ultimate health potion
		{ 238, chance = 1.2 }, -- great mana potion
		{ 5896, chance = 0.8 }, -- bear paw
		{ 3582, chance = 1.9, count = 2 }, -- ham
		{ 5902, chance = 0.45 }, -- honeycomb
		{ 22057, chance = 0.58 }, -- werebear fur
		{ 7439, chance = 0.8 }, -- berserk potion
		{ 22056, chance = 0.56 }, -- werebear skull
		{ 3081, chance = 0.43 }, -- stone skin amulet
		{ 7419, chance = 0.12 }, -- dreaded cleaver
		{ 22085, chance = 0.3 }, -- fur armor
		{ 7432, chance = 0.4 }, -- furry club
		{ 22060, chance = 0.1 }, -- werewolf amulet
		{ 7383, chance = 0.2 }, -- relic sword
		{ 7452, chance = 0.3 }, -- spiked squelcher
		{ 3053, chance = 0.4 }, -- time ring
		{ 22103, chance = 0.2 }, -- werebear trophy
		{ 22083, chance = 0.2 }, -- moonlight crystals
	},

	resists = { physical = 5, energy = 15, earth = 50, fire = -5, ice = 10, holy = -5, death = 45 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 50, 485 } },
		{ hastens = { by = 0, lasts = 10 }, every = 4, chance = 20, radius = 7, effect = "poff", aim = "target" },
		{ element = "life drain", damage = { 65, 335 }, chance = 15, radius = 4, effect = "green magic" },
	},

	armor = 38, defense = 30, mitigation = 0.91,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
