monster("Skunk", {
	health = 20, experience = 3, speed = 68,
	outfit = { look = 106 },
	corpse = 6035,
	pushes_items = false, pushable = true, mana = 200, summonable = true, convinceable = true, illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 106, class = "mammal", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Unannounced raid in Edron outside the depot, Tiquanda, Shattered Isles, Liberty Bay, south gate of Thais.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "bulb of garlic", chance = 4.91 },
		{ "skunk tail", chance = 0.92 },
	},

	attacks = {
		{ "melee", damage = { 0, 5 } },
		{ element = "earth", damage = { 1, 3 }, chance = 10, range = 1 },
	},

	armor = 1, defense = 5, mitigation = 0.2,
})
