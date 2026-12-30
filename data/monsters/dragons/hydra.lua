monster("Hydra", {
	health = 2350, experience = 2100, speed = 103,
	outfit = { look = 121 },
	corpse = 6048,
	illusionable = true,

	bestiary = {
		number = 121, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Northern Hydra Mountain in east Tiquanda, southern Hydra Mountain, Hydra Egg Quest in Tiquanda north-east of the Elephant Tusk Quest, Forbidden Lands hydra cave, Deeper Banuta, Talahu surface, Ferumbras Citadel, Yalahar Arena and Zoo Quarter, Yalahar Foreigner Quarter (Crystal Lake), Oramond Hydra/Bog Raider Cave.",
	},

	flees_below = 300,

	shouts = { "FCHHHHH", "HISSSS" },

	loot = {
		{ "gold coin", chance = 87.97, count = 212 },
		{ "ham", chance = 59.51, count = 4 },
		{ "platinum coin", chance = 49.91, count = 3 },
		{ "hydra head", chance = 10.82 },
		{ "cucumber", chance = 5.46 },
		{ "small sapphire", chance = 5.21 },
		{ 3098, chance = 1.37 }, -- ring of healing
		{ "warrior helmet", chance = 1.31 },
		{ "knight armor", chance = 1.12 },
		{ "life crystal", chance = 0.93 },
		{ "hydra egg", chance = 0.84 },
		{ "strong mana potion", chance = 0.37 },
		{ "stone skin amulet", chance = 0.293 },
		{ "boots of haste", chance = 0.19 },
		{ "medusa shield", chance = 0.19 },
		{ "royal helmet", chance = 0.09 },
	},

	resists = { physical = -5, energy = -10, earth = 100, ["life drain"] = 100, ice = 50, holy = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 270 } },
		{ slows = { by = 0.7, lasts = 15 }, chance = 25, range = 7, radius = 4, effect = "green rings", missile = "poison", aim = "target" },
		{ element = "ice", damage = { 100, 250 }, chance = 10, length = 8, spread = 3, effect = "energy loss" },
		{ element = "ice", damage = { 80, 155 }, chance = 10, missile = "small ice" },
		{ element = "earth", damage = { 66, 320 }, chance = 10, length = 8, spread = 3, effect = "biting plant" },
	},

	armor = 27, defense = 35, mitigation = 1.87,
	defenses = {
		{ heals = { 260, 407 }, chance = 25, effect = "blue magic" },
	},
})
