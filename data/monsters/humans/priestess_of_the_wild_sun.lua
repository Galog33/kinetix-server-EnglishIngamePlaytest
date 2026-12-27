monster("Priestess of the Wild Sun", {
	health = 8500, experience = 6400, speed = 160,
	outfit = { look = 1199, head = 95, body = 78, legs = 94, feet = 3 },
	corpse = 31419,
	pushes_creatures = false,

	bestiary = {
		number = 1799, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Issavi Sewers, Kilmaresh Mountains, Kilmaresh Catacombs.",
	},

	prefers = { nearest = 100 },
	steady = 80,
	side = "fafnar", fights = { "player", "anuma" },
	events = { "FafnarMissionsDeath" },

	says = { "Fafnar will burn you!", "Fear the Wild Sun!", "There is only one true sun!" },

	loot = {
		{ "platinum coin", count = 2 },
		{ "fafnar symbol", chance = 7.36 },
		{ 31433, chance = 6.61 }, -- secret instruction
		{ 31435, chance = 6.61 }, -- secret instruction
		{ 31436, chance = 6.61 }, -- secret instruction
		{ 31331, chance = 2.54 }, -- empty honey glass
		{ "sea horse figurine", chance = 0.91 },
		{ 31369, chance = 0.53 }, -- gryphon mask
		{ "wand of decay", chance = 1.25 },
		{ "wand of everblazing", chance = 1.29 },
		{ "golden sickle", chance = 1.25 },
		{ "relic sword", chance = 1.39 },
		{ "war axe", chance = 1.777 },
	},

	resists = { energy = 15, fire = 20, ice = -25 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ "targetfirering", damage = { 300, 500 }, chance = 8 },
		{ element = "fire", damage = { 350, 500 }, chance = 14, radius = 2, effect = "explosion hit", missile = "fire", aim = "target" },
		{ element = "energy", damage = { 250, 400 }, chance = 10, radius = 3, effect = "energy area" },
		{ element = "energy", damage = { 250, 350 }, chance = 12, length = 4, spread = 3, effect = "energy hit" },
	},

	armor = 82, defense = 82, mitigation = 2.25,
})
