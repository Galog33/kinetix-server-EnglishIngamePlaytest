monster("Elf Overseer", {
	health = 500, experience = 290, speed = 88,
	outfit = { look = 159, head = 21, body = 76, legs = 95, feet = 116 },
	corpse = 6011,
	pushes_items = false, pushable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 741, class = "humanoid", kills = { 2, 3, 5 }, points = 50, stars = 3, occurrence = "very rare",
		places = "Shadowthorn",
	},

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = {
		"I'll bring balance upon you!",
		"Vihil Ealuel!",
		"For the Daughter of the Stars!",
		"Tha'shi Cenath!",
		"Feel my wrath!",
	},

	loot = {
		{ "gold coin", chance = 37, count = 47 },
		{ 2815, chance = 31 }, -- scroll
		{ "melon", chance = 22 },
		{ "blank rune", chance = 18 },
		{ "battle shield", chance = 17.1 },
		{ "bread", chance = 14 },
		{ "elvish talisman", chance = 10 },
		{ "elven astral observer", chance = 7.71 },
		{ "mana potion", chance = 7.32 },
		{ "green tunic", chance = 7 },
		{ "arrow", chance = 6, count = 3 },
		{ "sling herb", chance = 5 },
		{ "crystal sword", chance = 4.88 },
		{ "health potion", chance = 4 },
		{ "strong mana potion", chance = 3 },
		{ "candlestick", chance = 2.1 },
		{ "holy orchid", chance = 2.1 },
		{ "elven amulet", chance = 1.999 },
		{ "wand of cosmic energy", chance = 1.16 },
		{ 3509, chance = 1 }, -- inkwell
		{ "life crystal", chance = 0.97 },
		{ "sandals", chance = 0.95 },
		{ "grave flower", chance = 0.88 },
		{ "yellow gem", chance = 0.05 },
	},

	resists = { energy = 20, fire = 100, ice = 10, holy = -5, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 94 } },
		{ element = "physical", damage = { 0, 120 }, chance = 10, range = 7, missile = "arrow" },
		{ element = "energy", damage = { 80, 100 }, chance = 10, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "death", damage = { 120, 135 }, chance = 10, range = 7, effect = "death area", missile = "sudden death" },
	},

	armor = 15, defense = 15, mitigation = 1.01,
	defenses = {
		{ heals = { 40, 60 }, chance = 15, effect = "blue magic" },
	},
})
