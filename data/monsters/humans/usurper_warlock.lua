monster("Usurper Warlock", {
	health = 7500, experience = 7000, speed = 165,
	outfit = { look = 1316, head = 57, body = 2, legs = 21, feet = 95 },
	corpse = 34184,

	bestiary = {
		number = 1974, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Bounac, the Order of the Lion settlement.",
	},

	prefers = { nearest = 100 },
	steady = 70,
	side = "lion usurper", fights = { "player", "lion" },

	says = { "What, are you afraid? So you should be!", "Die in the flames of true righteousness!" },

	loot = {
		{ "platinum coin", chance = 77.111, count = 4 },
		{ "gold ingot", chance = 11.778 },
		{ "lion cloak patch", chance = 8.444 },
		{ "lion crest", chance = 8.222 },
		{ "black pearl", chance = 5.778 },
		{ "terra hood", chance = 4.667 },
		{ 281, chance = 3.91 }, -- giant shimmering pearl (green)
		{ "lightning headband", chance = 3.778 },
		{ "green gem", chance = 3.556 },
		{ "springsprout rod", chance = 2.667 },
		{ "knight legs", chance = 2.57 },
		{ "ham", chance = 2.444 },
		{ "magma monocle", chance = 1.778 },
		{ "wand of cosmic energy", chance = 1.778 },
		{ "wand of starstorm", chance = 1.37 },
		{ "underworld rod", chance = 1.333 },
	},

	resists = { physical = 10, fire = 5, ice = 30, holy = 32, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 }, effect = "blood" },
		{ "singledeathchain", damage = { 250, 530 }, every = 6, chance = 15, range = 5 },
		{ "singleicechain", damage = { 150, 450 }, every = 6, chance = 18, range = 5 },
		{ element = "ice", damage = { 200, 450 }, every = 4, chance = 12, radius = 4, effect = "ice attack", missile = "ice", aim = "target" }, -- avalanche
	},

	armor = 80, defense = 50, mitigation = 3.59,
})
