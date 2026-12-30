monster("Stalker", {
	health = 120, experience = 90, speed = 130,
	outfit = { look = 128, head = 97, body = 116, legs = 95, feet = 95 },
	corpse = 18230,
	pushes_creatures = false,

	bestiary = {
		number = 72, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Triangle Tower, Drefia, Edron Hero Cave in the Warlock room, White Flower Temple, Ghostlands, Shadow Tomb, Ancient Ruins Tomb, Tarpit Tomb, Stone Tomb, Mountain Tomb, Peninsula Tomb, Oasis Tomb, Yalahar Trade Quarter and Isle of the Kings.",
	},

	prefers = { nearest = 60, random = 40 },
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "gold coin", chance = 13, count = 8 },
		{ "blank rune", chance = 8.67 },
		{ "throwing knife", chance = 11.17, count = 2 },
		{ "katana", chance = 0.53 },
		{ "obsidian lance", chance = 1.21 },
		{ "brass legs", chance = 3.5 },
		{ "brass shield", chance = 5.51 },
		{ "miraculum", chance = 1.55 },
	},

	resists = { physical = -10, ["life drain"] = 100, holy = -10, death = 10 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 70 } },
		{ element = "life drain", damage = { 20, 30 }, every = 1, chance = 15, range = 1, effect = "red magic" },
	},

	armor = 14, defense = 15, mitigation = 0.8,
	defenses = {
		{ invisible = 10, chance = 40, effect = "blue magic" },
	},
})
