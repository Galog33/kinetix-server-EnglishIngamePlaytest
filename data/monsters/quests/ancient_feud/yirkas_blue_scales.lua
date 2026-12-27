monster("Yirkas Blue Scales", {
	description = "Yirkas Blue Scales",
	health = 6300, experience = 4900, speed = 190,
	outfit = { look = 1196 },
	corpse = 31409,
	reward_boss = true,

	boss = { number = 1982, rank = "archfoe" },

	prefers = { nearest = 100 },

	loot = {
		{ 31559, count = 6 }, -- blue goanna scale
		{ 3035, count = 17 }, -- platinum coin
		{ 7643, count = 5 }, -- ultimate health potion
		{ 9058, chance = 11.54 }, -- gold ingot
		{ 24392, chance = 8.79 }, -- gemmed figurine
		{ 34102, chance = 8.24 }, -- yirkas' egg
		{ 31340, chance = 6.59 }, -- lizard heart
		{ 3038, chance = 3.85 }, -- green gem
		{ 3041, chance = 3.3 }, -- blue gem
		{ 821, chance = 3.3 }, -- magma legs
		{ 5741, chance = 3.3 }, -- skull helmet
		{ 3281, chance = 2.75 }, -- giant sword
		{ 7422, chance = 2.75 }, -- jade hammer
		{ 3342, chance = 2.75 }, -- war axe
		{ 7404, chance = 2.2 }, -- assassin dagger
		{ 3063, chance = 2.2 }, -- gold ring
		{ 23531, chance = 2.2 }, -- ring of green plasma
		{ 3366, chance = 1.65 }, -- magic plate armor
		{ 3420, chance = 1.1 }, -- demon shield
		{ 7440, chance = 1.1 }, -- mastermind potion
		{ 14247, chance = 1.1 }, -- ornate crossbow
		{ 10438, chance = 1.1 }, -- spellweaver's robe
		{ 7382, chance = 0.55 }, -- demonrage sword
		{ 8074, chance = 0.55 }, -- spellbook of mind control
		{ 21168, chance = 0.55 }, -- alloy legs
		{ 33778, chance = 0.36 }, -- raw watermelon tourmaline
		{ 34258, chance = 0.36 }, -- red silk flower
	},

	resists = { energy = 15, earth = 40, fire = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 }, over_time = { condition = "poison", total = 15, every = 4 } },
		{ element = "earth", damage = { 400, 500 }, chance = 30, length = 3, effect = "poison area" },
		{ element = "energy", damage = { 250, 350 }, chance = 30, range = 3, radius = 3, effect = "energy hit", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 400, 500 }, chance = 20, effect = "energy area", missile = "energy" },
		{ element = "energy", damage = { 200, 300 }, chance = 30, radius = 4, effect = "energy area" },
	},

	armor = 78, defense = 78,
	defenses = {
		{ hastens = { by = 0.35, lasts = 5 }, chance = 5, effect = "red magic" },
	},
})
