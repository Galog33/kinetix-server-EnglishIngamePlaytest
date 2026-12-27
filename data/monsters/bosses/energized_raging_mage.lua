monster("Energized Raging Mage", {
	description = "energized raging mage",
	health = 3500, experience = 0, speed = 115,
	outfit = { look = 423 },
	light = { level = 5, color = 65 },
	reward_boss = true,

	flees_below = 300, steady = 70,
	events = { "EnergizedRagingMageDeath" },

	says = { "Behold the all permeating powers I draw from this gate!!" },
	shouts = { "ENERGY!!", "I FEEL, I FEEEEEL... OMNIPOTENCE!!", "MWAAAHAHAAA!! NO ONE!! NO ONE CAN DEFEAT MEEE!!!" },

	resists = { physical = -50, energy = 100, fire = 100, holy = 10 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "energized raging mage skill reducer", every = 3, chance = 15 },
		{ leaves = "energy field", chance = 20, range = 7, radius = 2, missile = "energy", aim = "target" },
		{ "melee", skill = 32, attack = 37 },
		{ "thunderstorm rune", damage = { 150, 230 }, chance = 40, range = 7 },
		{ element = "mana drain", damage = { 100, 210 }, chance = 20, range = 7 },
		{ element = "energy", damage = { 200, 300 }, chance = 25, length = 8, spread = 3, effect = "big clouds" },
	},

	armor = 30, defense = 35,
	defenses = {
		{ heals = { 155, 200 }, chance = 20, effect = "blue magic" },
	},

	summons = {
		most = 1,
		{ "Golden Servant", chance = 50 },
	},
})
