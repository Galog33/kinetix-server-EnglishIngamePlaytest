monster("Gelidrazah the Frozen", {
	description = "Gelidrazah the Frozen",
	health = 10000, experience = 9000, speed = 175,
	outfit = { look = 947, head = 19, body = 11, addons = 3 },
	corpse = 25065,
	reward_boss = true,

	boss = { number = 1379, rank = "archfoe" },

	retarget = false,
	flees_below = 400,
	avoids = { "fire", "energy" },

	loot = {
		{ 24938 }, -- dragon tongue
		{ 24939 }, -- scale of gelidrazah
		{ 3031, chance = 97, count = 56 }, -- gold coin
		{ 3035, chance = 97, count = 2 }, -- platinum coin
		{ 24937, chance = 80, count = 2 }, -- dragon blood
		{ 7290, chance = 25 }, -- shard
		{ 815, chance = 25 }, -- glacier amulet
		{ 829, chance = 25 }, -- glacier mask
		{ 7441, chance = 25 }, -- ice cube
		{ 3583, chance = 25, count = 5 }, -- dragon ham
		{ 3029, chance = 25 }, -- small sapphire
		{ 2903, chance = 25 }, -- golden mug
		{ 3051, chance = 4.5 }, -- energy ring. ASSUMED(15.40): the chance
		{ 7409, chance = 1.5 }, -- northern star
		{ 16118, chance = 1.5 }, -- glacial rod
		{ "life crystal", chance = 1.1 }, -- ASSUMED(15.40): the chance
		{ "frozen plate", chance = 1 }, -- ASSUMED(15.40): the chance
		{ 19362, chance = 0.5 }, -- icicle bow
		{ 19363, chance = 0.5 }, -- runic ice shield
	},

	resists = { earth = 100, fire = -20, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", skill = 112, attack = 85 },
		{ element = "ice", damage = { 310, 495 }, chance = 20, range = 5, radius = 5, effect = "ice tornado", aim = "target" },
		{ slows = { by = 0.6, lasts = 10 }, chance = 15, length = 9, spread = 3, effect = "ice attack" },
		{ element = "ice", damage = { 310, 395 }, chance = 15, length = 9, spread = 3, effect = "ice attack" },
		{ element = "ice", damage = { 210, 395 }, chance = 15, radius = 3, effect = "ice area" },
		{ element = "life drain", damage = { 150, 280 }, chance = 12, length = 8, spread = 3, effect = "poff" },
	},

	armor = 52, defense = 64,
	defenses = {
		{ heals = { 150, 450 }, chance = 15, effect = "blue magic" },
	},
})
