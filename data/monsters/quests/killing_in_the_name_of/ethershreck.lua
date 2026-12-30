monster("Ethershreck", {
	description = "Ethershreck",
	health = 9500, experience = 5600, speed = 160,
	outfit = { look = 351 },
	race = "undead",
	corpse = 10445,
	light = { level = 4, color = 119 },
	reward_boss = true,

	retarget = { every = 4, chance = 5 },
	flees_below = 366, steady = 70,

	shouts = { "EMBRACE MY GIFTS!" },

	loot = {
		{ 10449 }, -- ghastly dragon head
		{ 3031, count = 230 }, -- gold coin
		{ 3035, count = 15 }, -- platinum coin
		{ 10450 }, -- undead heart
		{ 6499, chance = 97 }, -- demonic essence
		{ 9057, chance = 97, count = 10 }, -- small topaz
		{ 10406, chance = 76 }, -- zaoan halberd
		{ 7643, chance = 60 }, -- ultimate health potion
		{ 281, chance = 45 }, -- giant shimmering pearl (green)
		{ 282, chance = 45 }, -- giant shimmering pearl (brown)
		{ 10310, chance = 45 }, -- shiny stone
		{ 10451, chance = 37 }, -- jade hat
		{ 239, chance = 34, count = 3 }, -- great health potion
		{ 10386, chance = 30 }, -- zaoan shoes
		{ 238, chance = 26, count = 3 }, -- great mana potion
		{ 7642, chance = 26, count = 3 }, -- great spirit potion
		{ 10438, chance = 21 }, -- spellweaver's robe
		{ 10387, chance = 15 }, -- zaoan legs
		{ 10384, chance = 13 }, -- zaoan armor
		{ 10385, chance = 13 }, -- zaoan helmet
		{ 10389, chance = 10 }, -- sai
		{ 10388, chance = 8.7 }, -- drakinata
		{ 12801, chance = 2.17 }, -- golden can of oil
		{ "guardian boots", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "zaoan sword", chance = 0.34 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -10, energy = -10, earth = 100, fire = 10, ice = 50, holy = -15, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 80, attack = 100 },
		{ element = "life drain", damage = { 80, 230 }, chance = 15, range = 7, effect = "red magic" },
		{ "ghastly dragon curse", chance = 10, range = 7 },
		-- poison
		{ over_time = { condition = "poison", total = { 920, 1260 }, every = 2 }, chance = 10, range = 7, effect = "small clouds", missile = "death" },
		{ element = "life drain", damage = { 90, 350 }, chance = 20, range = 7, effect = "red magic" },
		{ element = "death", damage = { 70, 180 }, chance = 13, radius = 4, effect = "death area" },
	},

	armor = 45, defense = 35, mitigation = 2.77,
	defenses = {
		{ heals = { 70, 300 }, chance = 9, effect = "green magic" },
	},
})
