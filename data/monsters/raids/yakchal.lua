monster("Yakchal", {
	description = "Yakchal",
	health = 5750, experience = 4400, speed = 110,
	outfit = { look = 149, head = 9, legs = 85, feet = 85, addons = 1 },
	corpse = 18265,
	reward_boss = true,

	boss = { number = 336, rank = "nemesis" },

	retarget = { every = 2, chance = 5 },
	distance = 4, flees_below = 100, steady = 50,
	avoids = { "energy" },

	says = { "You are mine!", "I will make you all pay!", "No one will stop my plans!", "You are responsible for this!" },
	shouts = { "YOU BETTER DIE TO MY MINIONS BECAUSE YOU'LL WISH YOU DID IF I COME FOR YOU!", "DESTROY THE INFIDELS" },

	loot = {
		{ 7290 }, -- shard
		{ 3031, chance = 97, count = 283 }, -- gold coin
		{ 5912, chance = 74 }, -- blue piece of cloth
		{ 7440, chance = 65 }, -- mastermind potion
		{ 9058, chance = 33 }, -- gold ingot
		{ 7449, chance = 22 }, -- crystal sword
		{ 3085, chance = 15 }, -- dragon necklace
		{ 823, chance = 12 }, -- glacier kilt
		{ 238, chance = 9.5 }, -- great mana potion
		{ 7443, chance = 8 }, -- bullseye potion
		{ 824, chance = 8 }, -- glacier robe
		{ 3324, chance = 8 }, -- skull staff
		{ 7459, chance = 6.35 }, -- pair of earmuffs
		{ 7439, chance = 4.7 }, -- berserk potion
		{ 3052, chance = 4.7 }, -- life ring
		{ 7410, chance = 4.7 }, -- queen's sceptre
		{ "crystal mace", chance = 1.7 }, -- ASSUMED(15.40): the chance
		{ 3079, chance = 1.5 }, -- boots of haste
		{ 3732, chance = 1.5 }, -- green mushroom
	},

	resists = { energy = -5, earth = 80, holy = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 389 } },
		{ element = "ice", damage = { 0, 430 }, chance = 18, radius = 4, effect = "ice area", missile = "small ice", aim = "target" },
		{ element = "physical", damage = { 200, 300 }, every = 3, chance = 34, range = 7, radius = 3, effect = "hit area", missile = "snowball", aim = "target" },
		{ slows = { by = 0.3, lasts = 20 }, chance = 10, range = 7, effect = "red magic" },
	},

	armor = 15, defense = 20, mitigation = 2.77,
	defenses = {
		{ heals = { 50, 100 }, every = 1, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 4,
		{ "Ice Golem", every = 1, chance = 13 },
	},
})
