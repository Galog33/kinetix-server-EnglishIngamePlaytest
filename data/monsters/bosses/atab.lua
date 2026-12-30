-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Mitmah Scout.
monster("Atab", {
	description = "Atab",
	health = 8100, experience = 6800, speed = 140,
	outfit = { look = 1701 },
	race = "venom",
	corpse = 44667,
	prey = false,

	boss = { number = 2438, rank = "bane" },

	distance = 4, avoids = { "energy" },

	says = {
		"You come with me now! FIGHT!",
		"IT BURNS!!!",
		"Crushing you will make me rise in their favour!",
		"The Mitmah are legion!",
		"Get out of here as long as you can!",
		"I FEEL ELECTRIFIED!!!",
		"FEEL THE WRATH OF PURE ENERGY!!!",
	},

	loot = {
		{ 44438, chance = 30 }, -- broken mitmah necklace. ASSUMED(15.40): the chance
		{ 44439, chance = 20 }, -- crystal of the mitmah. ASSUMED(15.40): the chance
		{ 44440, chance = 5 }, -- yapunac dagger. ASSUMED(15.40): the chance
		{ 44436, chance = 5 }, -- idol of tukh. ASSUMED(15.40): the chance
		{ 44673, chance = 5 }, -- the mitmah east key. ASSUMED(15.40): the chance
	},

	resists = { physical = 30, energy = -15, earth = 20, fire = 20, ice = -5, holy = 50, death = 50 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 150, 735 } },
		{ element = "earth", damage = { 450, 625 }, chance = 16, range = 7, effect = "poison hit", missile = "poison" },
		{ element = "physical", damage = { 300, 650 }, chance = 16, range = 7, radius = 2, effect = "explosion hit", missile = "spear", aim = "target" },
		{ element = "energy", damage = { 2000, 3800 }, chance = 5, radius = 5, effect = "energy area" },
		{ element = "death", damage = { 450, 715 }, chance = 14, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
	},

	armor = 45, defense = 45, mitigation = 3.59,
	defenses = {
		{ heals = { 450, 550 }, chance = 15, effect = "blue magic" },
	},
})
