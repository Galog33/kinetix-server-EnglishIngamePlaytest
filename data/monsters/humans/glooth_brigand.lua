monster("Glooth Brigand", {
	health = 2400, experience = 1900, speed = 160,
	outfit = { look = 137, head = 114, body = 114, legs = 110, feet = 114 },
	corpse = 21888,
	pushes_creatures = false,

	bestiary = {
		number = 1120, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Underground Glooth Factory.",
	},

	retarget = { every = 5, chance = 5 },
	avoids = { "fire", "energy" },

	loot = {
		{ 3031, count = 100 }, -- gold coin
		{ 3035, count = 3 }, -- platinum coin
		{ 21203, chance = 9.09 }, -- glooth bag
		{ 21816, chance = 7.692 }, -- tainted glooth capsule
		{ 238, chance = 5.882 }, -- great mana potion
		{ 21143, chance = 4 }, -- glooth sandwich
		{ 21814, chance = 3.03 }, -- glooth capsule
		{ 7642, chance = 2.5 }, -- great spirit potion
		{ 21146, chance = 2 }, -- glooth steak
		{ 7643, chance = 2 }, -- ultimate health potion
		{ 21178, chance = 1.515 }, -- glooth club
		{ 21183, chance = 1.515 }, -- glooth amulet
		{ 7386, chance = 1 }, -- mercenary sword
		{ 811, chance = 1 }, -- terra mantle
		{ 281, chance = 1 }, -- giant shimmering pearl (green)
		{ 814, chance = 1 }, -- terra amulet
		{ 7412, chance = 1 }, -- butcher's axe
		{ 3038, chance = 1 }, -- green gem
		{ 813, chance = 0.502 }, -- terra boots
		{ 7419, chance = 0.502 }, -- dreaded cleaver
		{ 21167, chance = 0.502 }, -- heat core
		{ 21158, chance = 0.502 }, -- glooth spear
		{ 21165, chance = 0.502 }, -- rubber cap
		{ 830, chance = 0.502 }, -- terra hood
	},

	resists = { physical = 10, energy = 25, earth = 100, ice = 10, holy = -5, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 68 },
		{ element = "physical", damage = { 40, 200 }, chance = 50, range = 8, missile = "arrow" },
	},

	armor = 51, defense = 26, mitigation = 1.74,
	defenses = {
		{ heals = { 200, 245 }, every = 3, chance = 35, effect = "blue magic" },
	},
})
