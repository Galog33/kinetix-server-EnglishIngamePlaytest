monster("Moohtant", {
	health = 3200, experience = 2600, speed = 130,
	outfit = { look = 607 },
	corpse = 20996,

	bestiary = {
		number = 1044, class = "humanoid", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Oramond Mountain Hideout, Oramond Minotaur Camp (northern camp), Underground Glooth Factory, Oramond Dungeon.",
	},

	retarget = { every = 2, chance = 3 },
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	loot = {
		{ 3031, count = 195 }, -- gold coin
		{ 3035, chance = 58.16, count = 2 }, -- platinum coin
		{ 21200, chance = 15.4, count = 2 }, -- moohtant horn
		{ 21199, chance = 11 }, -- giant pacifier
		{ 239, chance = 7.38, count = 3 }, -- great health potion
		{ 238, chance = 7.23, count = 3 }, -- great mana potion
		{ 3577, chance = 6.52 }, -- meat
		{ 3030, chance = 4.68, count = 2 }, -- small ruby
		{ 3028, chance = 4.4, count = 2 }, -- small diamond
		{ 5878, chance = 4.11 }, -- minotaur leather
		{ 3098, chance = 2.41 }, -- ring of healing
		{ 5911, chance = 2.38 }, -- red piece of cloth
		{ 21173, chance = 0.86 }, -- moohtant cudgel
		{ 3039, chance = 0.836 }, -- red gem
		{ 7452, chance = 0.795 }, -- spiked squelcher
		{ 3037, chance = 0.71 }, -- yellow gem
		{ 7427, chance = 0.28 }, -- chaos mace
		{ 9058, chance = 0.28 }, -- gold ingot
		{ 7401, chance = 0.28 }, -- minotaur trophy
	},

	resists = { energy = 15, earth = 100, fire = 5, ice = 15, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", skill = 110, attack = 50 },
		{ element = "physical", damage = { 100, 230 }, chance = 13, length = 3, effect = "groundshaker" },
		{ element = "physical", damage = { 100, 200 }, chance = 12, radius = 3, effect = "groundshaker" },
		{ element = "life drain", damage = { 50, 225 }, chance = 19, radius = 5, effect = "red magic" },
		{ element = "life drain", damage = { 150, 235 }, chance = 10, range = 7, radius = 4, effect = "explosion", missile = "large rock", aim = "target" },
	},

	armor = 42, defense = 45, mitigation = 1.74,
	defenses = {
		{ heals = { 50, 150 }, chance = 9, effect = "blue magic" },
	},
})
