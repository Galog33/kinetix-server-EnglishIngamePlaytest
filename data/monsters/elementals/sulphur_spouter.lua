monster("Sulphur Spouter", {
	health = 19000, experience = 11517, speed = 180,
	outfit = { look = 1547, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },
	corpse = 39279,

	bestiary = {
		number = 2265, class = "elemental", kills = { 200, 2000, 5000 }, points = 100, stars = 5,
		places = "Monster Graveyard",
	},

	prefers = { nearest = 100 },
	distance = 2,

	says = { "Gruugl..." },

	loot = {
		{ "Sulphur Powder", chance = 39.44 },
		{ "Crystal Coin", chance = 22.31, count = 2 },
		{ "Ultimate Mana Potion", chance = 12.89, count = 2 },
		{ "Yellow Gem", chance = 2.82 },
		{ 282, chance = 2.45 }, -- Giant Shimmering Pearl (Green)
		{ "Slightly Rusted Legs", chance = 2.42 },
		{ "Knight Legs", chance = 2.36 },
		{ 3039, chance = 2.19 }, -- Red Gem
		{ "Warrior's Shield", chance = 1.76 },
		{ 23533, chance = 1.11 }, -- Ring of Red Plasma
		{ "Fire Sword", chance = 0.77 },
		{ "Crystal Crossbow", chance = 0.51 },
	},

	resists = { fire = 25, holy = -20 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 801 } },
		{ element = "physical", damage = { 800, 1200 }, every = 3.5, chance = 35, range = 4, effect = "yellow rings", missile = "holy" },
		{ element = "fire", damage = { 800, 1200 }, every = 4, chance = 20, radius = 4, effect = "yellow smoke", aim = "target" },
		{ "sulphur spouter wave", damage = { 650, 900 }, every = 4.5, chance = 30 },
	},

	armor = 84, defense = 110, mitigation = 2.05,
})
