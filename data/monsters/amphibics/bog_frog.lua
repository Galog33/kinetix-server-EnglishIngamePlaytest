monster("Bog Frog", {
	health = 25, experience = 0, speed = 160,
	outfit = { look = 412 },
	corpse = 6079,
	pushes_items = false, illusionable = true, pushes_creatures = false, prey = false,

	bestiary = {
		number = 738, class = "amphibic", kills = { 10, 100, 250 }, points = 5, stars = 1,
		places = "Shadowthorn in the bog god's temple, Drefia, around Lake Equivocolao when it's dirty.",
	},

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 25,

	says = { "Ribbit!", "Ribbit! Ribbit!" },

	armor = 2, defense = 5, mitigation = 0.24,
})
