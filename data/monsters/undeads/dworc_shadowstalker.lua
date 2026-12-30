-- ASSUMED(15.40): how it attacks, following creatures of its size; players
-- wrote down the rest.
monster("Dworc Shadowstalker", {
	health = 8900, experience = 7680, speed = 195,
	outfit = { look = 1853 },
	race = "undead",
	corpse = 51537,

	bestiary = {
		number = 2667, class = "undead", kills = { 100, 1000, 2500 }, points = 50, stars = 4,
		places = "Norcferatu Dungeons, Norcferatu Fortress.",
	},

	distance = 4,

	says = { "Can't kill, what you can't see!", "Kill! Kill! Die! Die!", "Stabby! Stabby! Stabby! Stab! Stab!" },

	loot = {
		{ 3035, chance = 86, count = 36 }, -- platinum coin
		{ "blood amulet", chance = 7.32 },
		{ "small sapphire", chance = 5.21, count = 3 },
		{ "bone rattle", chance = 5.04 },
		{ "small emerald", chance = 4.16, count = 3 },
		{ "vampire teeth", chance = 3.93 },
		{ "small ruby", chance = 3.57, count = 3 },
		{ "green crystal shard", chance = 2.81 },
		{ "poison dagger", chance = 1.52 },
		{ 51487, chance = 1 }, -- norcferatu talisman
		{ "stone skin amulet", chance = 0.64 },
		{ "ripper lance", chance = 0.35 },
		{ "tribal mask", chance = 0.35 },
	},

	resists = { physical = 5, energy = -5, earth = 5, fire = -5, ice = -5, death = 40 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 250 } },
		{ element = "life drain", damage = { 300, 625 }, chance = 18, range = 7, radius = 1, effect = "blood", missile = "throwing knife", aim = "target" },
		{ element = "death", damage = { 50, 100 }, chance = 20, range = 7, effect = "death area", missile = "poison arrow" },
	},

	armor = 64, defense = 64, mitigation = 2.99,
	defenses = {
		{ invisible = 5, chance = 12, effect = "poff" },
	},
})
