monster("Chayenne", {
	description = "Chayenne",
	health = 100000, experience = 40000, speed = 150,
	outfit = { look = 155, head = 78, legs = 105, feet = 99 },
	corpse = 6081,
	reward_boss = true,

	retarget = { every = 2, chance = 10 },

	loot = {
		{ 6571, count = 2 }, -- surprise bag
		{ 281 }, -- giant shimmering pearl (green)
		{ 14681 }, -- anniversary cake
		{ 14682, unique = true }, -- chayenne's magical key
	},

	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 300, attack = 150, every = 3 },
		{ element = "mana drain", damage = { 0, 1500 }, chance = 15, range = 1 },
		{ element = "life drain", damage = { 0, 1250 }, chance = 15, range = 7, effect = "red magic" },
	},

	armor = 15, defense = 20,
	defenses = {
		{ heals = { 0, 10000 }, every = 1, chance = 1, effect = "blue magic" },
		{ heals = 1000, every = 3.5, chance = 30, effect = "blue magic" },
		{ becomes = { monster = "Devovorga", lasts = 10 }, chance = 10, effect = "energy hit" },
		{ becomes = { monster = "Chayenne", lasts = 10 }, chance = 10, effect = "energy hit" },
	},
})
