monster("Girtablilu Warrior", {
	health = 8500, experience = 5800, speed = 180,
	outfit = { look = 1407, head = 114, body = 39, legs = 113, feet = 114, addons = 1 },
	corpse = 36800,

	bestiary = {
		number = 2099, class = "magical", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Ruins of Nuur.",
	},

	says = { "We won't give entrance to the land of darkness.", "Our glance is death!", "This is no place for mortals! Get thee gone!" },

	loot = {
		{ "platinum coin", chance = 70, count = 16 },
		{ "ultimate health potion", chance = 15.36, count = 4 },
		{ "gold ingot", chance = 14.13 },
		{ "green crystal shard", chance = 6.42 },
		{ "red crystal fragment", chance = 5.83 },
		{ "girtablilu warrior carapace", chance = 4.65 },
		{ "cyan crystal fragment", chance = 4.53 },
		{ "scorpion charm", chance = 4.24 },
		{ "green gem", chance = 4.06 },
		{ "violet gem", chance = 3.41 },
		{ "blue crystal shard", chance = 2.88 },
		{ "crowbar", chance = 2.83 },
		{ "diamond sceptre", chance = 2.59 },
		{ "violet crystal shard", chance = 2.47 },
		{ "yellow gem", chance = 2.35 },
		{ "ice rapier", chance = 2.24 },
		{ "magma coat", chance = 2.18 },
		{ "epee", chance = 2.12 },
		{ "dragonbone staff", chance = 2 },
		{ "knight axe", chance = 2 },
		{ "beastslayer axe", chance = 1.94 },
		{ "green crystal fragment", chance = 1.71 },
		{ "blue gem", chance = 1.53 },
		{ 3039, chance = 1.53 }, -- red gem
		{ "blue robe", chance = 1.06 },
		{ "focus cape", chance = 1.06 },
		{ "fur armor", chance = 0.82 },
		{ "glacier robe", chance = 0.65 },
	},

	resists = { energy = -15, earth = 10, holy = -10, death = 15 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 200, 450 } },
		{ element = "death", damage = { 500, 650 }, chance = 40, radius = 4, effect = "death area" },
		{ element = "earth", damage = { 200, 450 }, chance = 20, range = 5, missile = "poison arrow" },
		{ element = "earth", damage = { 200, 400 }, chance = 40, length = 3, spread = 2, effect = "green rings" },
	},

	armor = 76, defense = 76, mitigation = 3.54,
	defenses = {
		{ heals = { 150, 550 }, chance = 10, effect = "blue magic" },
	},
})
