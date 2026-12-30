monster("Crypt Shambler", {
	health = 330, experience = 195, speed = 70,
	outfit = { look = 100 },
	race = "undead",
	corpse = 6029,
	mana = 580, convinceable = true, illusionable = true,

	bestiary = {
		number = 100, class = "undead", kills = { 25, 250, 500 }, points = 15, stars = 2,
		places = "Ankrahmun Tombs, Trapwood, Ramoa, Hellgate, Helheim, Mount Sternum Undead Cave, Deeper Catacombs, Cemetery Quarter, Treasure Island, Upper Spike, Lion's Rock.",
	},

	prefers = { nearest = 70, most_harmful = 30 },
	avoids = { "fire", "energy" },

	says = { "Aaaaahhhh!", "Hoooohhh!", "Uhhhhhhh!", "Chhhhhhh!" },

	loot = {
		{ "gold coin", chance = 57, count = 55 },
		{ "worm", chance = 9, count = 10 },
		{ 3115, chance = 5 }, -- bone
		{ "half-digested piece of meat", chance = 5 },
		{ "iron helmet", chance = 2.13 },
		{ "iron helmet", chance = 2 },
		{ "rotten meat", chance = 1.85 },
		{ "two handed sword", chance = 1.79 },
		{ "bone sword", chance = 1 },
		{ "bone shield", chance = 1 },
		{ "throwing star", chance = 0.91, count = 3 },
		{ "small diamond", chance = 0.51 },
		{ "stone skin amulet", chance = 0.0569 },
	},

	resists = { earth = 100, ["life drain"] = 100, drown = 100, holy = -25, death = 100 },
	immune = { "paralysis" },

	attacks = {
		{ "melee", damage = { 0, 140 } },
		{ element = "life drain", damage = { 28, 55 }, chance = 15, range = 1 },
	},

	armor = 30, defense = 25, mitigation = 1.01,
})
