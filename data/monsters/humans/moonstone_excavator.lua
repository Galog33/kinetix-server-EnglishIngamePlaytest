-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Moonstone Excavator", {
	health = 5100, experience = 4670, speed = 120,
	outfit = { look = 1952, addons = 1 },
	corpse = 54674,

	bestiary = {
		number = 2857, class = "human", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Moonstone Crater in Thalassara.",
	},

	says = { "I must keep digging!", "It must be extracted.", "No room for failure." },

	loot = {
		{ 3035, chance = 79.51, count = 15 }, -- platinum coin
		{ "small diamond", chance = 32.08 },
		{ "small sapphire", chance = 16.39 },
		{ "small emerald", chance = 14.1 },
		{ "small ruby", chance = 13.06 },
		{ "small amethyst", chance = 12.43, count = 2 },
		{ "small topaz", chance = 11.94, count = 2 },
		{ "candlestick", chance = 3.54 },
		{ "iron ore", chance = 2.64 },
		{ "moonstone", chance = 1.18 },
		{ 3456, chance = 0.9 }, -- pick
		{ 3040, chance = 0.62 }, -- gold nugget
	},

	resists = { physical = -5, energy = -10, earth = 80, fire = -10, ice = 15, holy = 10, death = 20 },
	immune = { "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "physical", damage = { 350, 1000 }, chance = 12, length = 3, spread = 3, effect = "groundshaker" },
		{ element = "earth", damage = { 60, 150 }, chance = 18, range = 7, radius = 2, effect = "stones", missile = "large rock", aim = "target" },
	},

	armor = 47, defense = 47, mitigation = 2.09,
})
