monster("Sandcrawler", {
	health = 30, experience = 20, speed = 80,
	outfit = { look = 350 },
	race = "venom",
	corpse = 10440,
	mana = 250, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 641, class = "vermin", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Zao Steppe, Raging Mage tower, Ankrahmun Desert, Darashia Desert, Drefia.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Chrk chrk!" },

	loot = {
		{ "gold coin", chance = 33.333, count = 6 },
		{ "sandcrawler shell", chance = 2.173 },
	},

	resists = { fire = -10 },

	attacks = {
		{ "melee", damage = { 0, 3 } },
	},

	armor = 2, defense = 10, mitigation = 0.07,
})
