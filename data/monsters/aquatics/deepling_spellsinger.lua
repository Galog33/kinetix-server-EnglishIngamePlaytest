monster("Deepling Spellsinger", {
	health = 850, experience = 1000, speed = 95,
	outfit = { look = 443 },
	corpse = 13771,
	pushes_items = false,

	bestiary = {
		number = 772, class = "aquatic", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Fiehonja.",
	},

	flees_below = 60, steady = 60,
	avoids = { "energy", "poison" },
	side = "deepling", fights = { "player", "deathling" },

	says = { "Jey Obu giotja!!", "Mmmmmoooaaaaaahaaa!!" },

	loot = {
		{ "platinum coin", chance = 80.12 },
		{ "gold coin", chance = 75.11, count = 60 },
		{ "spellsinger's seal", chance = 15.185 },
		{ "deepling filet", chance = 14.995 },
		{ "key to the drowned library", chance = 10.74 },
		{ 3578, chance = 3.448 }, -- fish
		{ "small sapphire", chance = 2.934 },
		{ "eye of a deepling", chance = 2.54 },
		{ 3052, chance = 2.459 }, -- life ring
		{ "deepling staff", chance = 2.02 },
		{ "necklace of the deep", chance = 0.79 },
		{ "fish fin", chance = 0.52 },
		{ "ornate crossbow", chance = 0.22 },
	},

	resists = { energy = -10, earth = -10, fire = 100, drown = 100, ice = 100, death = 50 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 152 }, effect = "blood" },
		{ element = "ice", damage = { 180, 350 }, chance = 10, length = 10, spread = 3, effect = "ice tornado" },
		{ element = "drown", damage = { 90, 130 }, chance = 20, radius = 4, effect = "bubbles", aim = "target" },
		{ element = "life drain", damage = { 60, 140 }, chance = 15, range = 7, effect = "small plants" },
		{ element = "mana drain", damage = { 60, 140 }, chance = 10, range = 7, effect = "small plants" },
		{ "deepling spellsinger skill reducer", chance = 5, range = 5 },
	},

	armor = 42, defense = 25, mitigation = 1.29,
})
