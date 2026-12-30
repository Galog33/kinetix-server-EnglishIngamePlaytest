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
		{ "platinum coin", chance = 90, count = 4 },
		{ "fox paw", chance = 15.1 },
		{ "werefox tail", chance = 12.7 },
		{ "mana potion", chance = 5.21 },
		{ "troll green", chance = 4.86 },
		{ "strong mana potion", chance = 4.05 },
		{ "emerald bangle", chance = 3.12 },
		{ "assassin star", chance = 3.08, count = 5 },
		{ "great mana potion", chance = 2.08 },
		{ "moonlight rod", chance = 1.97 },
		{ "small enchanted emerald", chance = 1.55, count = 2 },
		{ "moonlight crystals", chance = 1.13 },
		{ 3098, chance = 0.91 }, -- ring of healing
		{ "platinum amulet", chance = 0.62 },
		{ "werewolf amulet", chance = 0.612 },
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

	armor = 35, defense = 45, mitigation = 1.35,
	defenses = {
		{ heals = { 50, 145 }, every = 4, chance = 15, effect = "blue magic" },
		{ invisible = 10, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "fox", chance = 10 },
	},
})
