monster("Stabilizing Dread Intruder", {
	health = 2800, experience = 1900, speed = 145,
	outfit = { look = 882 },
	race = "venom",
	corpse = 23478,

	bestiary = {
		number = 1267, class = "extra dimensional", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Otherworld (Edron)",
	},

	retarget = { every = 2, chance = 25 },

	says = { "Whirr!" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, chance = 86.4, count = 5 }, -- platinum coin
		{ 23535, chance = 12.2 }, -- energy bar
		{ 238, chance = 10.8 }, -- great mana potion
		{ 23513, chance = 9.8 }, -- strange proto matter
		{ 23517, chance = 9.4 }, -- solid rage
		{ 23522, chance = 9 }, -- glistening bone
		{ 7643, chance = 8.7 }, -- ultimate health potion
		{ 23545, chance = 8.7 }, -- energy drink
		{ 7642, chance = 8.7 }, -- great spirit potion
		{ 16120, chance = 5.31 }, -- violet crystal shard
		{ 16125, chance = 5.27 }, -- cyan crystal fragment
		{ 3033, chance = 5, count = 2 }, -- small amethyst
		{ 16124, chance = 4.8 }, -- blue crystal splinter
		{ 3029, chance = 4.4, count = 2 }, -- small sapphire
		{ 3030, chance = 3.4, count = 2 }, -- small ruby
		{ "violet gem", chance = 0.195 },
	},

	resists = { physical = -5, energy = 80, fire = 20, ice = 5, holy = -5, death = 70 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "death", damage = { 200, 300 }, chance = 25, range = 4, radius = 4, effect = "death area", missile = "sudden death", aim = "target" },
		{ "dread intruder wave", damage = { 350, 450 }, chance = 25 },
	},

	armor = 46, defense = 50, mitigation = 2.18,
	defenses = {
		{ heals = { 80, 120 }, chance = 5, effect = "blue magic" },
	},
})
