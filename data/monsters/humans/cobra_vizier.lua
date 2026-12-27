monster("Cobra Vizier", {
	health = 8500, experience = 7650, speed = 160,
	outfit = { look = 1217, head = 19, body = 19, legs = 67, feet = 78 },
	corpse = 31639,

	bestiary = {
		number = 1824, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Cobra Bastion.",
	},

	prefers = { nearest = 100 },

	says = { "Feel the cobras wrath!" },
	shouts = { "COMBINE FORCES MY BRETHEN!", "OH NO, YOU WON'T!" },

	loot = {
		{ "platinum coin", chance = 85.48, count = 4 },
		{ "terra rod", chance = 43 },
		{ "snakebite rod", chance = 20.97 },
		{ "cobra crest", chance = 16.13 },
		{ "terra hood", chance = 13.71 },
		{ "cyan crystal fragment", chance = 10.805 },
		{ "terra boots", chance = 9.68 },
		{ 281, chance = 8.87 }, -- giant shimmering pearl (green)
		{ 3039, chance = 6.45 }, -- red gem
		{ "emerald bangle", chance = 5.65 },
		{ "gemmed figurine", chance = 4.84 },
		{ "green crystal fragment", chance = 3.23 },
		{ "red crystal fragment", chance = 3.23 },
		{ "serpent sword", chance = 2.42 },
		{ "violet crystal shard", chance = 2.42 },
		{ "green gem", chance = 1.61 },
		{ "onyx chip", chance = 1.61, count = 3 },
	},

	resists = { physical = 10, earth = 100, holy = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 480 } },
		{ "explosion wave", damage = { 280, 400 }, chance = 15 },
		{ element = "earth", damage = { 350, 520 }, chance = 12, radius = 4, effect = "green rings", missile = "small earth", aim = "target" },
		{ "death chain", damage = { 550, 800 }, every = 4, chance = 30, range = 3 },
	},

	armor = 82, defense = 82, mitigation = 2.31,
	defenses = {
		{ hastens = { by = 0.25, lasts = 5 }, chance = 8, effect = "green magic" },
	},

	on_spawn = function(monster)
		monster:handleCobraOnSpawn()
	end,
})
