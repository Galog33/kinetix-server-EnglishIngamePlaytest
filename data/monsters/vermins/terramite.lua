monster("Terramite", {
	health = 365, experience = 160, speed = 111,
	outfit = { look = 346 },
	race = "venom",
	corpse = 10430,
	mana = 505, summonable = true, convinceable = true, illusionable = true, pushable = true, pushes_items = false, pushes_creatures = false,

	bestiary = {
		number = 631, class = "vermin", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Steppe of Zao, Lion's Rock, Zao Terramite Caves, Darama Terramite Cave, Terramite Breeding Tunnels. Also raids desert north of Ankrahmun.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy", "poison" },

	says = { "Zrp zrp!" },

	loot = {
		{ "gold coin", chance = 97.52, count = 45 },
		{ "terramite shell", chance = 7.73 },
		{ "terramite eggs", chance = 4.68, count = 3 },
		{ "terramite legs", chance = 14.88 },
	},

	resists = { physical = 5, energy = -5, earth = 20, fire = -10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 100 } },
		{ element = "earth", damage = { 5, 16 }, chance = 15, range = 7, missile = "poison" },
	},

	armor = 15, defense = 20, mitigation = 0.89,
})
