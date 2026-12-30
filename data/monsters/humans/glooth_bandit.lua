monster("Glooth Bandit", {
	health = 2600, experience = 2000, speed = 150,
	outfit = { look = 129, head = 115, body = 80, legs = 114, feet = 114 },
	corpse = 21882,
	pushes_creatures = false,

	bestiary = {
		number = 1119, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Underground Glooth Factory.",
	},

	retarget = { every = 5, chance = 5 },
	avoids = { "fire", "energy" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 3 }, -- platinum coin
		{ 21816, chance = 9.09 }, -- tainted glooth capsule
		{ 239, chance = 8.08 }, -- great health potion
		{ 238, chance = 7.142, count = 2 }, -- great mana potion
		{ 21203, chance = 5.555 }, -- glooth bag
		{ 7642, chance = 3.47 }, -- great spirit potion
		{ 7643, chance = 3.43 }, -- ultimate health potion
		{ 21814, chance = 3.03 }, -- glooth capsule
		{ 21146, chance = 2.6 }, -- glooth steak
		{ 9057, chance = 2.53, count = 2 }, -- small topaz
		{ 21143, chance = 2.46 }, -- glooth sandwich
		{ 3032, chance = 2.04, count = 2 }, -- small emerald
		{ 21158, chance = 1.01 }, -- glooth spear
		{ 21179, chance = 1 }, -- glooth blade
		{ 21178, chance = 1 }, -- glooth club
		{ 21180, chance = 1 }, -- glooth axe
		{ 3344, chance = 1 }, -- beastslayer axe
		{ 21183, chance = 0.999 }, -- glooth amulet
		{ 21165, chance = 0.727 }, -- rubber cap
		{ "terra hood", chance = 0.608 },
		{ 811, chance = 0.606 }, -- terra mantle
		{ 21164, chance = 0.586 }, -- glooth cape
		{ 813, chance = 0.5 }, -- terra boots
		{ 812, chance = 0.5 }, -- terra legs
		{ 3324, chance = 0.415 }, -- skull staff
		{ 3038, chance = 0.156 }, -- green gem
		{ 3342, chance = 0.0996 }, -- war axe
	},

	resists = { physical = 15, energy = 20, earth = 100, fire = -5, ice = 10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 68 },
		{ element = "physical", damage = { 60, 200 }, chance = 50, range = 8, missile = "arrow" },
	},

	armor = 46, defense = 32, mitigation = 2.63,
	defenses = {
		{ heals = { 200, 250 }, every = 3, chance = 35, effect = "blue magic" },
	},
})
