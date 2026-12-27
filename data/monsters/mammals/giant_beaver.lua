monster("Giant Beaver", {
	health = 5290, experience = 0, speed = 182,
	outfit = { look = 1536, head = 85, body = 1, legs = 85, feet = 105, addons = 3 },

	prefers = { nearest = 100 },

	resists = { physical = 100, energy = 100, earth = 100, fire = 100, ["life drain"] = 100, ["mana drain"] = 100, drown = 100, ice = 100, holy = 100, death = 100 },
	immune = { "paralysis", "outfit", "invisibility", "bleeding" },

	armor = 120, defense = 110,
})
