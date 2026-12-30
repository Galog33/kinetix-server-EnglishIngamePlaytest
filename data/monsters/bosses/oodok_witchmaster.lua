-- ASSUMED(15.40): how often each attack comes, its speed, armor, like the Dworc Voodoomaster.
monster("Oodok Witchmaster", {
	description = "Oodok Witchmaster",
	health = 450, experience = 550, speed = 75,
	outfit = { look = 214 },
	corpse = 6055,
	prey = false,

	boss = { number = 1129, rank = "nemesis" },

	distance = 4, avoids = { "fire", "energy" },

	loot = {
		{ "gold coin", count = 98 },
		{ "platinum coin", chance = 93.5, count = 2 },
		{ "mana potion", chance = 53.2, count = 3 },
		{ "health potion", chance = 46.8, count = 3 },
		{ "black pearl", chance = 12.9, count = 2 },
		{ "green piece of cloth", chance = 11.3 },
		{ "leather armor", chance = 6.45 },
		{ "strange symbol", chance = 4.84 },
		{ "poison dagger", chance = 4.84 },
		{ "terra rod", chance = 4.84 },
		{ 3115, chance = 3.23 }, -- bone
		{ "mastermind potion", chance = 3.23 },
		{ "big bone", chance = 1.61 },
		{ "tribal mask", chance = 1.61 },
		{ "red piece of cloth", chance = 1.61 },
	},

	resists = { earth = 100, fire = -5, ice = 20, holy = 35, death = -10 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 20 } },
		{ element = "life drain", damage = { 1, 40 }, chance = 20, range = 1, effect = "blood" },
		{ element = "earth", damage = { 20, 40 }, chance = 18, radius = 3, effect = "poison area" },
		{ becomes = { monster = "Chicken", lasts = 5 }, chance = 5, range = 7, effect = "blue magic" },
		{ drunk = 6, chance = 12, range = 7, effect = "white sound" },
		{ leaves = "poison field", chance = 12, range = 7, radius = 1, missile = "poison", aim = "target" },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 4, effect = "stun" },
	},

	armor = 3, defense = 5, mitigation = 0.32,
	defenses = {
		{ heals = { 20, 40 }, chance = 15, effect = "blue magic" },
		{ hastens = { by = 0.3, lasts = 5 }, chance = 12, effect = "red magic" },
		{ invisible = 5, chance = 10, effect = "blue magic" },
	},
})
