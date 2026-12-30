monster("Lamassu", {
	health = 8700, experience = 9000, speed = 160,
	outfit = { look = 1190, head = 50, body = 2, feet = 76 },
	corpse = 31394,

	bestiary = {
		number = 1806, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh.",
	},

	prefers = { nearest = 100 },
	side = "anuma", fights = { "player", "fafnar" },

	says = {
		"Be gone, mortal! This is not your place!",
		"I won't tolerate any sacrilege!",
		"I guard this site in Suon's name!",
	},

	loot = {
		{ "platinum coin" },
		{ 3039, chance = 17.3, count = 2 }, -- red gem
		{ "lamassu horn", chance = 13.4 },
		{ "violet crystal shard", chance = 10.8, count = 2 },
		{ "blue crystal shard", chance = 10.6, count = 2 },
		{ "red crystal fragment", chance = 10.5 },
		{ "terra amulet", chance = 7.99 },
		{ "lamassu hoof", chance = 7.7 },
		{ "opal", chance = 6.77 },
		{ "terra hood", chance = 5.9 },
		{ "small emerald", chance = 5.35 },
		{ "onyx chip", chance = 4.13 },
		{ "green crystal fragment", chance = 3.84 },
		{ "rainbow quartz", chance = 3.42, count = 2 },
		{ "green crystal splinter", chance = 3.4 },
		{ "sacred tree amulet", chance = 2.3 },
		{ "elven amulet", chance = 2 },
		{ "violet gem", chance = 1.7 },
		{ "blue gem", chance = 1.64 },
		{ "green crystal shard", chance = 1.15 },
	},

	resists = { earth = 20, holy = 20, death = -20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "holy", damage = { 400, 500 }, chance = 20, radius = 1, effect = "holy area" },
		{ element = "holy", damage = { 300, 500 }, chance = 20, radius = 3, effect = "holy area" },
		{ element = "earth", damage = { 300, 405 }, chance = 20, range = 5, radius = 2, effect = "small plants", missile = "small earth", aim = "target" },
	},

	armor = 82, defense = 82, mitigation = 3.45,
})
