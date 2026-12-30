monster("Frost Dragon", {
	health = 1800, experience = 2100, speed = 106,
	outfit = { look = 248 },
	race = "undead",
	corpse = 7091,

	bestiary = {
		number = 317, class = "dragon", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Okolnir, Razachai, Ice Witch Temple, Frost Dragon Tunnel, Yakchal Crypt (only during Yakchals awakening ritual), Dragonblaze Peaks, Deeper Banuta, Chyllfroest.",
	},

	flees_below = 250, steady = 70,
	avoids = { "energy" },

	says = { "I am so cool.", "Chill out!" },
	shouts = { "YOU WILL FREEZE!", "ZCHHHHH!" },

	loot = {
		{ "gold coin", chance = 99.11, count = 207 },
		{ "dragon ham", chance = 83.04, count = 3 },
		{ "green mushroom", chance = 10.71 },
		{ 2842, chance = 8.5 }, -- book
		{ "power bolt", chance = 5.36, count = 6 },
		{ "small sapphire", chance = 5.1 },
		{ 3051, chance = 4.95 }, -- energy ring
		{ 7441, chance = 4.05 }, -- ice cube
		{ "golden mug", chance = 3.06 },
		{ "life crystal", chance = 0.596 },
		{ "shard", chance = 0.52 },
		{ "strange helmet", chance = 0.465 },
		{ "ice rapier", chance = 0.31 },
		{ "tower shield", chance = 0.29 },
		{ "royal helmet", chance = 0.23 },
		{ "dragon scale mail", chance = 0.1 },
		{ "dragon slayer", chance = 0.1 },
	},

	resists = { physical = 5, fire = 100, ["life drain"] = 100, ice = 100, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 225 } },
		{ element = "life drain", damage = { 175, 380 }, chance = 10, length = 8, spread = 3, effect = "poff" },
		{ slows = { by = 0.7, lasts = 12 }, chance = 5, radius = 3, effect = "poff" },
		{ slows = { by = 0.85, lasts = 18 }, chance = 15, length = 7, spread = 3, effect = "ice attack" },
		{ element = "ice", damage = { 60, 120 }, chance = 5, radius = 3, effect = "ice tornado" },
		{ element = "ice", damage = { 100, 240 }, chance = 10, radius = 4, effect = "ice area", aim = "target" },
		{ element = "physical", damage = { 0, 220 }, chance = 5, length = 1, spread = 3, effect = "poff" },
		{ slows = { by = 0.6, lasts = 12 }, chance = 20, radius = 4, effect = "ice area", aim = "target" },
	},

	armor = 38, defense = 45, mitigation = 1.69,
	defenses = {
		{ heals = { 150, 200 }, chance = 10, effect = "blue magic" },
		{ hastens = { by = 0.29, lasts = 5 }, chance = 15, effect = "red magic" },
	},
})
