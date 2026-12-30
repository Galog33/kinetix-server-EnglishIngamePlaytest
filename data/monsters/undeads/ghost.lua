monster("Ghost", {
	health = 150, experience = 120, speed = 80,
	outfit = { look = 48 },
	race = "undead",
	corpse = 5993,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 48, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ghost Ship, Drefia, Ankrahmun Tombs, Mount Sternum Undead Cave between Thais and Kazordoon, Dark Cathedral, under Treasure Island, Isle of the Kings, Grothmok tunnels (in Dwarven Mines), Goroma, Ramoa, Lich Hell, Upper Spike.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	avoids = { "fire", "energy" },

	says = { "Huh!", "Shhhhhh", "Buuuuuh" },

	loot = {
		{ "shadow herb", chance = 14.4 },
		{ "morning star", chance = 10.61 },
		{ "cape", chance = 8.8 },
		{ "combat knife", chance = 7.002 },
		{ "white piece of cloth", chance = 1.94 },
		{ "ghostly tissue", chance = 1.87 },
		{ 2828, chance = 1.31 }, -- book
		{ "ancient shield", chance = 0.86 },
		{ 3049, chance = 0.18 }, -- stealth ring
		{ "stone skin amulet", chance = 0.0682 },
	},

	resists = { physical = 100, earth = 100, ["life drain"] = 100, drown = 100, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 80 } },
		{ element = "life drain", damage = { 20, 45 }, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 10, defense = 5, mitigation = 0.8,
})
