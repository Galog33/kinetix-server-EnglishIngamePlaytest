-- ASSUMED(15.40): speed and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Norcferatu Heartless", {
	health = 5700, experience = 5900, speed = 180,
	outfit = { look = 1852 },
	race = "undead",
	corpse = 51533,

	bestiary = {
		number = 2664, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Norcferatu Dungeons, Norcferatu Fortress.",
	},

	says = { "Your essence will be mine!", "I will feast on you!", "Bloood!" },

	loot = {
		{ 3035, chance = 63, count = 28 }, -- platinum coin
		{ "heart amphora", chance = 6.65 },
		{ "green crystal splinter", chance = 4.75 },
		{ "blue crystal splinter", chance = 4.58 },
		{ "pot of orcish warpaint", chance = 4.34 },
		{ "brown crystal splinter", chance = 3.73 },
		{ "vampire teeth", chance = 2.47 },
		{ "spiked gorget", chance = 1.91 },
		{ "war axe", chance = 1.05 },
		{ 51487, chance = 0.77 }, -- norcferatu talisman
		{ "chaos mace", chance = 0.73 },
		{ "greater garlic necklace", chance = 0.57 },
		{ "vampire shield", chance = 0.24 },
	},

	resists = { physical = 10, energy = 5, earth = -10, holy = -5, death = 30 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
		{ element = "life drain", damage = { 200, 380 }, chance = 18, range = 7, radius = 2, effect = "blood", missile = "throwing knife", aim = "target" },
		{ element = "physical", damage = { 220, 420 }, chance = 15, length = 4, spread = 3, effect = "black blood" },
		{ element = "death", damage = { 180, 330 }, chance = 12, radius = 3, effect = "death area" },
	},

	armor = 64, defense = 64, mitigation = 2.44,
})
