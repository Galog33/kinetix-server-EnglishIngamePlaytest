-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Radiant Warden", {
	health = 38500, experience = 35540, speed = 220,
	outfit = { look = 1964 },
	corpse = 54399,

	bestiary = {
		number = 2839, class = "human", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Radiant Skyhold.",
	},

	says = { "You do not belong here!", "Maintaining order is mandatory!", "Deviation is intolerable!" },

	loot = {
		{ 7385, chance = 4.2 }, -- crimson sword
		{ "tatty robe", chance = 3.96 },
	},

	resists = { physical = 10, energy = -10, earth = -5, fire = 30, ice = 10, holy = -10, death = 20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 1200 } },
		{ element = "physical", damage = { 1200, 1700 }, chance = 16, length = 4, spread = 3, effect = "slash" },
		{ element = "energy", damage = { 1250, 1800 }, chance = 15, range = 7, radius = 3, effect = "energy area", missile = "energy", aim = "target" },
		{ element = "energy", damage = { 1200, 1700 }, chance = 13, radius = 4, effect = "energy area" },
	},

	armor = 130, defense = 130, mitigation = 4.63,
})
