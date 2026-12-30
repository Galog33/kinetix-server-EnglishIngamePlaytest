-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the The Flaming Orchid.
monster("The Moonlight Aster", {
	description = "The Moonlight Aster",
	health = 4500, experience = 9250, speed = 210,
	outfit = { look = 150, body = 114, legs = 90, feet = 90, addons = 3 },
	corpse = 21987,
	prey = false,

	boss = { number = 2236, rank = "archfoe" },

	avoids = { "fire", "poison" },

	loot = {
		{ "platinum coin", chance = 86 }, -- ASSUMED(15.40): the chance
		{ "gold coin", chance = 80 }, -- ASSUMED(15.40): the chance
		{ "great spirit potion", chance = 26 }, -- ASSUMED(15.40): the chance
		{ "golden lotus brooch", chance = 19 }, -- ASSUMED(15.40): the chance
		{ "flask of demonic blood", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "peacock feather fan", chance = 17 }, -- ASSUMED(15.40): the chance
		{ "demonic essence", chance = 16 }, -- ASSUMED(15.40): the chance
		{ "ultimate health potion", chance = 15 }, -- ASSUMED(15.40): the chance
		{ "great mana potion", chance = 13 }, -- ASSUMED(15.40): the chance
		{ "gold ingot", chance = 10 }, -- ASSUMED(15.40): the chance
		{ "small sapphire", chance = 8 }, -- ASSUMED(15.40): the chance
		{ "blue crystal shard", chance = 6.3 }, -- ASSUMED(15.40): the chance
		{ "white gem", chance = 6 }, -- ASSUMED(15.40): the chance
		{ "black pearl", chance = 5.8 }, -- ASSUMED(15.40): the chance
		{ "yellow gem", chance = 5.4 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "silver brooch", chance = 4 }, -- ASSUMED(15.40): the chance
		{ "moonlight rod", chance = 3.5 }, -- ASSUMED(15.40): the chance
		{ "necrotic rod", chance = 2.5 }, -- ASSUMED(15.40): the chance
		{ "silver amulet", chance = 2.1 }, -- ASSUMED(15.40): the chance
		{ "tribal mask", chance = 1.7 }, -- ASSUMED(15.40): the chance
		{ "blue robe", chance = 1.1 }, -- ASSUMED(15.40): the chance
		{ "wand of cosmic energy", chance = 1 }, -- ASSUMED(15.40): the chance
		{ "oriental shoes", chance = 0.83 }, -- ASSUMED(15.40): the chance
		{ "spellbook of mind control", chance = 0.73 }, -- ASSUMED(15.40): the chance
		{ "skullcracker armor", chance = 0.4 }, -- ASSUMED(15.40): the chance
	},

	resists = { energy = -10, earth = -10, fire = 10, ice = 15, death = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 225 } },
		{ element = "mana drain", damage = { 313, 345 }, chance = 16, length = 6, effect = "purple energy" },
		{ element = "energy", damage = { 150, 300 }, chance = 16, range = 7, radius = 2, effect = "energy area", missile = "energy", aim = "target" },
	},

	armor = 55, defense = 55,
	defenses = {
		{ heals = { 200, 300 }, chance = 15, effect = "blue magic" },
	},
})
