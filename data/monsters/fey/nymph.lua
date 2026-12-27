monster("Nymph", {
	health = 900, experience = 850, speed = 114,
	outfit = { look = 989 },
	corpse = 25807,
	pushes_creatures = false,

	bestiary = {
		number = 1485, class = "fey", kills = { 50, 500, 1000 }, points = 25, stars = 3,
		places = "Feyrist",
	},

	flees_below = 20,
	avoids = { "fire", "energy", "poison" },

	says = {
		"Looking at a nymph can blind you. Be careful, mortal being!",
		"Are you one of those evil nightmare creatures? Leave this realm alone!",
		"Come here, sweetheart! I won't hurt you! *giggle*",
		"I'm just protecting nature's beauty!",
	},

	loot = {
		{ 3659, chance = 0.4 }, -- blue rose
		{ 3079, chance = 0.15 }, -- boots of haste
		{ 25695, chance = 12 }, -- dandelion seeds
		{ 3010, chance = 1.8 }, -- emerald bangle
		{ 9013, chance = 0.5 }, -- flower wreath
		{ 25691, chance = 15, count = 2 }, -- wild flowers
		{ 3031, chance = 65, count = 110 }, -- gold coin
		{ 238, chance = 3 }, -- great mana potion
		{ 8045, chance = 0.65 }, -- hibiscus dress
		{ 9302, chance = 1 }, -- sacred tree amulet
		{ 678, chance = 2, count = 2 }, -- small enchanted amethyst
		{ 9057, chance = 2.5, count = 2 }, -- small topaz
		{ 25696, chance = 12 }, -- colourful snail shell
		{ 25700, chance = 0.72 }, -- dream blossom staff
		{ 25698, chance = 0.84 }, -- butterfly ring
		{ 25692, chance = 15, count = 2 }, -- fresh fruit
		{ 237, chance = 1 }, -- strong mana potion
	},

	resists = { physical = -10, earth = 60, holy = 40, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 205 } },
		{ element = "energy", damage = { 85, 135 }, chance = 15, range = 7, effect = "energy hit", missile = "energy" },
		{ element = "energy", damage = { 85, 135 }, chance = 15, range = 4, effect = "hearts", missile = "energy" },
		{ element = "earth", damage = { 85, 135 }, chance = 15, range = 7, effect = "hearts" },
	},

	armor = 60, defense = 60, mitigation = 1.26,
	defenses = {
		{ heals = { 75, 90 }, chance = 15, effect = "blue magic" },
	},
})
