monster("Crypt Warden", {
	health = 8300, experience = 8400, speed = 145,
	outfit = { look = 1190, head = 41, body = 38 },
	corpse = 31650,

	bestiary = {
		number = 1805, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Kilmaresh Catacombs.",
	},

	prefers = { nearest = 100 },
	side = "anuma", fights = { "player", "fafnar" },

	says = { "You set foot on forbidden ground? Outrageous!", "Let the deceased rest in peace!", "Sacrilege!" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "cyan crystal fragment", chance = 20.2 },
		{ "lamassu horn", chance = 17.8 },
		{ "lamassu hoof", chance = 9.7 },
		{ "small amethyst", chance = 8.68 },
		{ "gold ingot", chance = 6.34 },
		{ "green crystal fragment", chance = 3.83 },
		{ "green gem", chance = 3.67 },
		{ "elven amulet", chance = 0.8 },
	},

	resists = { earth = 20, holy = 25, death = -35 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 500 } },
		{ "warden x", damage = { 250, 430 }, chance = 15 },
		{ "warden ring", damage = { 250, 380 }, chance = 8 },
		{ element = "earth", damage = { 200, 480 }, chance = 12, radius = 2, effect = "groundshaker" },
		{ element = "holy", damage = { 300, 450 }, chance = 13, length = 5, effect = "holy area" },
	},

	armor = 84, defense = 84, mitigation = 3.68,
})
