monster("Timira the Many-Headed", {
	name = "Timira The Many-Headed",
	description = "Timira the Many-Headed",
	health = 75000, experience = 45500, speed = 120,
	outfit = { look = 1542, addons = 3 },
	corpse = 39712,
	reward_boss = true, shy = true,

	boss = { number = 2250, rank = "archfoe" },

	retarget = { every = 2, chance = 25 },
	prefers = {},
	steady = 70,

	says = { "Harmony is just a vain illusion! ", " I'm ashamed of my former self! ", " You won't lead me astray!" },

	loot = {
		{ "crystal coin", count = 22 },
		{ "ultimate mana potion", chance = 32.653, count = 14 },
		{ "ultimate health potion", chance = 30.612, count = 14 },
		{ "bullseye potion", chance = 24.49, count = 5 },
		{ "berserk potion", chance = 22.449, count = 5 },
		{ "mastermind potion", chance = 18.367, count = 5 },
		{ "naga basin", chance = 12.245 },
		{ 49271, chance = 18.367, count = 5 }, -- transcendence potion
		{ "piece of timira's sensors", chance = 10.204 },
		{ "giant amethyst", chance = 6.122 },
		{ "giant ruby", chance = 4.082 },
		{ "giant emerald", chance = 4.082 },
		{ "one of timira's many heads", chance = 2.041 },
		{ "giant sapphire", chance = 2.041 },
		{ "giant topaz", chance = 2.041 },
		{ "dawnfire sherwani", chance = 0.2 },
		{ "dawnfire pantaloons", chance = 0.2 },
		{ "frostflower boots", chance = 0.2 },
		{ "feverbloom boots", chance = 0.2 },
		{ 39233, chance = 0.2 }, -- enchanted turtle amulet
		{ "midnight tunic", chance = 0.2 },
		{ "midnight sarong", chance = 0.2 },
		{ "naga quiver", chance = 0.2 },
		{ "naga sword", chance = 0.2 },
		{ "naga axe", chance = 0.2 },
		{ "naga club", chance = 0.2 },
		{ "naga wand", chance = 0.2 },
		{ "naga rod", chance = 0.2 },
		{ "naga crossbow", chance = 0.2 },
		{ "naga tanko", chance = 0.2 },
	},

	resists = { energy = 10, fire = 10, ice = 10, death = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ "timira fire ring", damage = { 360, 425 }, every = 3.5, chance = 50 },
		{ "death chain", damage = { 190, 225 }, every = 2.5, chance = 30, range = 3 },
		{ "mana drain chain", damage = { 100, 130 }, every = 2.5, chance = 20 },
		{ "timira explosion", damage = { 350, 560 }, every = 4.2, chance = 40 },
		{ element = "physical", damage = { 580, 620 }, every = 5.5, chance = 45, length = 6, spread = 2, effect = "explosion" },
		{ element = "energy", damage = { 230, 450 }, every = 5, chance = 60, range = 1, radius = 1, effect = "energy hit", missile = "energy ball", aim = "target" },
	},

	armor = 82, defense = 60, mitigation = 2.07,
})
