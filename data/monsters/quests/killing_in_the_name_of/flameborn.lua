monster("Flameborn", {
	description = "Flameborn",
	health = 3500, experience = 2550, speed = 130,
	outfit = { look = 322 },
	race = "fire",
	corpse = 9009,
	reward_boss = true,

	retarget = { every = 4, chance = 15 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3035 }, -- platinum coin
		{ 3035, count = 13 }, -- platinum coin
		{ 239, chance = 75.81 }, -- great health potion
		{ 10304 }, -- hellspawn tail
		{ 7368, chance = 19.35, count = 5 }, -- assassin star
		{ 7643, chance = 77.42 }, -- ultimate health potion
		{ 6499, chance = 35.48 }, -- demonic essence
		{ 3724, chance = 67.74, count = 2 }, -- red mushroom
		{ 9057, chance = 43.55, count = 4 }, -- small topaz
		{ 3371, chance = 67.74 }, -- knight legs
		{ 3369, chance = 20.97 }, -- warrior helmet
		{ 7452, chance = 6.45 }, -- spiked squelcher
		{ 7439, chance = 37.1 }, -- berserk potion
		{ 9056, chance = 20.97 }, -- black skull
		{ 9034, chance = 1.61 }, -- dracoyle statue
		{ 7421, chance = 3.23 }, -- onyx flail
		{ 12311, chance = 4.84 }, -- carrot on a stick
		{ 3419, chance = 29.03 }, -- crown shield
	},

	resists = { physical = 20, energy = 10, earth = 80, fire = 40, ice = -10, holy = 30, death = -5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ "fireball rune", damage = { 150, 175 }, chance = 20 },
		{ "hellspawn soulfire", chance = 10, range = 5 },
	},

	armor = 40, defense = 40, mitigation = 1.52,
	defenses = {
		{ heals = { 120, 230 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.27, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
