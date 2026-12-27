monster("Old Beholder", {
	name = "Beholder",
	health = 260, experience = 170, speed = 85,
	outfit = { look = 924 },
	race = "venom",
	corpse = 5992,
	pushes_creatures = false,

	prefers = { nearest = 100 },
	distance = 4,
	avoids = { "fire", "energy", "poison" },

	says = { "Olho por Olho!", "Estou olhando para voce!", "Deixe-me dar uma olhada em voce!", "Voce tem o olhar!" },

	loot = {
		{ "gold coin", chance = 65, count = 82 },
		{ 3059, chance = 4.65 }, -- spellbook
		{ "two handed sword", chance = 3.84 },
		{ "morning star", chance = 6.95 },
		{ "longsword", chance = 8.98 },
		{ "steel shield", chance = 4.001 },
		{ "bonelord eye", chance = 0.94 },
	},

	resists = { earth = 100, fire = -10, ["life drain"] = 100, ice = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 5 } },
		{ element = "energy", damage = { 15, 45 }, chance = 5, range = 7, missile = "energy" },
		{ element = "fire", damage = { 25, 45 }, chance = 5, range = 7, missile = "fire" },
		{ element = "death", damage = { 30, 50 }, chance = 5, range = 7, effect = "small clouds", missile = "sudden death" },
		{ element = "earth", damage = { 5, 45 }, chance = 5, range = 7, missile = "poison" },
		{ element = "death", damage = { 5, 50 }, chance = 5, range = 7, missile = "death" },
		{ element = "life drain", damage = { 0, 45 }, chance = 5, range = 7, effect = "red magic" },
		{ element = "mana drain", damage = { 5, 35 }, chance = 5, range = 7 },
	},

	armor = 10, defense = 10,

	summons = {
		most = 6,
		{ "Skeleton", chance = 20 },
	},
})
