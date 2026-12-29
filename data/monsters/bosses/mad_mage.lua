monster("Mad Mage", {
	description = "mad mage",
	health = 2500, experience = 1800, speed = 120,
	outfit = { look = 394, addons = 1 },
	corpse = 12079,
	light = { level = 4, color = 204 },
	reward_boss = true,

	boss = { number = 703, rank = "bane" },

	retarget = { every = 5, chance = 30 },
	distance = 4,

	says = {
		"Did it not come to your mind that I placed them here for a reason?",
		"Now I have to create new servants! Do you want to spread this pest beyond these safe walls?",
		"What have you done!",
	},

	loot = {
		{ 3031, count = 340 }, -- gold coin
		{ 3035, chance = 48, count = 5 }, -- platinum coin
		{ 237, chance = 21, count = 5 }, -- strong mana potion
		{ 236, chance = 17, count = 5 }, -- strong health potion
		{ 3062, chance = 9 }, -- mind stone
		{ 3049, chance = 6 }, -- stealth ring
		{ 7368, chance = 4, count = 4 }, -- assassin star
		{ 3728, chance = 4, count = 3 }, -- dark mushroom
		{ 5911, chance = 5 }, -- red piece of cloth
		{ 3033, chance = 4, count = 3 }, -- small amethyst
		{ 12599, chance = 1.68, unique = true }, -- mage's cap
		{ 7443, chance = 1.1 }, -- bullseye potion
		{ 9027, chance = 0.74 }, -- crystal of focus
		{ 3079, chance = 2.37 }, -- boots of haste
		{ 11454, chance = 0.37 }, -- luminous orb
		{ 2995, chance = 1.37 }, -- piggy bank
		{ 3006, chance = 1.37 }, -- ring of the sky
		{ 8073, chance = 2.37 }, -- spellbook of warding
	},

	resists = { physical = -20, energy = 100, fire = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "fire", damage = { 0, 200 }, every = 1, chance = 12, range = 7, missile = "fire" },
		{ element = "mana drain", damage = { 0, 120 }, every = 1.4, chance = 24, range = 6, missile = "ice" },
		{ leaves = "fire field", every = 1.6, chance = 20, range = 7, radius = 3, missile = "fire", aim = "target" },
		{ element = "energy", damage = { 100, 200 }, chance = 15, radius = 4, effect = "big clouds" },
	},

	armor = 20, defense = 20,
	defenses = {
		{ heals = { 35, 80 }, chance = 25, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "Golden Servant", every = 1, chance = 10 },
	},
})
