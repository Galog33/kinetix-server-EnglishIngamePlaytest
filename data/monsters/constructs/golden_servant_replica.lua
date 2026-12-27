monster("Golden Servant Replica", {
	health = 2000, experience = 1250, speed = 105,
	outfit = { look = 396 },
	race = "venom",
	corpse = 12495,
	illusionable = true, prey = false,

	bestiary = {
		number = 1327, class = "construct", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "rare",
		places = "Replica Dungeon",
	},

	retarget = { every = 5, chance = 8 },
	prefers = { nearest = 100 },
	flees_below = 80,
	avoids = { "fire" },
	events = { "ReplicaServantDeath" },

	loot = {
		{ 3732, chance = 1.45 }, -- green mushroom
		{ 8775, chance = 0.94 }, -- gear wheel
		{ 3031, chance = 85.18, count = 270 }, -- gold coin
		{ 266, chance = 4.93 }, -- health potion
		{ 268, chance = 4.95 }, -- mana potion
		{ 3269, chance = 3.03 }, -- halberd
		{ 8072, chance = 0.52 }, -- spellbook of enlightenment
		{ 3049, chance = 0.45 }, -- stealth ring
		{ 12601, chance = 0.34 }, -- slime mould
		{ 12801, chance = 0.036 }, -- golden can of oil
		{ 3360, chance = 0.013 }, -- golden armor
		{ 3063, chance = 0.008 }, -- gold ring
	},

	resists = { energy = 25, earth = 80, fire = 15, ice = -5, holy = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 40, attack = 40 },
		{ element = "fire", damage = { 80, 110 }, chance = 11, length = 5, effect = "yellow energy" },
		{ element = "energy", damage = { 70, 110 }, chance = 15, range = 7, radius = 4, effect = "purple energy", missile = "energy", aim = "target" },
	},

	armor = 29, defense = 45, mitigation = 0.88,
	defenses = {
		{ heals = { 40, 70 }, chance = 13, effect = "blue magic" },
	},
})
