monster("Diamond Servant Replica", {
	health = 2000, experience = 1400, speed = 86,
	outfit = { look = 397 },
	race = "venom",
	corpse = 12496,
	illusionable = true, prey = false,

	bestiary = {
		number = 1326, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Replica Dungeon",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 100,
	avoids = { "fire" },
	events = { "ReplicaServantDeath" },

	loot = {
		{ 9655, chance = 5.04 }, -- gear crystal
		{ 8775, chance = 5.07 }, -- gear wheel
		{ 3031, chance = 94.13, count = 358 }, -- gold coin
		{ 5944, chance = 44.99 }, -- soul orb
		{ 3061, chance = 9.15 }, -- life crystal
		{ 237, chance = 5.98 }, -- strong mana potion
		{ 236, chance = 5.79 }, -- strong health potion
		{ 9063, chance = 5.32 }, -- crystal pedestal
		{ 3048, chance = 0.94 }, -- might ring
		{ 816, chance = 0.71 }, -- lightning pendant
		{ 3037, chance = 0.55 }, -- yellow gem
		{ 3073, chance = 0.53 }, -- wand of cosmic energy
		{ 12601, chance = 0.48 }, -- slime mould
		{ 7440, chance = 0.4 }, -- mastermind potion
		{ 9304, chance = 0.11 }, -- shockwave amulet
		{ 8050, chance = 0.02 }, -- crystalline armor
		{ 7428, chance = 0.013 }, -- bonebreaker
	},

	resists = { energy = 100, earth = 75, fire = 10, holy = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 40, attack = 40 },
		{ element = "energy", damage = { 100, 210 }, chance = 11, radius = 3, effect = "yellow energy" },
		{ element = "energy", damage = { 75, 125 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ "wyrm wave", damage = { 70, 120 }, chance = 9 },
	},

	armor = 25, defense = 45, mitigation = 0.83,
	defenses = {
		{ heals = { 50, 130 }, chance = 11, effect = "blue magic" },
		{ heals = 0, chance = 10, effect = "yellow energy" },
	},
})
