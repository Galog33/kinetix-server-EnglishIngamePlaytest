-- ASSUMED(15.40): how often each attack comes, its speed, like the Bramble Wyrmling.
monster("Inkwing", {
	description = "Inkwing",
	health = 12000, experience = 17500, speed = 125,
	outfit = { look = 1850, head = 19, body = 95, legs = 68, feet = 86, addons = 3 },
	race = "ink",
	corpse = 51505,
	prey = false,

	boss = { number = 2679, rank = "bane" },

	says = {
		"Cherrp!",
		"Rarrr!",
		"Crawwwk!",
	},

	loot = {
		{ "platinum coin", chance = 86, count = 19 }, -- ASSUMED(15.40): the chance
		{ "dragon ham", chance = 60, count = 2 }, -- ASSUMED(15.40): the chance
		{ "strong mana potion", chance = 7.7 }, -- ASSUMED(15.40): the chance
		{ "strong health potion", chance = 7.6 }, -- ASSUMED(15.40): the chance
		{ "dragon necklace", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ "proficiency catalyst", chance = 6.9 }, -- ASSUMED(15.40): the chance
		{ 3039, chance = 6.1 }, -- red gem. ASSUMED(15.40): the chance
		{ "yellow gem", chance = 5.4 }, -- ASSUMED(15.40): the chance
		{ "blue gem", chance = 5 }, -- ASSUMED(15.40): the chance
		{ "wand of draconia", chance = 2.8 }, -- ASSUMED(15.40): the chance
		{ "wand of dragonbreath", chance = 2 }, -- ASSUMED(15.40): the chance
		{ "dragon slayer", chance = 0.81 }, -- ASSUMED(15.40): the chance
		{ "blank imbuement scroll", chance = 0.52 }, -- ASSUMED(15.40): the chance
		{ "dragon shield", chance = 0.35 }, -- ASSUMED(15.40): the chance
	},

	resists = { physical = 5, earth = -5, fire = 20, ice = -10, holy = 5 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 575 } },
		{ element = "earth", damage = { 191, 575 }, chance = 18, range = 7, radius = 2, effect = "small plants", missile = "small earth", aim = "target" },
		{ element = "earth", damage = { 287, 959 }, chance = 12, length = 5, spread = 3, effect = "big plants" },
	},

	armor = 52, defense = 52, mitigation = 2.09,

	summons = {
		most = 2,
		{ "Vicious Ink Splash", every = 2, chance = 20, most = 2 },
	},
})
