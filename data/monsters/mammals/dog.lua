monster("Dog", {
	health = 20, experience = 0, speed = 62,
	outfit = { look = 32 },
	corpse = 5971,
	mana = 220, summonable = true, convinceable = true, illusionable = true, pushable = true, hostile = false, pushes_items = false, pushes_creatures = false, prey = false,

	bestiary = {
		number = 32, class = "mammal", kills = { 5, 10, 25 }, points = 1, stars = 0,
		places = "Isle of the Kings, North of the Thais temple, Lubos house, west of Carlin (with sheep), Edron north of castle and one south towards Ivory Towers, Liberty Bay (Silverhand Manor), Mintwallin central park and on the way to the old Mintwallin area, Factory Quarter (Yalahar).",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 8,
	avoids = { "fire", "energy", "poison" },

	says = { "Wuff wuff" },

	armor = 1, defense = 5, mitigation = 0.08,
})
