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
		{ "lamassu horn", chance = 13.4, count = 5 },
		{ "red crystal fragment", chance = 10.5 },
		{ "terra amulet", chance = 10 },
		{ "lamassu hoof", chance = 7.7 },
		{ "violet crystal shard", chance = 6.8 },
		{ "blue crystal shard", chance = 6.5 },
		{ 3039, chance = 6.2 }, -- red gem
		{ "terra hood", chance = 5.9 },
		{ "sacred tree amulet", chance = 2.3 },
		{ "elven amulet", chance = 2 },
		{ "violet gem", chance = 1.7 },
	},

	resists = { earth = 20, holy = 20, death = -30 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ element = "holy", damage = { 400, 500 }, chance = 20, radius = 1, effect = "holy area" },
		{ element = "holy", damage = { 300, 500 }, chance = 20, radius = 3, effect = "holy area" },
		{ element = "earth", damage = { 300, 405 }, chance = 20, range = 5, radius = 2, effect = "small plants", missile = "small earth", aim = "target" },
	},

	armor = 82, defense = 82, mitigation = 2.16,
})
