monster("Death Priest Shargon", {
	description = "Death Priest Shargon",
	health = 65000, experience = 20000, speed = 170,
	outfit = { look = 278, addons = 3 },
	corpse = 111, -- ASSUMED(15.40): the dead human drawn like the body of Quandon, which holds nothing
	reward_boss = true,

	boss = { number = 1047, rank = "bane" },

	retarget = { every = 5, chance = 8 },

	loot = {
		{ 3031, count = 99 }, -- gold coin
		{ 239, count = 3 }, -- great health potion
		{ 3069 }, -- necrotic rod
		{ 3035, count = 13 }, -- platinum coin
		{ 9058, chance = 25 }, -- gold ingot
		{ 238, chance = 10, count = 4 }, -- great mana potion
		{ 9056, chance = 9.09 }, -- black skull
		{ 8531, chance = 9.09 }, -- blood goblet
		{ 3002, chance = 0.1 }, -- voodoo doll. ASSUMED(15.40): the chance
	},

	resists = { energy = 3, earth = 60, fire = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 200, attack = 150 },
		{ element = "death", damage = { 0, 660 }, chance = 12, range = 7, radius = 6, effect = "death area", missile = "death" },
		{ element = "holy", damage = { 350, 1000 }, chance = 18, length = 6, spread = 2, effect = "purple energy" },
	},

	armor = 120, defense = 120,
	defenses = {
		{ heals = { 0, 699 }, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 2,
		{ "Lesser Death Minion", chance = 30 },
		{ "Greater Death Minion", chance = 30 },
	},
})
