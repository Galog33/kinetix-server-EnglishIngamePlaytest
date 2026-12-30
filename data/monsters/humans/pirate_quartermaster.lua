-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Pirate Quartermaster", {
	health = 80, experience = 95, speed = 85,
	outfit = { look = 151, head = 114, body = 19, legs = 23, feet = 40, addons = 2 },
	corpse = 53103,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2779, class = "human", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Aragonia, Goroma.",
	},

	avoids = { "fire", "energy", "poison" },

	loot = {
		{ 3031, chance = 60.75, count = 20 }, -- gold coin
		{ "mana potion", chance = 29.08 },
		{ "gold tooth", chance = 6.8 },
		{ 5792, chance = 1.2 }, -- die
		{ "pirate bag", chance = 0.93 },
		{ "pirate knee breeches", chance = 0.87 },
		{ "eye patch", chance = 0.15 },
		{ "hook", chance = 0.15 },
		{ "peg leg", chance = 0.15 },
	},

	resists = { energy = -5, earth = -5, fire = -5, ice = 5, holy = 5 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
		{ element = "ice", damage = { 5, 20 }, chance = 15, range = 5, effect = "ice attack", missile = "small ice" },
	},

	armor = 3, defense = 5, mitigation = 0.2,
})
