monster("Werefox", {
	health = 1500, experience = 1600, speed = 140,
	outfit = { look = 1030 },
	corpse = 27521,

	bestiary = {
		number = 1549, class = "lycanthrope", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Were-beasts cave south-west of Edron and in the Last Sanctum east of Cormaya.",
	},

	avoids = { "fire" },

	says = { "Yelp!", "Grrrrrr" },

	loot = {
		{ "gold coin", chance = 405, count = 200 },
		{ "platinum coin", chance = 4.05, count = 2 },
		{ "fox paw", chance = 4.05, count = 2 },
		{ "werefox tail", chance = 4.05, count = 2 },
		{ "strong mana potion", chance = 4.05, count = 2 },
		{ "great mana potion", chance = 4.05, count = 2 },
		{ "mana potion", chance = 4.05, count = 2 },
		{ "small enchanted emerald", chance = 4.05, count = 2 },
		{ "emerald bangle", chance = 4.05, count = 2 },
		{ "moonlight rod", chance = 0.5 },
		{ "troll green", chance = 0.5, count = 2 },
		{ "assassin star", chance = 0.3, count = 5 },
		{ "platinum amulet", chance = 0.13 },
		{ 3098, chance = 0.2 }, -- ring of healing
		{ "werewolf amulet", chance = 0.05 },
		{ 27706, chance = 0.03 }, -- werefox trophy
	},

	resists = { physical = 5, energy = 10, earth = 40, fire = -10, holy = -10, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 290 } },
		{ element = "physical", damage = { 100, 200 }, chance = 15, missile = "green star" },
		{ element = "life drain", damage = { 100, 225 }, chance = 15, range = 7, radius = 4, effect = "red magic", aim = "target" },
		{ element = "death", damage = { 100, 700 }, chance = 14, length = 5, effect = "death area" },
	},

	armor = 40, defense = 45,
	defenses = {
		{ heals = { 50, 145 }, every = 4, chance = 15, effect = "blue magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "fox", chance = 10 },
	},
})
