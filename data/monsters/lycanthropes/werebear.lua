monster("Werebear", {
	health = 2400, experience = 2100, speed = 110,
	outfit = { look = 720 },
	corpse = 22010,

	bestiary = {
		number = 1142, class = "lycanthrope", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Grimvale underground, were-beasts cave south-west of Edron and in the Last Sanctum east of Cormaya.",
	},

	flees_below = 200, steady = 80,
	avoids = { "fire" },

	shouts = { "GROOOWL", "GRRR" },

	loot = {
		{ 3035, chance = 100, count = 3 }, -- platinum coin
		{ 3031, chance = 97, count = 100 }, -- gold coin
		{ 22056, chance = 15.4 }, -- werebear skull
		{ 22057, chance = 15 }, -- werebear fur
		{ 3582, chance = 12.2, count = 3 }, -- ham
		{ 239, chance = 5.05 }, -- great health potion
		{ 5896, chance = 2.84 }, -- bear paw
		{ 5902, chance = 2.55 }, -- honeycomb
		{ 7643, chance = 2.21 }, -- ultimate health potion
		{ "small enchanted sapphire", chance = 1.68, count = 2 },
		{ 22083, chance = 1.22 }, -- moonlight crystals
		{ 22060, chance = 1.18 }, -- werewolf amulet
		{ 3081, chance = 1.02 }, -- stone skin amulet
		{ 7432, chance = 0.898 }, -- furry club
		{ 7439, chance = 0.8 }, -- berserk potion
		{ 7383, chance = 0.721 }, -- relic sword
		{ 3053, chance = 0.4 }, -- time ring
		{ 22085, chance = 0.3 }, -- fur armor
		{ 7452, chance = 0.3 }, -- spiked squelcher
		{ 22103, chance = 0.2 }, -- werebear trophy
		{ 7419, chance = 0.12 }, -- dreaded cleaver
	},

	resists = { physical = 5, energy = 15, earth = 50, fire = -5, ice = 10, holy = -5, death = 45 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 50, 485 } },
		{ hastens = { by = 0, lasts = 10 }, every = 4, chance = 20, radius = 7, effect = "poff", aim = "target" },
		{ element = "life drain", damage = { 65, 335 }, chance = 15, radius = 4, effect = "green magic" },
	},

	armor = 38, defense = 30, mitigation = 1.44,
	defenses = {
		{ heals = { 50, 100 }, chance = 25, effect = "blue magic" },
	},
})
