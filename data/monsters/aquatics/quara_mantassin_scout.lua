monster("Quara Mantassin Scout", {
	health = 220, experience = 100, speed = 70,
	outfit = { look = 72 },
	corpse = 6064,
	light = { level = 2, color = 35 },
	mana = 480, convinceable = true, pushes_creatures = false,

	bestiary = {
		number = 242, class = "aquatic", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Malada, Water Elemental Cave near Port Hope, Hrodmir Quara Scout Caves, Quara Grotto, Oramond.",
	},

	prefers = { nearest = 100 },
	avoids = { "energy", "poison" },

	says = { "Shrrrr", "Zuerk Pachak!" },

	loot = {
		{ "gold coin", chance = 94, count = 30 },
		{ "mantassin tail", chance = 7.78 },
		{ "chain armor", chance = 5.061 },
		{ 3114, chance = 0.99 }, -- skull
		{ "small sapphire", chance = 0.99 },
		{ "two handed sword", chance = 0.81 },
		{ 3049, chance = 0.71 }, -- stealth ring
		{ "fish fin", chance = 0.36 },
	},

	resists = { energy = -10, earth = -10, fire = 100, ["life drain"] = 100, drown = 100, ice = 100 },

	attacks = {
		{ "melee", damage = { 0, 110 }, effect = "blood" },
	},

	armor = 7, defense = 15, mitigation = 0.56,
})
