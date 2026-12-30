monster("Cave Chimera", {
	health = 8000, experience = 6800, speed = 115,
	outfit = { look = 1406, head = 60, body = 77, legs = 64, feet = 70, addons = 3 },
	corpse = 36768,
	light = { level = 3, color = 100 },

	bestiary = {
		number = 2096, class = "vermin", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Dwelling of the Forgotten",
	},

	distance = 4, steady = 70,

	says = { "Gruaaar!", "Ssssluurp!" },

	loot = {
		{ "platinum coin", chance = 100, count = 24 },
		{ "great spirit potion", chance = 22.068, count = 2 },
		{ "ultimate health potion", chance = 17.5 },
		{ "gold ingot", chance = 16.739 },
		{ "violet gem", chance = 6.09 },
		{ "violet crystal shard", chance = 5.329 },
		{ "cave chimera leg", chance = 3.806 },
		{ "cave chimera head", chance = 3.045 },
		{ "yellow gem", chance = 2.328 },
		{ "glacier amulet", chance = 2.17 },
		{ 281, chance = 1.522 }, -- giant shimmering pearl (green)
		{ 23529, chance = 1.505 }, -- ring of blue plasma
		{ "glacier kilt", chance = 1.348 },
		{ "gold ring", chance = 1.251 },
		{ "fur armor", chance = 0.849 },
		{ "gemmed figurine", chance = 0.849 },
		{ "ornate crossbow", chance = 0.744 },
		{ "crystal crossbow", chance = 0.158 },
		{ "composite hornbow", chance = 0.088 },
		{ "elvish bow", chance = 0.07 },
	},

	resists = { energy = 20, earth = -10, ice = 10, death = -10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "holy", damage = { 600, 700 }, chance = 30, range = 4, radius = 3, effect = "holy", missile = "holy", aim = "target" },
		{ element = "ice", damage = { 560, 650 }, chance = 60, radius = 4, effect = "blue spark" },
		{ element = "ice", damage = { 750, 850 }, chance = 40, range = 4, missile = "ice" },
	},

	armor = 60, defense = 60, mitigation = 2.99,
	defenses = {
		{ heals = { 200, 700 }, chance = 15, effect = "blue magic" },
	},
})
