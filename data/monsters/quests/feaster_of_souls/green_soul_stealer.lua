-- ASSUMED(15.40): its numbers; its look is the one on TibiaWiki.
monster("Green Soul Stealer", {
	health = 50000, experience = 0, speed = 160,
	outfit = { look = 566 },
	race = "undead",

	-- Nothing hurts it, and it follows whom it saw first.
	retarget = false,
	prefers = { nearest = 100 },
	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ice = 100, holy = 100, death = 100, ["life drain"] = 100 },
	immune = { "paralysis", "invisibility" },

	attacks = {
		{ "melee", damage = { 0, 400 } },
	},
})
