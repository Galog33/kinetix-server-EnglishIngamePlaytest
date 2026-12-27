monster("Ocyakao", {
	description = "Ocyakao",
	health = 700, experience = 490, speed = 200,
	outfit = { look = 259 },
	corpse = 7320,
	reward_boss = true, pushes_creatures = false,

	boss = { number = 970, rank = "nemesis" },

	retarget = { every = 60, chance = 60 },
	prefers = { nearest = 100 },
	steady = 80,

	says = { "Chikuva!", "Jinuma jamjam!", "Grrrr! Kisavuta!", "Suvituka siq chuqua!", "Kiyosa sipaju!", "Aiiee!" },

	loot = {
		{ 19083, chance = 0.2 }, -- silver raid token
		{ 3031, count = 20 }, -- gold coin
		{ 3578, count = 5 }, -- fish
		{ 3026 }, -- white pearl
		{ 5909 }, -- white piece of cloth
		{ 3286, chance = 37.5 }, -- mace
		{ 19369, chance = 0.2, unique = true }, -- eye of the storm
		{ 3441, chance = 37.57 }, -- bone shield
		{ 7381, chance = 25.05 }, -- mammoth whopper
		{ 7441, chance = 62.57 }, -- ice cube
		{ 7159, chance = 12.5 }, -- green perch
		{ 3580, chance = 12.52 }, -- northern pike
	},

	resists = { energy = -10, fire = 10, ice = 100, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 25, attack = 50 },
		{ element = "physical", damage = { 70, 185 }, chance = 10, range = 7, radius = 3, effect = "hit area", missile = "small stone", aim = "target" },
	},

	armor = 10, defense = 10, mitigation = 0.99,
})
