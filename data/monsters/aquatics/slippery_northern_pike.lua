-- Comes after a northern pike: scripts/monsters/turning.lua. What it is comes
-- from TibiaWiki. ASSUMED(15.40): its look and speed are those of the pike.
monster("Slippery Northern Pike", {
	health = 100, experience = 0, speed = 105,
	outfit = { look = 454 },
	race = "undead",
	illusionable = true, pushes_items = false,

	retarget = false,
	prefers = { nearest = 100 },
	flees_below = 100, steady = 95,
	avoids = { "energy" },

	says = { "Blib!", "Blub!" },

	loot = {
		{ "northern pike", chance = 10 },
	},

	resists = { physical = -5, energy = -5, earth = 100, fire = 100 },
	immune = { "invisibility" },

	armor = 9, defense = 5, mitigation = 0.16,
})
