monster("Zushuka", {
	description = "zushuka", -- (immortal) // (mortal): lookType = 149, lookHead = 86, lookBody = 10, lookLegs = 11, lookFeet = 4, lookAddons = 0, lookMount = 0
	health = 15000, experience = 9000, speed = 110,
	outfit = { look = 149, body = 10, feet = 4 },
	corpse = 18265,
	reward_boss = true,

	boss = { number = 969, rank = "nemesis" },

	steady = 70,
	avoids = { "fire", "energy" },

	says = {
		"Cool down, will you?",
		"And stay cool.",
		"Your cold dead body will be a marvelous ice statue.",
		"Pay for your ignorance!",
		"Is this all you've got?",
		"Freeze!",
	},

	loot = {
		{ 3031, chance = 92, count = 200 }, -- gold coin
		{ 19083, chance = 92 }, -- silver raid token
		{ 7290, chance = 57 }, -- shard
		{ 7449, chance = 42 }, -- crystal sword
		{ 7642, chance = 42, count = 5 }, -- great spirit potion
		{ 3284, chance = 42 }, -- ice rapier
		{ 3052, chance = 42 }, -- life ring
		{ 7443, chance = 35 }, -- bullseye potion
		{ 819, chance = 35 }, -- glacier shoes
		{ 7440, chance = 35 }, -- mastermind potion
		{ 3035, chance = 35 }, -- platinum coin
		{ 5909, chance = 35, count = 2 }, -- white piece of cloth
		{ 7439, chance = 28 }, -- berserk potion
		{ 3041, chance = 28 }, -- blue gem
		{ 3574, chance = 28 }, -- mystic turban
		{ 815, chance = 21 }, -- glacier amulet
		{ 238, chance = 21, count = 5 }, -- great mana potion
		{ 5912, chance = 14 }, -- blue piece of cloth
		{ 3333, chance = 14 }, -- crystal mace
		{ 3085, chance = 14 }, -- dragon necklace
		{ 823, chance = 14 }, -- glacier kilt
		{ 824, chance = 14 }, -- glacier robe
		{ 9058, chance = 14 }, -- gold ingot
		{ 239, chance = 14, count = 5 }, -- great health potion
		{ 7459, chance = 14 }, -- pair of earmuffs
		{ 3324, chance = 14 }, -- skull staff
		{ 3079, chance = 7 }, -- boots of haste
		{ 829, chance = 7 }, -- glacier mask
		{ 5911, chance = 7 }, -- red piece of cloth
		{ 19365, chance = 7 }, -- trapped lightning
		{ 19366, chance = 3 }, -- icy culottes
		{ 7410, chance = 3 }, -- queen's sceptre
	},

	resists = { energy = -10, earth = 50, fire = 50, ice = 100, holy = 30, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 560 } },
		{ element = "ice", damage = { 0, 100 }, chance = 10, length = 8, effect = "ice attack" },
		{ element = "ice", damage = { 0, 110 }, chance = 20, range = 7, missile = "snowball" },
		{ element = "ice", damage = { 300, 750 }, chance = 10, length = 8, effect = "ice area" },
		{ becomes = { item = 7172, lasts = 4 }, chance = 10, range = 7, effect = "blue magic" },
		{ slows = { by = 0.33, lasts = 20 }, chance = 15, range = 7, effect = "ice tornado" },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 7500, 7515 }, every = 10, chance = 1, effect = "blue magic" },
		{ heals = { 200, 500 }, every = 3, chance = 15, effect = "blue magic" },
	},
})
