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
		{ 238, chance = 7.142 }, -- great mana potion
		{ 21203, chance = 5.555 }, -- glooth bag
		{ 9057, chance = 5.555, count = 2 }, -- small topaz
		{ 7642, chance = 5 }, -- great spirit potion
		{ 239, chance = 4.545 }, -- great health potion
		{ 21143, chance = 4 }, -- glooth sandwich
		{ 21814, chance = 3.03 }, -- glooth capsule
		{ 21179, chance = 2.5 }, -- glooth blade
		{ 21178, chance = 2.5 }, -- glooth club
		{ 21165, chance = 2 }, -- rubber cap
		{ 3032, chance = 1.492, count = 2 }, -- small emerald
		{ 21158, chance = 1.492 }, -- glooth spear
		{ 7643, chance = 1.492 }, -- ultimate health potion
		{ 21146, chance = 1 }, -- glooth steak
		{ 3324, chance = 1 }, -- skull staff
		{ 21164, chance = 1 }, -- glooth cape
		{ 3038, chance = 1 }, -- green gem
		{ 21180, chance = 1 }, -- glooth axe
		{ 3342, chance = 1 }, -- war axe
		{ 811, chance = 1 }, -- terra mantle
		{ 3344, chance = 1 }, -- beastslayer axe
		{ 21183, chance = 0.5 }, -- glooth amulet
		{ 813, chance = 0.5 }, -- terra boots
		{ 812, chance = 0.5 }, -- terra legs
	},

	resists = { physical = 15, energy = 20, earth = 100, fire = -5, ice = 10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 68 },
		{ element = "physical", damage = { 60, 200 }, chance = 50, range = 8, missile = "arrow" },
	},

	armor = 46, defense = 32, mitigation = 1.65,
	defenses = {
		{ heals = { 200, 250 }, every = 3, chance = 35, effect = "blue magic" },
	},
})
