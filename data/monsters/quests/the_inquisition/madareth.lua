monster("Madareth", {
	description = "Madareth",
	health = 75000, experience = 10000, speed = 165,
	outfit = { look = 12, head = 77, body = 78, legs = 80, feet = 79 },
	race = "fire",
	corpse = 7893,

	boss = { number = 414, rank = "bane" },

	retarget = { every = 5, chance = 8 },
	flees_below = 1200, steady = 85,

	says = {
		"I am going to play with yourself!",
		"Feel my wrath!",
		"No one matches my battle prowess!",
		"You will all die!",
	},

	loot = {
		{ 3031, count = 150 }, -- gold coin
		{ 8899, chance = 59 }, -- slightly rusted legs
		{ 8896, chance = 40 }, -- slightly rusted armor
		{ 7443, chance = 33 }, -- bullseye potion
		{ 239, chance = 30 }, -- great health potion
		{ 7642, chance = 30 }, -- great spirit potion
		{ 7440, chance = 28 }, -- mastermind potion
		{ 7439, chance = 23 }, -- berserk potion
		{ 238, chance = 21 }, -- great mana potion
		{ 6299, chance = 19 }, -- death ring
		{ 3067, chance = 19 }, -- hailstorm rod
		{ 2950, chance = 19 }, -- lute
		{ 3035, chance = 19, count = 26 }, -- platinum coin
		{ 3265, chance = 19 }, -- two handed sword
		{ 7404, chance = 16 }, -- assassin dagger
		{ 3092, chance = 16 }, -- axe ring
		{ 7643, chance = 16 }, -- ultimate health potion
		{ 8082, chance = 16 }, -- underworld rod
		{ 3093, chance = 14 }, -- club ring
		{ 6499, chance = 14 }, -- demonic essence
		{ 7407, chance = 14 }, -- haunted blade
		{ 2949, chance = 14 }, -- lyre
		{ 7418, chance = 14 }, -- nightmare blade
		{ 8084, chance = 14 }, -- springsprout rod
		{ 2966, chance = 14 }, -- war drum
		{ 3071, chance = 11 }, -- wand of inferno
		{ 8094, chance = 11 }, -- wand of voodoo
		{ 3046, chance = 10 }, -- magic light wand. ASSUMED(15.40): the chance
		{ 7416, chance = 9.5 }, -- bloody edge
		{ 7449, chance = 9.5 }, -- crystal sword
		{ 3098, chance = 9.5 }, -- ring of healing
		{ 5954, chance = 7, count = 2 }, -- demon horn
		{ 3052, chance = 7 }, -- life ring
		{ 7383, chance = 7 }, -- relic sword
		{ 3053, chance = 7 }, -- time ring
		{ 8092, chance = 7 }, -- wand of starstorm
		{ 2958, chance = 7 }, -- war horn
		{ 2948, chance = 7 }, -- wooden flute
		{ "small diamond", chance = 6.9, count = 2 }, -- ASSUMED(15.40): the chance
		{ 2965, chance = 4.7 }, -- didgeridoo
		{ 3097, chance = 4.7 }, -- dwarven ring
		{ 3284, chance = 4.7 }, -- ice rapier
		{ 7386, chance = 4.7 }, -- mercenary sword
		{ 3091, chance = 4.7 }, -- sword ring
		{ "boots of haste", chance = 1.5 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = 99, fire = -1, ice = 1, death = 95 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 2000 } },
		{ element = "energy", damage = { 180, 660 }, chance = 15, radius = 4, effect = "purple energy", aim = "target" },
		{ element = "death", damage = { 600, 850 }, chance = 10, length = 5, spread = 2, effect = "black smoke" },
		{ element = "mana drain", damage = { 0, 200 }, chance = 20, radius = 4, effect = "red magic", aim = "target" },
		{ element = "mana drain", damage = { 0, 250 }, chance = 5, radius = 5, effect = "red magic", aim = "target" },
	},

	armor = 48, defense = 46,
	defenses = {
		{ heals = { 400, 900 }, every = 3, chance = 14, effect = "blue magic" },
	},
})
