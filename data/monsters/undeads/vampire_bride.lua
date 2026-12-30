monster("Vampire Bride", {
	health = 1200, experience = 1050, speed = 100,
	outfit = { look = 312 },
	corpse = 8744,

	bestiary = {
		number = 483, class = "undead", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Drefia and Vampire Castle on Vengoth, Edron Vampire Crypt.",
	},

	prefers = { nearest = 80, weakest = 10, most_harmful = 10 },
	steady = 80,
	avoids = { "fire", "energy" },

	says = {
		"Kneel before your Mistress!",
		"Dead is the new alive.",
		"Come, let me kiss you, darling. Oh wait, I meant kill.",
		"Enjoy the pain - I know you love it.",
		"Are you suffering nicely enough?",
		"You won't regret you came to me, sweetheart.",
	},

	loot = {
		{ "gold coin", chance = 90, count = 149 },
		{ "strong mana potion", chance = 10.21 },
		{ "vampire teeth", chance = 10 },
		{ "platinum coin", chance = 9.91 },
		{ "moonlight rod", chance = 5.5 },
		{ "strong health potion", chance = 5 },
		{ "blood preservation", chance = 4.95 },
		{ "emerald bangle", chance = 1.1 },
		{ "hibiscus dress", chance = 1.03 },
		{ "small diamond", chance = 1.02, count = 2 },
		{ 8895, chance = 1.01 }, -- rusted armor
		{ 8923, chance = 0.97 }, -- velvet tapestry
		{ "boots of haste", chance = 0.22 },
		{ 649, chance = 0.2 }, -- flower bouquet
		{ "stone skin amulet", chance = 0.135 },
		{ "mysterious voodoo skull", chance = 0.122 },
		{ "blood goblet", chance = 0.06 },
		{ "leather whip", chance = 0.02 },
	},

	resists = { energy = 10, earth = 20, fire = -10, drown = 10, ice = 20, holy = -10, death = 100 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 190 } },
		{ element = "life drain", damage = { 60, 130 }, every = 3, chance = 15, range = 1, effect = "red magic" },
		{ element = "death", damage = { 60, 150 }, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "death", damage = { 60, 150 }, every = 4, chance = 5, range = 7, effect = "hearts", missile = "sudden death" },
		{ element = "energy", damage = { 60, 150 }, chance = 15, range = 7, missile = "energy" },
	},

	armor = 55, defense = 20, mitigation = 1.87,
	defenses = {
		{ heals = { 40, 80 }, chance = 15, effect = "blue magic" },
	},
})
