monster("Flamingo", {
	health = 25, experience = 0, speed = 84,
	outfit = { look = 212 },
	corpse = 6054,
	pushes_items = false, pushable = true, mana = 250, summonable = true, convinceable = true, illusionable = true, hostile = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 212, class = "bird", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Tiquanda, Shattered Isles, Gardens of Night.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 25,
	avoids = { "fire", "energy", "poison" },

	loot = {
		{ "downy feather", chance = 1.18 },
	},

	armor = 1, defense = 5, mitigation = 0.24,
})
