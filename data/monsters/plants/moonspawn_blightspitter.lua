-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Moonspawn Blightspitter", {
	health = 8500, experience = 6670, speed = 168,
	outfit = { look = 1970 },
	race = "venom",
	corpse = 54439,

	bestiary = {
		number = 2851, class = "plant", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Funghus Bog - Sapful Plains.",
	},

	says = { "<Splorch>", "<Slushhhh>", "<Glrrrkk>" },

	loot = {
		{ 3035, chance = 76.16, count = 22 }, -- platinum coin
		{ "mushroom pie", chance = 8.96 },
		{ "moonspawn headpiece", chance = 6.07 },
		{ "green mushroom", chance = 4.05 },
		{ "green gem", chance = 3.03 },
		{ "terra amulet", chance = 2.89 },
		{ "terra legs", chance = 2.17 },
		{ "muck rod", chance = 2.02 },
		{ "terra mantle", chance = 1.59 },
		{ "terra boots", chance = 1.01 },
		{ "moonstone", chance = 0.58 },
		{ "mushroom backpack", chance = 0.14 },
	},

	resists = { physical = -5, energy = 15, earth = 25, fire = -12, holy = -2, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 600 } },
		{ element = "earth", damage = { 400, 1000 }, chance = 14, range = 7, radius = 3, effect = "poison area", missile = "poison", aim = "target" },
		{ element = "energy", damage = { 350, 700 }, chance = 14, radius = 4, effect = "energy area" },
		{ element = "earth", damage = { 350, 650 }, chance = 12, length = 5, spread = 3, effect = "green rings" },
	},

	armor = 80, defense = 80, mitigation = 3.22,
})
