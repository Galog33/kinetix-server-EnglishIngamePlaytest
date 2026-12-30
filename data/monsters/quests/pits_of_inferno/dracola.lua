monster("Dracola", {
	description = "Dracola",
	health = 16200, experience = 11000, speed = 185,
	outfit = { look = 231 },
	race = "undead",
	corpse = 6306,
	reward_boss = true,

	boss = { number = 302, rank = "nemesis" },

	retarget = { every = 2, chance = 5 },
	steady = 95,

	says = { "Your new name is breakfast.", "I'm bad to the bone." },
	shouts = { "DEATH CAN'T STOP MY HUNGER!", "YOU ARE ALL DOOMED!" },

	loot = {
		{ 5944 }, -- soul orb
		{ 6546 }, -- dracola's eye
		{ 3383, chance = 29 }, -- dark armor
		{ 3031, chance = 29, count = 100 }, -- gold coin
		{ 3031, chance = 29, count = 100 }, -- gold coin
		{ 3035, chance = 20, count = 8 }, -- platinum coin
		{ 6299, chance = 14 }, -- death ring
		{ 3061, chance = 12 }, -- life crystal
		{ 5741, chance = 9 }, -- skull helmet
		{ 238, chance = 9, count = 4 }, -- great mana potion
		{ 239, chance = 9, count = 4 }, -- great health potion
		{ "small sapphire", chance = 8, count = 4 }, -- ASSUMED(15.40): the chance
		{ 6499, chance = 6, count = 4 }, -- demonic essence
		{ 5925, chance = 5, count = 3 }, -- hardened bone
		{ 3098, chance = 3 }, -- ring of healing. ASSUMED(15.40): the chance
		{ 7420, chance = 3 }, -- reaper's axe
		{ "magic plate armor", chance = 1.2 }, -- ASSUMED(15.40): the chance
	},

	resists = { earth = 100, fire = 100, drown = 100, ice = 100, holy = -10, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 700 } },
		{ element = "life drain", damage = { 800, 1000 }, every = 3, chance = 20, length = 8, spread = 3, effect = "green magic" },
		{ element = "earth", damage = { 120, 750 }, chance = 20, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		-- drown
		{ every = 1, chance = 20, length = 8, spread = 3, effect = "poff" }, -- it only shows; the file of Canary has a condition without damage
		{ element = "physical", damage = { 300, 870 }, chance = 20, range = 7, radius = 4, effect = "hit area", missile = "fire", aim = "target" },
		{ element = "physical", damage = { 0, 750 }, every = 3, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
		{ element = "earth", damage = { 50, 175 }, every = 1, chance = 23, range = 7, radius = 4, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "mana drain", damage = { 100, 200 }, chance = 10, range = 7 },
	},

	armor = 40, defense = 39,
	defenses = {
		{ heals = { 500, 1000 }, every = 4, chance = 10, effect = "blue magic" },
	},
})
