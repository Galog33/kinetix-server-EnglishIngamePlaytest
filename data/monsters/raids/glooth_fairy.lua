monster("Glooth Fairy", {
	description = "Glooth Fairy",
	health = 59000, experience = 19000, speed = 130,
	outfit = { look = 600 },
	corpse = 20972,
	reward_boss = true,

	boss = { number = 1058, rank = "bane" },

	retarget = { every = 4, chance = 80 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, count = 199 }, -- gold coin
		{ "great health potion", chance = 40.3, count = 5 },
		{ 3035, chance = 37.17, count = 14 }, -- platinum coin
		{ "glooth steak", chance = 30.6, count = 5 },
		{ "great spirit potion", chance = 29, count = 5 },
		{ "small sapphire", chance = 17.7, count = 5 },
		{ "small ruby", chance = 16.1, count = 5 },
		{ 21103, chance = 14.63 }, -- glooth injection tube
		{ "small diamond", chance = 14.5, count = 5 },
		{ 238, chance = 11.27 }, -- great mana potion
		{ "small amethyst", chance = 10.8, count = 5 },
		{ 21143, chance = 10.55 }, -- glooth sandwich
		{ "glooth cape", chance = 8.43 },
		{ 9057, chance = 4.32, count = 2 }, -- small topaz
		{ 3032, chance = 3.6, count = 2 }, -- small emerald
		{ "blue gem", chance = 3.23 },
		{ 21183, chance = 2.4 }, -- glooth amulet
		{ 8775, chance = 1.92 }, -- gear wheel
		{ 21180, chance = 1.2 }, -- glooth axe
		{ 21158, chance = 1.2 }, -- glooth spear
		{ 21167, chance = 1.2 }, -- heat core
		{ 3039, chance = 0.98 }, -- red gem
		{ 5880, chance = 0.98 }, -- iron ore
		{ 3037, chance = 0.96 }, -- yellow gem
		{ 21179, chance = 0.72 }, -- glooth blade
		{ 21178, chance = 0.48 }, -- glooth club
		{ 21165, chance = 0.48 }, -- rubber cap
		{ 21292, chance = 0.48 }, -- feedbag
		{ 21144, chance = 0.28 }, -- bowl of glooth soup
	},

	resists = { energy = 5, earth = 100, fire = -5, holy = 15, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1900 } },
		{ element = "energy", damage = { 300, 4000 }, every = 1, chance = 7, radius = 6, effect = "energy hit" }, -- blue energy ultimate explosion
		{ "war golem skill reducer", chance = 10 }, -- reduces shield "yellow stars beam"
		{ "glooth fairy skill reducer", chance = 5 }, -- reduces magic level "great energy beam"
		{ slows = { by = 0.4, lasts = 60 }, chance = 20, radius = 6, effect = "poison area", aim = "target" }, -- paralyze, poison ultimate explosion
	},

	armor = 165, defense = 150, mitigation = 3.78,
	defenses = {
		{ heals = { 200, 250 }, every = 1, chance = 10, effect = "blue magic" },
		{ heals = { 7500, 8000 }, every = 1, chance = 1, effect = "blue magic" },
	},
})
