monster("Goblin Leader", {
	health = 50, experience = 75, speed = 60,
	outfit = { look = 61 },
	corpse = 6002,
	mana = 290, summonable = true, illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 377, class = "humanoid", kills = { 2, 3, 5 }, points = 30, stars = 2, occurrence = "very rare",
		places = "Way to Beregar, below Femor Hills (Tower Defence Quest), near Femor Hills during Goblin raid.",
	},

	prefers = { nearest = 100 },
	flees_below = 10,
	avoids = { "fire", "energy", "poison" },
	events = { "GoblinLeaderDeath" },

	says = {
		"Go go, Gobo attack!!",
		"Me the greenest and the meanest!",
		"Me have power to crush you!",
		"Goblinkiller! Catch him !!",
	},

	loot = {
		{ "gold coin", chance = 40, count = 10 },
		{ 3115, chance = 11.5 }, -- bone
		{ "mouldy cheese", chance = 9 },
		{ "dagger", chance = 10.3 },
		{ "short sword", chance = 15.4 },
		{ "bone club", chance = 1.3 },
		{ "leather helmet", chance = 16.67 },
		{ "leather armor", chance = 5 },
		{ "small axe", chance = 12.8 },
		{ 3578, chance = 15 }, -- fish
	},

	attacks = {
		{ "melee", damage = { 0, 50 } },
		{ element = "physical", damage = { 0, 45 }, chance = 15, range = 7, missile = "small stone" },
	},

	armor = 7, defense = 10, mitigation = 0.33,
})
