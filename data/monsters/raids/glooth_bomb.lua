monster("Glooth Bomb", {
	health = 250000, experience = 2600, speed = 40,
	outfit = { look = 680 },
	corpse = 21887,
	reward_boss = true,

	retarget = { every = 2, chance = 3 },

	loot = {
		{ 3031, count = 50 }, -- gold coin
		{ 239, count = 13 }, -- great health potion
		{ 238, count = 13 }, -- great mana potion
		{ 7642, count = 13 }, -- great spirit potion
		{ 3035, count = 30 }, -- platinum coin
		{ 21200, chance = 83.3, count = 2 }, -- moohtant horn
		{ 3030, chance = 50 }, -- small ruby
		{ 3037, chance = 33.33 }, -- yellow gem
		{ 5911, chance = 16.67 }, -- red piece of cloth
		{ 3098, chance = 16.67 }, -- ring of healing
		{ 3028, chance = 16.67, count = 5 }, -- small diamond
		{ 9057, chance = 16.67, count = 3 }, -- small topaz
		{ 21906, chance = 10 }, -- glooth glider gear wheel
		{ "gold ingot", chance = 9 }, -- ASSUMED(15.40): the chance
		{ 21170, chance = 5 }, -- gearwheel chain
	},

	resists = { physical = 85, energy = 85, earth = 85, fire = 85, ["life drain"] = 85, drown = 85, ice = 85, holy = 85, death = 85 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 110, attack = 50 },
		{ element = "physical", damage = { 100, 230 }, chance = 13, length = 3, effect = "groundshaker" },
		{ element = "physical", damage = { 100, 200 }, chance = 12, radius = 3, effect = "groundshaker" },
		{ element = "life drain", damage = { 50, 225 }, chance = 19, radius = 5, effect = "red magic" },
		{ element = "life drain", damage = { 150, 235 }, chance = 10, range = 7, radius = 4, effect = "explosion", missile = "large rock", aim = "target" },
	},

	armor = 40, defense = 45,
	defenses = {
		{ heals = { 50, 150 }, chance = 9, effect = "blue magic" },
	},
})
