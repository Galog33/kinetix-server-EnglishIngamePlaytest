-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Rabid Wolf", {
	health = 75, experience = 90, speed = 90,
	outfit = { look = 27 },
	corpse = 5968,
	illusionable = true, pushes_creatures = false,

	bestiary = {
		number = 2417, class = "mammal", kills = { 25, 250, 500 }, points = 15, stars = 2, occurrence = "uncommon",
		places = "Thais Wolf Den.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "*Grrrowl*", "*Yaaaaaoooooh!*", "*Grrrrrr*" },

	loot = {
		{ 3447, chance = 51.4, count = 9 }, -- arrow
		{ 3031, chance = 51.12, count = 18 }, -- gold coin
		{ "meat", chance = 24.66 },
		{ "small health potion", chance = 10.63 },
		{ "wolf paw", chance = 8.67 },
		{ "mana potion", chance = 4.88 },
	},

	resists = { fire = -10, ice = -10 },

	attacks = {
		{ "melee", damage = { 0, 30 } },
	},

	armor = 1, defense = 5, mitigation = 0.08,
})
