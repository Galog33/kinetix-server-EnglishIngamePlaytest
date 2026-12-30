-- ASSUMED(15.40): speed and how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Norcferatu Nightweaver", {
	health = 6100, experience = 6370, speed = 175,
	outfit = { look = 1851 },
	race = "undead",
	corpse = 51529,

	bestiary = {
		number = 2666, class = "humanoid", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Norcferatu Dungeons, Norcferatu Fortress.",
	},

	says = { "Darkness shall engulf you!", "See the shadows lurking!", "Fear the night!" },

	loot = {
		{ 3035, chance = 79.93, count = 24 }, -- platinum coin
		{ "strong mana potion", chance = 6.35, count = 2 },
		{ "blood hood", chance = 5.74 },
		{ "piece of frozen night", chance = 5 },
		{ "rainbow quartz", chance = 4.93, count = 2 },
		{ "spiked bracers", chance = 4.22 },
		{ "magma amulet", chance = 1.73 },
		{ 6299, chance = 1.07 }, -- death ring
		{ 51487, chance = 1.07 }, -- norcferatu talisman
		{ "wand of defiance", chance = 0.76 },
		{ "greater garlic necklace", chance = 0.66 },
	},

	resists = { energy = 10, earth = -5, ice = -10, holy = 5, death = 25 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 350 } },
		{ element = "death", damage = { 220, 420 }, chance = 18, range = 7, radius = 3, effect = "death area", missile = "sudden death", aim = "target" },
		{ element = "death", damage = { 200, 360 }, chance = 14, length = 5, spread = 3, effect = "death area" },
		{ element = "mana drain", damage = { 80, 200 }, chance = 10, range = 7, effect = "energy loss", missile = "death" },
		{ slows = { by = 0.5, lasts = 5 }, chance = 10, radius = 3, effect = "stun" },
	},

	armor = 60, defense = 60, mitigation = 2.81,
})
