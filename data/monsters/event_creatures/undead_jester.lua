monster("Undead Jester", {
	health = 355, experience = 5, speed = 112,
	outfit = { look = 273, legs = 114, addons = 2 },
	race = "undead",
	corpse = 18238,
	pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 388, class = "undead", kills = { 1, 2, 5 }, points = 10, stars = 1, occurrence = "very rare",
		places = "Ab'Dendriel, Ankrahmun, Carlin, Darashia, Edron, Kazordoon, Liberty Bay, Port Hope, Svargrond, Thais, Venore and Yalahar, during the raids of April.",
	},

	prefers = { nearest = 100 },
	distance = 4, flees_below = 107,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Who's bad?",
		"I have a cunning plan!",
		"Resistance is futile! You will be amused!",
		"Pull my finger!",
		"Why did the chicken cross the road? TO KILL YOU!!!",
		"I will teach you all to mock me!",
		"He who laughs last, laughs best!",
		"Th-Th-Th-That's all, folks!",
		"A zathroth priest, a druid and a paladin walk into a bar ...",
		"Haha!",
		"Doh!",
		"Zathroth made me do it!",
		"And now for something completely different!",
		"You think this is funny now?",
		"Are we having fun yet?",
		"Did I do that?",
	},

	-- From the statistics of the wiki (337 samples). ASSUMED(15.40): that the four limbs of the doll share the 3.6% of their name, and
	-- the chance of the red piece of cloth, which is listed without a number
	loot = {
		{ 3578, chance = 56 }, -- fish
		{ 8853, chance = 39 }, -- suspicious surprise bag
		{ 5912, chance = 1.8 }, -- blue piece of cloth
		{ 7159, chance = 1.8 }, -- green perch
		{ 5909, chance = 1.2 }, -- white piece of cloth
		{ 8781, chance = 0.9 }, -- part of a jester doll (left arm)
		{ 8782, chance = 0.9 }, -- part of a jester doll (right arm)
		{ 8783, chance = 0.9 }, -- part of a jester doll (left leg)
		{ 8784, chance = 0.9 }, -- part of a jester doll (right leg)
		{ 5914, chance = 0.71 }, -- yellow piece of cloth
		{ 3081, chance = 0.668 }, -- stone skin amulet
		{ 8780, chance = 0.59 }, -- the torso of a jester doll
		{ 7158, chance = 0.59 }, -- rainbow trout
		{ 5910, chance = 0.3 }, -- green piece of cloth
		{ 5913, chance = 0.3 }, -- brown piece of cloth
		{ 901, chance = 0.3 }, -- marlin
		{ 8779, chance = 0.3 }, -- the head of a jester doll
		{ 5911, chance = 0.1 }, -- red piece of cloth
	},

	resists = { energy = 10, earth = 100, fire = 20, ice = 30, holy = -20, death = 100 },
	immune = { "paralysis", "invisibility" },

	-- ASSUMED(15.40): the chance of each ability
	attacks = {
		{ "melee", damage = { 0, 3 } },
		{ drunk = 20, chance = 15, range = 7, effect = "cake", missile = "cake" },
		{ "undead jester paralyze", chance = 10 },
		{ "undead jester summon", chance = 10 },
	},

	armor = 3, defense = 5, mitigation = 0.2,
	defenses = {
		{ heals = { 10, 30 }, chance = 15, effect = "gift" },
		{ invisible = 10, chance = 10, effect = "death area" },
	},
})
