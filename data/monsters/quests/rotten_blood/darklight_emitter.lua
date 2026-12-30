monster("Darklight Emitter", {
	health = 27500, experience = 20600, speed = 210,
	outfit = { look = 1627 },
	race = "undead",
	corpse = 43583,

	bestiary = {
		number = 2382, class = "magical", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Darklight Core",
	},

	says = { "*Rrrzp!*" },

	loot = {
		{ "crystal coin", chance = 58.1, count = 2 },
		{ "small topaz", chance = 13.2, count = 3 },
		{ "darklight obsidian axe", chance = 8.263 },
		{ "basalt crumbs", chance = 7.51 },
		{ 3039, chance = 6.7 }, -- red gem
		{ "darklight core", chance = 6.31 },
		{ "amber staff", chance = 2.08 },
		{ "zaoan armor", chance = 1.08 },
		{ "green gem", chance = 0.505 },
		{ "yellow gem", chance = 0.028 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = -15, energy = -10, earth = 5, fire = 40, holy = 25, death = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1050 } },
		{ element = "fire", damage = { 1400, 1750 }, every = 2.6, chance = 20, length = 8, spread = 3, effect = "burning" },
		{ element = "holy", damage = { 1000, 1600 }, every = 3.1, chance = 20, length = 8, spread = 3, effect = "holy area" },
		{ element = "fire", damage = { 1200, 1650 }, every = 2.6, chance = 20, radius = 5, effect = "burning", aim = "target" },
		{ "largefirering", damage = { 800, 1400 }, chance = 10 },
	},

	armor = 120, defense = 120, mitigation = 4.87,
})
