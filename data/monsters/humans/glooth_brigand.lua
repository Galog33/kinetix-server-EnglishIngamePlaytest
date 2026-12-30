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
		{ 21203, chance = 9.09, count = 2 }, -- glooth bag
		{ 21816, chance = 7.692 }, -- tainted glooth capsule
		{ 7642, chance = 3.54 }, -- great spirit potion
		{ 238, chance = 3.48 }, -- great mana potion
		{ 7643, chance = 3.45 }, -- ultimate health potion
		{ 21814, chance = 3.03 }, -- glooth capsule
		{ 21146, chance = 2.5 }, -- glooth steak
		{ 21143, chance = 2.47 }, -- glooth sandwich
		{ 281, chance = 1.5 }, -- giant shimmering pearl (green)
		{ 21178, chance = 1 }, -- glooth club
		{ "glooth blade", chance = 0.995 },
		{ 21158, chance = 0.991 }, -- glooth spear
		{ "glooth axe", chance = 0.985 },
		{ 21183, chance = 0.976 }, -- glooth amulet
		{ 830, chance = 0.703 }, -- terra hood
		{ 21165, chance = 0.639 }, -- rubber cap
		{ 811, chance = 0.599 }, -- terra mantle
		{ 813, chance = 0.502 }, -- terra boots
		{ "terra legs", chance = 0.499 },
		{ 814, chance = 0.395 }, -- terra amulet
		{ 3038, chance = 0.201 }, -- green gem
		{ 21167, chance = 0.156 }, -- heat core
		{ 7386, chance = 0.146 }, -- mercenary sword
		{ 7419, chance = 0.102 }, -- dreaded cleaver
		{ 7412, chance = 0.0535 }, -- butcher's axe
	},

	resists = { physical = 10, energy = 25, earth = 100, ice = 10, holy = -5, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 68 },
		{ element = "physical", damage = { 40, 200 }, chance = 50, range = 8, missile = "arrow" },
	},

	armor = 51, defense = 26, mitigation = 2.76,
	defenses = {
		{ heals = { 200, 245 }, every = 3, chance = 35, effect = "blue magic" },
	},
})
