-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Goldhanded Cultist Bride", {
	health = 3000, experience = 2000, speed = 150,
	outfit = { look = 140, head = 114, body = 79, legs = 62, feet = 94, addons = 2 },
	corpse = 4247,
	pushes_creatures = false, prey = false,

	bestiary = {
		number = 1482, class = "human", kills = { 50, 500, 1000 }, points = 25, stars = 3, occurrence = "uncommon",
		places = "Museum of Tibian Arts.",
	},

	avoids = { "fire", "energy", "poison" },

	says = { "Your backpack looks very compelling!", "Money, money, money!", "Give me your money!" },

	loot = {
		{ 3031, chance = 49.28, count = 250 }, -- gold coin
		{ "golden brush", chance = 26.11 },
		{ "tiger eye", chance = 16.86 },
		{ "opal", chance = 9.6 },
		{ "yellow gem", chance = 5 },
		{ "golden backpack", chance = 3.36 },
		{ "golden bag", chance = 3.29 },
		{ "gold ingot", chance = 1.37 },
		{ 3035, chance = 1.17, count = { 2, 10 } }, -- platinum coin
		{ 3040, chance = 0.3 }, -- gold nugget
	},

	resists = { energy = 17, fire = 10, ice = 15, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "life drain", damage = { 0, 200 }, chance = 15, radius = 4, effect = "blood" },
		{ element = "life drain", damage = { 0, 250 }, chance = 15, range = 7, radius = 2, effect = "blood", missile = "throwing knife", aim = "target" },
		{ element = "mana drain", damage = { 0, 200 }, chance = 12, range = 7, effect = "energy loss", missile = "energy" },
	},

	armor = 30, defense = 30, mitigation = 1.22,
})
