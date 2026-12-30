monster("Burning Gladiator", {
	health = 10000, experience = 7350, speed = 145,
	outfit = { look = 541, head = 95, body = 113, legs = 3, feet = 3, addons = 1 },
	corpse = 31646,
	pushes_creatures = false,

	bestiary = {
		number = 1798, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Issavi Sewers, Kilmaresh Catacombs and Kilmaresh Mountains above and under ground.",
	},

	prefers = { nearest = 100 },
	steady = 70,
	side = "fafnar", fights = { "player", "anuma" },

	says = { "Burn, infidel!", "Only the Wild Sun shall shine down on this world!", "Praised be Fafnar, the Smiter!" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "fafnar symbol", chance = 10.2 },
		{ "dragon necklace", chance = 5.91 },
		{ 31433, chance = 5.6 }, -- secret instruction
		{ 31435, chance = 5.6 }, -- secret instruction
		{ 31436, chance = 5.6 }, -- secret instruction
		{ "strange talisman", chance = 5.17 },
		{ "magma boots", chance = 4.32 },
		{ "lightning pendant", chance = 4.1 },
		{ "lightning headband", chance = 4.09 },
		{ "magma amulet", chance = 3.7 },
		{ "lightning legs", chance = 3.52 },
		{ 31331, chance = 2.4 }, -- empty honey glass
		{ "elven amulet", chance = 2.1 },
		{ "lightning boots", chance = 1.4 },
		{ "spellweaver's robe", chance = 1.22 },
		{ "golden mask", chance = 0.766 },
		{ "sea horse figurine", chance = 0.608 },
	},

	resists = { physical = 20, energy = 20, fire = 30, ice = -20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 550 } },
		{ "firering", damage = { 300, 500 }, chance = 10 },
		{ "firex", damage = { 300, 500 }, chance = 15 },
		{ element = "fire", damage = { 300, 500 }, chance = 17, radius = 2, effect = "fire attack" },
		{ element = "energy", damage = { 300, 500 }, chance = 10, length = 3, effect = "energy hit" },
	},

	armor = 89, defense = 40, mitigation = 3.92,
})
