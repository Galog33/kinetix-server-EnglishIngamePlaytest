monster("Goggle Cake", {
	health = 2700, experience = 2700, speed = 122,
	outfit = { look = 1740, body = 10, legs = 115, feet = 54 },
	race = "undead",
	corpse = 48271,
	pushes_creatures = false,

	bestiary = {
		number = 2534, class = "construct", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Dessert Dungeons.",
	},

	distance = 4,

	says = { "Give me your sweets! They are mine to devour!", "Hm? Where ... where are you now?", "Hunger!" },

	loot = {
		{ "gold coin", count = 100 },
		{ "platinum coin", chance = 80.54, count = 10 },
		{ "small enchanted sapphire", chance = 6.73, count = 5 },
		{ "combat knife", chance = 5.71 },
		{ "great mana potion", chance = 5.69 },
		{ "rainbow quartz", chance = 3.81, count = 3 },
		{ "small sapphire", chance = 3.59, count = 2 },
		{ 3039, chance = 2.66 }, -- red gem
		{ "spirit cloak", chance = 1.74 },
		{ "gummy rotworm", chance = 1.69 },
		{ "churro heart", chance = 1.52 },
		{ "glacier amulet", chance = 1.02 },
		{ 3606, chance = 1 }, -- egg
		{ "milk chocolate coin", chance = 0.78, count = 15 },
		{ "flour", chance = 0.69 },
		{ "cookie", chance = 0.52, count = 2 },
		{ "glacier robe", chance = 0.5 },
		{ "epee", chance = 0.4 },
		{ "ice rapier", chance = 0.21 },
		{ "cream cake", chance = 0.14 },
	},

	resists = { physical = -5, energy = -15, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = -15, holy = -5, death = -15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "energy", damage = { 170, 300 }, chance = 20, range = 7, effect = "starburst", missile = "cherry bomb" },
		{ element = "ice", damage = { 120, 260 }, chance = 20, range = 6, effect = "cream", missile = "cherry bomb" },
	},

	armor = 38, defense = 38, mitigation = 0.99,
})
