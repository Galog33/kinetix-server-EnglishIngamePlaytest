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
	events = { "FafnarMissionsDeath" },

	says = { "Burn, infidel!", "Only the Wild Sun shall shine down on this world!", "Praised be Fafnar, the Smiter!" },

	loot = {
		{ "platinum coin", count = 3 },
		{ "fafnar symbol", chance = 6.6 },
		{ 31433, chance = 5.6 }, -- secret instruction
		{ 31435, chance = 5.6 }, -- secret instruction
		{ 31436, chance = 5.6 }, -- secret instruction
		{ "dragon necklace", chance = 4.7 },
		{ "lightning pendant", chance = 4.1 },
		{ "magma amulet", chance = 3.7 },
		{ "strange talisman", chance = 3 },
		{ "magma boots", chance = 2.7 },
		{ 31331, chance = 2.4 }, -- empty honey glass
		{ "elven amulet", chance = 2.1 },
		{ "lightning legs", chance = 2 },
		{ "lightning headband", chance = 1.7 },
		{ "lightning boots", chance = 1.4 },
		{ "spellweaver's robe", chance = 0.85 },
		{ 31369, chance = 0.57 }, -- gryphon mask
		{ "sea horse figurine", chance = 0.14 },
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

	armor = 89, defense = 40, mitigation = 2.45,
})
